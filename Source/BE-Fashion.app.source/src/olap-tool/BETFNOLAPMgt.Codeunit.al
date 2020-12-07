/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
codeunit 5407609 "BET FN OLAP Mgt"
{
    // BEDAV CLI 07.07.15 - Objekt angelegt
    // BEDAV CLI 27.01.16 - Fkt. StartComparison Abrfrage auf Trigger geändert
    // BEDAV CLI 23.02.16 - Fkt. CheckOrderTypeFilter eingefügt


    trigger OnRun()
    begin
    end;

    var
        DialogMgt_GC: Codeunit "BET FN Dialog Mgt";
        RecordInTableNotFoundErr: Label 'Record %1 in table %2 was not found', Comment = '%1 %2';

    [Scope('OnPrem')]
    procedure CreateAnalysisMonthResultTable(var OLAPResultsAnalysisMonth_PT: Record "BET FN Results Brf Info By Mth"; OLAPParameterAnalysisMonth_PT: Record "BET FN Param Brf Info By Mth")
    var
        StartDateMonth_L: Date;
        EndDateMonth_L: Date;
        StartDateMonthPrevYear_L: Date;
        EndDateMonthPrevYear_L: Date;
    begin
        //Ergebnistabelle mit Monatszeilen anlegen
        OLAPResultsAnalysisMonth_PT.Reset();

        //Start- und Endedatum der Monate für Jahr und Vorjahr berechnen
        StartDateMonth_L := OLAPParameterAnalysisMonth_PT."Start Date";
        EndDateMonth_L := CalcDate('<+1M-1D>', StartDateMonth_L);
        StartDateMonthPrevYear_L := CalcDate('<-1Y>', StartDateMonth_L);
        EndDateMonthPrevYear_L := CalcDate('<+1M-1D>', StartDateMonthPrevYear_L);

        if EndDateMonth_L < OLAPParameterAnalysisMonth_PT."End Date" then
            repeat
                //Monatszeilen anlegen
                OLAPResultsAnalysisMonth_PT.Init();
                OLAPResultsAnalysisMonth_PT."Rec ID" := GetNextRecID();
                OLAPResultsAnalysisMonth_PT."Request ID" := OLAPParameterAnalysisMonth_PT."Request ID";
                OLAPResultsAnalysisMonth_PT."Start Date" := StartDateMonth_L;
                OLAPResultsAnalysisMonth_PT."End Date" := EndDateMonth_L;
                OLAPResultsAnalysisMonth_PT."PY Start Date" := StartDateMonthPrevYear_L;
                OLAPResultsAnalysisMonth_PT."PY End Date" := EndDateMonthPrevYear_L;
                OLAPResultsAnalysisMonth_PT.Insert();

                //berechnen neuer Monat und Vorjahresmonat
                StartDateMonth_L := CalcDate('<+1D>', EndDateMonth_L);
                EndDateMonth_L := CalcDate('<+1M-1D>', StartDateMonth_L);
                StartDateMonthPrevYear_L := CalcDate('<+1D>', EndDateMonthPrevYear_L);
                EndDateMonthPrevYear_L := CalcDate('<+1M-1D>', StartDateMonthPrevYear_L);
            until EndDateMonth_L >= OLAPParameterAnalysisMonth_PT."End Date";

        //letzter Monat
        OLAPResultsAnalysisMonth_PT.Init();
        OLAPResultsAnalysisMonth_PT."Rec ID" := GetNextRecID();
        OLAPResultsAnalysisMonth_PT."Request ID" := OLAPParameterAnalysisMonth_PT."Request ID";
        OLAPResultsAnalysisMonth_PT."Start Date" := StartDateMonth_L;
        OLAPResultsAnalysisMonth_PT."End Date" := OLAPParameterAnalysisMonth_PT."End Date";
        OLAPResultsAnalysisMonth_PT."PY Start Date" := StartDateMonthPrevYear_L;
        OLAPResultsAnalysisMonth_PT."PY End Date" := EndDateMonthPrevYear_L;
        OLAPResultsAnalysisMonth_PT.Insert();
    end;

    [Scope('OnPrem')]
    procedure CreateConnectionString() ConnectionString_R: Text
    var
        OLAPSetup_LT: Record "BET FN OLAP Setup";
        ActiveSession_LT: Record "Active Session";
        DatabaseServerName_L: Text[1024];
        NoRecordFoundErr: Label 'In der Tabelle %1 wurde kein Datensatz gefunden', Comment = '%1';
    begin
        //Funktion zum Aufbau der Serververbindung
        ConnectionString_R := '';
        if not OLAPSetup_LT.Get() then
            Error(NoRecordFoundErr, OLAPSetup_LT.TableCaption());

        OLAPSetup_LT.TestField("OLEDB User");
        OLAPSetup_LT.TestField("OLEDB PW");

        ActiveSession_LT.Reset();
        ActiveSession_LT.SetRange(ActiveSession_LT."Server Instance ID", ServiceInstanceId());
        ActiveSession_LT.SetRange(ActiveSession_LT."Session ID", SessionId());
        ActiveSession_LT.FindFirst();

        DatabaseServerName_L := '';
        DatabaseServerName_L := GetDatabaseServerName();

        //Connection String erstellen
        ConnectionString_R := StrSubstNo('DRIVER={SQL Server};Server=%1;Database=%2;UID=%3;PWD=%4;',
                                         DatabaseServerName_L,
                                         ActiveSession_LT."Database Name",
                                         OLAPSetup_LT."OLEDB User",
                                         OLAPSetup_LT."OLEDB PW");
    end;

    [Scope('OnPrem')]
    procedure GetDatabaseServerName() DatabaseServerName: Text[1024]
    var
        ActiveSession: Record "Active Session";
        ServerFile: DotNet File;
        XMLDoc: DotNet XmlDocument;
        XMLNode: DotNet XmlNode;
        DatabaseServer: Text[1024];
        DatabaseInstance: Text[1023];
    begin
        ActiveSession.SetRange("Session ID", SessionId());
        ActiveSession.FindFirst();

        XMLDoc := XMLDoc.XmlDocument();
        if ServerFile.Exists(ApplicationPath() + 'Instances\' + ActiveSession."Server Instance Name" + '\CustomSettings.config') then
            XMLDoc.Load(ApplicationPath() + 'Instances\' + ActiveSession."Server Instance Name" + '\CustomSettings.config')
        else
            XMLDoc.Load(ApplicationPath() + 'CustomSettings.config');

        XMLNode := XMLDoc.SelectSingleNode('//appSettings/add[@key=''DatabaseServer'']');
        DatabaseServer := XMLNode.Attributes().Item(1).InnerText();

        XMLNode := XMLDoc.SelectSingleNode('//appSettings/add[@key=''DatabaseInstance'']');
        DatabaseInstance := XMLNode.Attributes().Item(1).InnerText();

        Clear(XMLDoc);

        if DatabaseInstance = '' then
            DatabaseServerName := DatabaseServer
        else
            DatabaseServerName := DatabaseServer + '\' + DatabaseInstance;
    end;

    [Scope('OnPrem')]
    procedure GetNextRecID() RecID_R: Integer
    var
        OLAPResultsAnalysisMonth_LT: Record "BET FN Results Brf Info By Mth";
    begin
        OLAPResultsAnalysisMonth_LT.Reset();
        if not OLAPResultsAnalysisMonth_LT.FindLast() then
            RecID_R := 1
        else
            RecID_R := OLAPResultsAnalysisMonth_LT."Rec ID" + 1;
    end;

    [Scope('OnPrem')]
    procedure GetNextRequestID() RequestID_R: Integer
    var
        OLAPParameterAnalysisMonth_LT: Record "BET FN Param Brf Info By Mth";
    begin
        OLAPParameterAnalysisMonth_LT.Reset();
        if not OLAPParameterAnalysisMonth_LT.FindLast() then
            RequestID_R := 1
        else
            RequestID_R := OLAPParameterAnalysisMonth_LT."Request ID" + 1;
    end;

    [Scope('OnPrem')]
    procedure SetInitDate(var StartDate_P: Date; var EndDate_P: Date)
    begin
        Clear(StartDate_P);
        Clear(EndDate_P);
        StartDate_P := CalcDate('<D1>', CalcDate('<-1Y-1M>', WorkDate()));
        EndDate_P := CalcDate('<-1D>', WorkDate());
    end;

    [Scope('OnPrem')]
    procedure CheckEndDate(StartDate_P: Date; EndDate_P: Date)
    var
        StartDateMustBeBeforeEndDateErr: Label 'The start date has to be before the end date';
    begin
        if StartDate_P > EndDate_P then
            Error(StartDateMustBeBeforeEndDateErr);
    end;

    [Scope('OnPrem')]
    procedure CheckStartDate(StartDate_P: Date)
    var
        StartDateMustNotBeEmptyErr: Label 'Das Startdatum darf nicht leer sein';
    begin
        if Format(StartDate_P) = '' then
            Error(StartDateMustNotBeEmptyErr);
    end;

    [Scope('OnPrem')]
    procedure CheckAgentFilter(AgentFilterText_P: Text)
    var
        Agent_LT: Record "BET FN Agent";
    begin
        Agent_LT.Reset();
        if AgentFilterText_P <> '' then begin
            Agent_LT.SetFilter(Code, AgentFilterText_P);
            if not Agent_LT.FindSet() then
                Error(RecordInTableNotFoundErr, AgentFilterText_P, Agent_LT.TableCaption());
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckBrandFilter(BrandFilterText_P: Text)
    var
        Brand_LT: Record "BET FN Brand";
    begin
        Brand_LT.Reset();
        if BrandFilterText_P <> '' then begin
            Brand_LT.SetFilter(Code, BrandFilterText_P);
            if not Brand_LT.FindSet() then
                Error(RecordInTableNotFoundErr, BrandFilterText_P, Brand_LT.TableCaption());
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckCustomerFilter(CustomerFilterText_P: Text)
    var
        Customer_LT: Record Customer;
    begin
        Customer_LT.Reset();
        if CustomerFilterText_P <> '' then begin
            Customer_LT.SetFilter("No.", CustomerFilterText_P);
            if not Customer_LT.FindSet() then
                Error(RecordInTableNotFoundErr, CustomerFilterText_P, Customer_LT.TableCaption());
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckDivisionFilter(DivisionFilterText_P: Text)
    var
        Division_LT: Record "BET FN Division";
    begin
        Division_LT.Reset();
        if DivisionFilterText_P <> '' then begin
            Division_LT.SetFilter(Code, DivisionFilterText_P);
            if not Division_LT.FindSet() then
                Error(RecordInTableNotFoundErr, DivisionFilterText_P, Division_LT.TableCaption());
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckItemFilter(ItemFilterText_P: Text)
    var
        Item_LT: Record Item;
    begin
        Item_LT.Reset();
        if ItemFilterText_P <> '' then begin
            Item_LT.SetFilter("No.", ItemFilterText_P);
            if not Item_LT.FindSet() then
                Error(RecordInTableNotFoundErr, ItemFilterText_P, Item_LT.TableCaption());
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckItemCategoryFilter(ItemCategoryFilterText_P: Text)
    var
        ItemCategory_LT: Record "Item Category";
    begin
        ItemCategory_LT.Reset();
        if ItemCategoryFilterText_P <> '' then begin
            ItemCategory_LT.SetFilter(Code, ItemCategoryFilterText_P);
            if not ItemCategory_LT.FindSet() then
                Error(RecordInTableNotFoundErr, ItemCategoryFilterText_P, ItemCategory_LT.TableCaption());
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckLocationFilter(LocationFilterText_P: Text)
    var
        Location_LT: Record Location;
    begin
        Location_LT.Reset();
        if LocationFilterText_P <> '' then begin
            Location_LT.SetFilter(Code, LocationFilterText_P);
            if not Location_LT.FindSet() then
                Error(RecordInTableNotFoundErr, LocationFilterText_P, Location_LT.TableCaption());
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckMainWaregroupFilter(MainwaregroupFilterText_P: Text)
    var
        MainWaregroup_LT: Record "BET FN Main Waregroup";
    begin
        MainWaregroup_LT.Reset();
        if MainwaregroupFilterText_P <> '' then begin
            MainWaregroup_LT.SetFilter(Code, MainwaregroupFilterText_P);
            if not MainWaregroup_LT.FindSet() then
                Error(RecordInTableNotFoundErr, MainwaregroupFilterText_P, MainWaregroup_LT.TableCaption());
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckOrderTypeFilter(OrderTypeFilterText_P: Text)
    var
        OrderType_LT: Record "BET FN Order Type";
    begin
        OrderType_LT.Reset();
        if OrderTypeFilterText_P <> '' then begin
            OrderType_LT.SetFilter(Code, OrderTypeFilterText_P);
            if not OrderType_LT.FindSet() then
                Error(RecordInTableNotFoundErr, OrderTypeFilterText_P, OrderType_LT.TableCaption());
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckSeasonFilter(SeasonFilterText_P: Text)
    var
        Season_LT: Record "BET FN Season";
    begin
        Season_LT.Reset();
        if SeasonFilterText_P <> '' then begin
            Season_LT.SetFilter(Code, SeasonFilterText_P);
            if not Season_LT.FindSet() then
                Error(RecordInTableNotFoundErr, SeasonFilterText_P, Season_LT.TableCaption());
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckVendorFilter(VendorFilterText_P: Text)
    var
        Vendor_LT: Record Vendor;
    begin
        Vendor_LT.Reset();
        if VendorFilterText_P <> '' then begin
            Vendor_LT.SetFilter("No.", VendorFilterText_P);
            if not Vendor_LT.FindSet() then
                Error(RecordInTableNotFoundErr, VendorFilterText_P, Vendor_LT.TableCaption());
        end;
    end;

    [Scope('OnPrem')]
    procedure StartComparison(var BITestToolParameter_PT: Record "BET FN BI Test Tool Parameter"; var BITestToolResults_PT: Record "BET FN BI Test Tool Results")
    var
        BITestToolResults_LT: Record "BET FN BI Test Tool Results";
        PurchaseLine_LT: Record "Purchase Line";
        StockValueEntryInvt_LT: Record "BET FN Stock Value Entry";
        StockValueEntryPurch_LT: Record "BET FN Stock Value Entry";
        ValueEntryInvt_LT: Record "Value Entry";
        ValueEntryPurch_LT: Record "Value Entry";
        ValueEntrySales_LT: Record "Value Entry";
        Item_LT: Record Item;
        //ODBCConnection_L: Automation;
        AverageInventory_L: Decimal;
        FinalInventory_L: Decimal;
        InitialInventory_L: Decimal;
        OutStockMovement_L: Decimal;
        Apostrophe_L: Char;
        DiscountAmount_L: Decimal;
        SalesStockValueInvt_L: Decimal;
        ExpectedReduction_L: Decimal;
        CompareDataLbl: Label 'Compare data';
    begin
        //Abfrage BI-Daten erstellen
        BITestToolResults_PT.Reset();
        BITestToolResults_PT.SetRange("Request ID", BITestToolParameter_PT."Request ID");
        BITestToolResults_PT.DeleteAll();

        //Steuerzeichen zum Ersetzen der Hochkommas
        Apostrophe_L := 39;

        BITestToolParameter_PT."Item Filter" := DelChr(BITestToolParameter_PT."Item Filter", '=', Format(Apostrophe_L));
        BITestToolParameter_PT."Brand Filter" := DelChr(BITestToolParameter_PT."Brand Filter", '=', Format(Apostrophe_L));
        BITestToolParameter_PT."Location Filter" := DelChr(BITestToolParameter_PT."Location Filter", '=', Format(Apostrophe_L));
        BITestToolParameter_PT."Season Filter" := DelChr(BITestToolParameter_PT."Season Filter", '=', Format(Apostrophe_L));
        BITestToolParameter_PT."Item Category Filter" := DelChr(BITestToolParameter_PT."Item Category Filter", '=', Format(Apostrophe_L));
        BITestToolParameter_PT."Main Waregroup Filter" := DelChr(BITestToolParameter_PT."Main Waregroup Filter", '=', Format(Apostrophe_L));
        BITestToolParameter_PT."Division Filter" := DelChr(BITestToolParameter_PT."Division Filter", '=', Format(Apostrophe_L));
        BITestToolParameter_PT."Vendor Filter" := DelChr(BITestToolParameter_PT."Vendor Filter", '=', Format(Apostrophe_L));
        BITestToolParameter_PT."Customer Filter" := DelChr(BITestToolParameter_PT."Customer Filter", '=', Format(Apostrophe_L));
        BITestToolParameter_PT."Agent Filter" := DelChr(BITestToolParameter_PT."Agent Filter", '=', Format(Apostrophe_L));
        BITestToolParameter_PT.Modify();

        //FN CLI 27.01.16 ..
        //Abfrage BI --> Füllen der BI-Felder in Ergebnistabelle
        //IF Confirm(Text001_L) then begin

        //  //Setuptabelle auf Pflichtfelder prüfen
        //  OLAPSetup_LT.GET;
        //  OLAPSetup_LT.TestField("OLEDB User");
        //  OLAPSetup_LT.TestField("OLEDB PW");
        //  OLAPSetup_LT.TestField("Connection Timeout");
        //  OLAPSetup_LT.TestField("Command Timeout");

        //  //ConnectionString erstellen
        //  ConnectionString_L := '';
        //  ConnectionString_L := CreateConnectionString;

        //  //SQL Aufruf starten
        //  CREATE(ODBCConnection_L,false,TRUE);
        //  ODBCConnection_L.ConnectionTimeout := OLAPSetup_LT."Connection Timeout";
        //  ODBCConnection_L.CommandTimeout := OLAPSetup_LT."Command Timeout";
        //  ODBCConnection_L.Open(ConnectionString_L,OLAPSetup_LT."OLEDB User",OLAPSetup_LT."OLEDB PW");

        //  Commit();
        //  ODBCConnection_L.Execute(StrSubstNo('EXEC bv_BI_Testtool ''%1'',''%2''',COMPANYNAME,BITestToolParameter_PT."Request ID"));

        //  //Verbindung beenden
        //  ODBCConnection_L.Close();

        //  //Sperren aufheben
        //  Commit();
        //end;

        BITestToolParameter_PT.Processed := true;
        BITestToolParameter_PT.Modify();
        //.. FN CLI 27.01.16

        BITestToolResults_LT.Reset();
        BITestToolResults_LT.SetRange("Request ID", BITestToolParameter_PT."Request ID");

        //Felder NAV anlegen
        CreateRecord(BITestToolParameter_PT, BITestToolResults_PT);

        //Abfrage NAV --> Füllen der NAV-Felder in Ergebnistabelle --> Funktion
        BITestToolResults_LT.Reset();
        BITestToolResults_LT.SetRange("Request ID", BITestToolParameter_PT."Request ID");
        BITestToolResults_LT.SetFilter("Item No.", '<>%1', '');
        if BITestToolResults_LT.FindSet(true, false) then begin
            //Dialog öffnen
            Clear(DialogMgt_GC);
            DialogMgt_GC.OpenDialog(BITestToolResults_LT.Count(), CompareDataLbl);
            repeat

                //Daten anreichern
                Item_LT.Get(BITestToolResults_LT."Item No.");
                BITestToolResults_LT.Brand := Item_LT."BET FN Brand";
                BITestToolResults_LT."Item Category Code" := Item_LT."Item Category Code";
                BITestToolResults_LT."Main Waregroup" := Item_LT."BET FN Main Waregroup";
                BITestToolResults_LT.Season := Item_LT."BET FN Season";
                BITestToolResults_LT.Division := Item_LT."BET FN Division";

                //Verkauf
                ValueEntrySales_LT.Reset();
                ValueEntrySales_LT.SetCurrentKey("Item No.", "Variant Code", "BET FN Colour", "BET FN Size Run", "BET FN Size", "Item Ledger Entry Type", "Location Code", "Entry Type", "BET FN Physical Inventory", "Drop Shipment", "BET FN Item Category Code", "Posting Date");
                ValueEntrySales_LT.SetRange("Item Ledger Entry Type", ValueEntrySales_LT."Item Ledger Entry Type"::Sale);
                ValueEntrySales_LT.SetRange("Posting Date", BITestToolParameter_PT."Start Date", BITestToolParameter_PT."End Date");
                if BITestToolResults_LT."Item No." <> '' then
                    ValueEntrySales_LT.SetRange("Item No.", BITestToolResults_LT."Item No.");
                if BITestToolResults_LT."Variant Code" <> '' then
                    ValueEntrySales_LT.SetRange("Variant Code", BITestToolResults_LT."Variant Code");
                if BITestToolResults_LT."Location Code" <> '' then
                    ValueEntrySales_LT.SetRange("Location Code", BITestToolResults_LT."Location Code");
                ValueEntrySales_LT.CalcSums("Cost Amount (Actual)", "Cost Amount (Expected)", "BET FN Realized Gs Sales Amt", "BET FN Discount Amount Gs LCY", "Item Ledger Entry Quantity", "BET FN Discount Amount Gs LCY");

                BITestToolResults_LT."NAV Sale Quantity" := ValueEntrySales_LT."Item Ledger Entry Quantity" * -1;
                BITestToolResults_LT."NAV Sale Cost Amount" := (ValueEntrySales_LT."Cost Amount (Actual)" + ValueEntrySales_LT."Cost Amount (Expected)") * -1;
                BITestToolResults_LT."NAV Sale Gross Amount" := ValueEntrySales_LT."BET FN Realized Gs Sales Amt" * -1;
                BITestToolResults_LT."NAV Sale Disc Amount Gross" := ValueEntrySales_LT."BET FN Discount Amount Gs LCY" * -1;

                if BITestToolResults_LT."NAV Sale Cost Amount" <> 0 then
                    BITestToolResults_LT."NAV Sale Margin" := ((BITestToolResults_LT."NAV Sale Gross Amount" - BITestToolResults_LT."NAV Sale Cost Amount") / BITestToolResults_LT."NAV Sale Cost Amount") * 100
                else
                    BITestToolResults_LT."NAV Sale Margin" := 0;

                if (BITestToolResults_LT."NAV Sale Gross Amount" <> 0) and (BITestToolResults_LT."NAV Sale Quantity" <> 0) then
                    BITestToolResults_LT."NAV Sale Average Gross Price" := BITestToolResults_LT."NAV Sale Gross Amount" / BITestToolResults_LT."NAV Sale Quantity"
                else
                    BITestToolResults_LT."NAV Sale Average Gross Price" := 0;

                //Rabatt
                DiscountAmount_L := 0;
                DiscountAmount_L := ValueEntrySales_LT."BET FN Discount Amount Gs LCY" * -1;

                ///Wareneingang ohne Umlagerung
                ValueEntryPurch_LT.Reset();
                ValueEntryPurch_LT.SetCurrentKey("Item No.", "Variant Code", "BET FN Colour", "BET FN Size Run", "BET FN Size", "Item Ledger Entry Type", "Location Code", "Entry Type", "BET FN Physical Inventory", "Drop Shipment", "BET FN Item Category Code", "Posting Date");
                ValueEntryPurch_LT.SetRange("Item Ledger Entry Type", ValueEntryPurch_LT."Item Ledger Entry Type"::Purchase);
                ValueEntryPurch_LT.SetRange("Posting Date", BITestToolParameter_PT."Start Date", BITestToolParameter_PT."End Date");
                if BITestToolResults_LT."Item No." <> '' then
                    ValueEntryPurch_LT.SetRange("Item No.", BITestToolResults_LT."Item No.");
                if BITestToolResults_LT."Variant Code" <> '' then
                    ValueEntryPurch_LT.SetRange("Variant Code", BITestToolResults_LT."Variant Code");
                if BITestToolResults_LT."Location Code" <> '' then
                    ValueEntryPurch_LT.SetRange("Location Code", BITestToolResults_LT."Location Code");
                ValueEntryPurch_LT.CalcSums("Cost Amount (Actual)", "Cost Amount (Expected)", "BET FN Realized Gs Sales Amt", "Item Ledger Entry Quantity");

                BITestToolResults_LT."NAV Purch Quantity Incl CrMemo" := ValueEntryPurch_LT."Item Ledger Entry Quantity";
                BITestToolResults_LT."NAV Purch Cost Amt Incl CrMemo" := ValueEntryPurch_LT."Cost Amount (Actual)" + ValueEntryPurch_LT."Cost Amount (Expected)";

                StockValueEntryPurch_LT.Reset();
                StockValueEntryPurch_LT.SetCurrentKey("Item No.", "Location Code", "Variant Code", "Sales Stock Value");
                StockValueEntryPurch_LT.SetRange("Item Ledger Entry Type", StockValueEntryPurch_LT."Item Ledger Entry Type"::Purchase);
                StockValueEntryPurch_LT.SetRange("Posting Date", BITestToolParameter_PT."Start Date", BITestToolParameter_PT."End Date");
                if BITestToolResults_LT."Item No." <> '' then
                    StockValueEntryPurch_LT.SetRange("Item No.", BITestToolResults_LT."Item No.");
                if BITestToolResults_LT."Variant Code" <> '' then
                    StockValueEntryPurch_LT.SetRange("Variant Code", BITestToolResults_LT."Variant Code");
                if BITestToolResults_LT."Location Code" <> '' then
                    StockValueEntryPurch_LT.SetRange("Location Code", BITestToolResults_LT."Location Code");
                StockValueEntryPurch_LT.CalcSums("Sales Stock Value");

                BITestToolResults_LT."NAV Purch Gross Value Incl CrM" := StockValueEntryPurch_LT."Sales Stock Value";

                if BITestToolResults_LT."NAV Purch Cost Amt Incl CrMemo" <> 0 then
                    BITestToolResults_LT."NAV Purch Margin Sale Incl CrM" := ((BITestToolResults_LT."NAV Purch Gross Value Incl CrM" - BITestToolResults_LT."NAV Purch Cost Amt Incl CrMemo") /
                                                                               BITestToolResults_LT."NAV Purch Cost Amt Incl CrMemo") * 100
                else
                    BITestToolResults_LT."NAV Purch Margin Sale Incl CrM" := 0;

                //Wareneingang mit Umlagerung
                ValueEntryPurch_LT.SetFilter("Item Ledger Entry Type", '%1|%2', ValueEntryPurch_LT."Item Ledger Entry Type"::Purchase, ValueEntryPurch_LT."Item Ledger Entry Type"::Transfer);
                ValueEntryPurch_LT.CalcSums("Cost Amount (Actual)", "Cost Amount (Expected)", "BET FN Realized Gs Sales Amt", "Item Ledger Entry Quantity");

                BITestToolResults_LT."NAV Purch Quantity Incl Trans" := ValueEntryPurch_LT."Item Ledger Entry Quantity";
                BITestToolResults_LT."NAV Purch Cost Amt Incl Trans" := ValueEntryPurch_LT."Cost Amount (Actual)" + ValueEntryPurch_LT."Cost Amount (Expected)";

                StockValueEntryPurch_LT.SetFilter("Item Ledger Entry Type", '%1|%2', StockValueEntryPurch_LT."Item Ledger Entry Type"::Purchase, StockValueEntryPurch_LT."Item Ledger Entry Type"::Transfer);
                StockValueEntryPurch_LT.CalcSums("Sales Stock Value");

                BITestToolResults_LT."NAV Purch Gross Value Incl Tra" := StockValueEntryPurch_LT."Sales Stock Value";

                if BITestToolResults_LT."NAV Purch Cost Amt Incl Trans" <> 0 then
                    BITestToolResults_LT."NAV Purch Margin Sale Incl Tra" := ((BITestToolResults_LT."NAV Purch Gross Value Incl Tra" - BITestToolResults_LT."NAV Purch Cost Amt Incl Trans") /
                                                                               BITestToolResults_LT."NAV Purch Cost Amt Incl Trans") * 100
                else
                    BITestToolResults_LT."NAV Purch Margin Sale Incl Tra" := 0;

                //Anfangsbestand
                ValueEntryInvt_LT.Reset();
                ValueEntryInvt_LT.SetCurrentKey("Item No.", "Variant Code", "BET FN Colour", "BET FN Size Run", "BET FN Size", "Item Ledger Entry Type", "Location Code", "Entry Type", "BET FN Physical Inventory", "Drop Shipment", "BET FN Item Category Code", "Posting Date");
                ValueEntryInvt_LT.SetRange("Posting Date", 0D, BITestToolParameter_PT."Start Date");
                if BITestToolResults_LT."Item No." <> '' then
                    ValueEntryInvt_LT.SetRange("Item No.", BITestToolResults_LT."Item No.");
                if BITestToolResults_LT."Variant Code" <> '' then
                    ValueEntryInvt_LT.SetRange("Variant Code", BITestToolResults_LT."Variant Code");
                if BITestToolResults_LT."Location Code" <> '' then
                    ValueEntryInvt_LT.SetRange("Location Code", BITestToolResults_LT."Location Code");
                ValueEntryInvt_LT.CalcSums("Item Ledger Entry Quantity");

                InitialInventory_L := 0;
                InitialInventory_L := ValueEntryInvt_LT."Item Ledger Entry Quantity";

                //Endbestand
                ValueEntryInvt_LT.SetRange("Posting Date", 0D, BITestToolParameter_PT."End Date");
                ValueEntryInvt_LT.CalcSums("Cost Amount (Actual)", "Cost Amount (Expected)", "BET FN Realized Gs Sales Amt", "Item Ledger Entry Quantity");

                FinalInventory_L := 0;
                FinalInventory_L := ValueEntryInvt_LT."Item Ledger Entry Quantity";

                //durchschn. Bestand
                AverageInventory_L := 0;

                if (InitialInventory_L <> 0) or (FinalInventory_L <> 0) then
                    AverageInventory_L := (InitialInventory_L + FinalInventory_L) / 2
                else
                    AverageInventory_L := 0;

                BITestToolResults_LT."NAV Inventory Quantity" := ValueEntryInvt_LT."Item Ledger Entry Quantity";
                BITestToolResults_LT."NAV Inventory Cost Amount" := ValueEntryInvt_LT."Cost Amount (Actual)" + ValueEntryInvt_LT."Cost Amount (Expected)";

                //VK-Lagerwert + Abschriften
                SalesStockValueInvt_L := 0;
                ExpectedReduction_L := 0;

                StockValueEntryInvt_LT.Reset();
                StockValueEntryInvt_LT.SetCurrentKey("Item No.", "Location Code", "Variant Code", "Sales Stock Value");
                StockValueEntryInvt_LT.SetRange("Posting Date", 0D, BITestToolParameter_PT."End Date");
                if BITestToolResults_LT."Item No." <> '' then
                    StockValueEntryInvt_LT.SetRange("Item No.", BITestToolResults_LT."Item No.");
                if BITestToolResults_LT."Variant Code" <> '' then
                    StockValueEntryInvt_LT.SetRange("Variant Code", BITestToolResults_LT."Variant Code");
                if BITestToolResults_LT."Location Code" <> '' then
                    StockValueEntryInvt_LT.SetRange("Location Code", BITestToolResults_LT."Location Code");
                StockValueEntryInvt_LT.CalcSums("Sales Stock Value", "Reduction (Expected)");

                SalesStockValueInvt_L := StockValueEntryInvt_LT."Sales Stock Value";
                ExpectedReduction_L := StockValueEntryInvt_LT."Reduction (Expected)";

                BITestToolResults_LT."NAV Inventory Gross Amount" := SalesStockValueInvt_L;

                if BITestToolResults_LT."NAV Inventory Cost Amount" <> 0 then
                    BITestToolResults_LT."NAV Inventory Margin Sale" := ((BITestToolResults_LT."NAV Inventory Gross Amount" - BITestToolResults_LT."NAV Inventory Cost Amount") /
                                                                          BITestToolResults_LT."NAV Inventory Cost Amount") * 100
                else
                    BITestToolResults_LT."NAV Inventory Margin Sale" := 0;


                BITestToolResults_LT."NAV Disc Amt Gross Incl Deduce" := DiscountAmount_L + ExpectedReduction_L;

                if (ExpectedReduction_L <> 0) and (BITestToolResults_LT."NAV Sale Gross Amount" <> 0) then
                    BITestToolResults_LT."NAV Deducer Amt Expected Rate" := ExpectedReduction_L / (BITestToolResults_LT."NAV Sale Gross Amount" + DiscountAmount_L + ExpectedReduction_L)
                else
                    BITestToolResults_LT."NAV Deducer Amt Expected Rate" := 0;

                if (BITestToolResults_LT."NAV Sale Disc Amount Gross" <> 0) and (BITestToolResults_LT."NAV Sale Gross Amount" <> 0) then
                    BITestToolResults_LT."NAV Disc Amt Gross Rate" := BITestToolResults_LT."NAV Sale Disc Amount Gross" / (BITestToolResults_LT."NAV Sale Gross Amount" + DiscountAmount_L + ExpectedReduction_L)
                else
                    BITestToolResults_LT."NAV Disc Amt Gross Rate" := 0;

                //Abgänge
                ValueEntryInvt_LT.SetFilter("Item Ledger Entry Type", '%1|%2', ValueEntryInvt_LT."Item Ledger Entry Type"::Sale, ValueEntryInvt_LT."Item Ledger Entry Type"::"Negative Adjmt.");
                ValueEntryInvt_LT.CalcSums("Item Ledger Entry Quantity");

                OutStockMovement_L := 0;
                OutStockMovement_L := ValueEntryInvt_LT."Item Ledger Entry Quantity" * -1;

                //LUG
                if (OutStockMovement_L <> 0) and (AverageInventory_L <> 0) then
                    BITestToolResults_LT."NAV LUG" := OutStockMovement_L / AverageInventory_L
                else
                    BITestToolResults_LT."NAV LUG" := 0;

                //Bestellungen
                PurchaseLine_LT.Reset();
                PurchaseLine_LT.SetCurrentKey("No.", "Variant Code", "Location Code", "Expected Receipt Date", "Document Type", Type, "BET FN Colour", "BET FN Size", "BET FN Size Run");
                PurchaseLine_LT.SetRange("Expected Receipt Date", 0D, BITestToolParameter_PT."End Date");
                PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
                PurchaseLine_LT.SetRange("BET FN Status", PurchaseLine_LT."BET FN Status"::Released); //BEDAV TK 29.01.2016

                if BITestToolResults_LT."Item No." <> '' then
                    PurchaseLine_LT.SetRange("No.", BITestToolResults_LT."Item No.");
                if BITestToolResults_LT."Variant Code" <> '' then
                    PurchaseLine_LT.SetRange("Variant Code", BITestToolResults_LT."Variant Code");
                if BITestToolResults_LT."Location Code" <> '' then
                    PurchaseLine_LT.SetRange("Location Code", BITestToolResults_LT."Location Code");
                PurchaseLine_LT.CalcSums("Outstanding Qty. (Base)", "BET FN Net Outstanding Amt LCY", "BET FN Outstd Gs Sales Amt LCY");

                BITestToolResults_LT."NAV Order Quantity" := PurchaseLine_LT."Outstanding Qty. (Base)";
                BITestToolResults_LT."NAV Order Cost Amount" := Round(PurchaseLine_LT."BET FN Net Outstanding Amt LCY");
                BITestToolResults_LT."NAV Order Gross Amount" := Round(PurchaseLine_LT."BET FN Outstd Gs Sales Amt LCY");

                if BITestToolResults_LT."NAV Order Cost Amount" <> 0 then
                    BITestToolResults_LT."NAV Order Margin Sale" := ((BITestToolResults_LT."NAV Order Gross Amount" - BITestToolResults_LT."NAV Order Cost Amount") /
                                                                      BITestToolResults_LT."NAV Order Cost Amount") * 100
                else
                    BITestToolResults_LT."NAV Order Margin Sale" := 0;

                //Rohertrag
                BITestToolResults_LT."NAV Sale Gross Profit" := BITestToolResults_LT."NAV Sale Gross Amount" - BITestToolResults_LT."NAV Sale Cost Amount";

                //AVQ
                if (BITestToolResults_LT."NAV Sale Quantity" <> 0) and (BITestToolResults_LT."NAV Purch Quantity Incl CrMemo" <> 0) then
                    //BITestToolResults_LT."NAV Sale Rate Cost Amount" := BITestToolResults_LT."NAV Sale Quantity" / BITestToolResults_LT."NAV Purch Quantity Incl CrMemo" BEDAV TK 29.01.2016
                    BITestToolResults_LT."NAV Sale Rate Cost Amount" := BITestToolResults_LT."NAV Sale Cost Amount" / (BITestToolResults_LT."NAV Sale Cost Amount" + BITestToolResults_LT."NAV Inventory Cost Amount")
                else
                    BITestToolResults_LT."NAV Sale Rate Cost Amount" := 0;

                BITestToolResults_LT.Modify();
                CheckFields(BITestToolResults_LT);
                DialogMgt_GC.UpdateDialog(0);
            until BITestToolResults_LT.Next() = 0;
            DialogMgt_GC.CloseDialog();
        end;
    end;

    local procedure CreateRecord(BITestToolParameter_PT: Record "BET FN BI Test Tool Parameter"; var BITestToolResults_PT: Record "BET FN BI Test Tool Results")
    var
        BITestToolResultsNew_LT: Record "BET FN BI Test Tool Results";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        ValueEntry_LT: Record "Value Entry";
        BITestToolResults_LT: Record "BET FN BI Test Tool Results";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        SalesLine_LT: Record "Sales Line";
        StockValueEntry_LT: Record "BET FN Stock Value Entry";
        NewRecID_L: Integer;
        CreateNAVDataTxt: Label 'Create NAV data';
    begin
        NewRecID_L := 0;

        BITestToolResultsNew_LT.Reset();
        if BITestToolResultsNew_LT.FindLast() then
            NewRecID_L := BITestToolResultsNew_LT."Rec ID";

        Item_LT.Reset();
        Item_LT.SetCurrentKey("No.");

        if BITestToolParameter_PT."Item Filter" <> '' then
            Item_LT.SetFilter("No.", BITestToolParameter_PT."Item Filter");

        if BITestToolParameter_PT."Brand Filter" <> '' then
            Item_LT.SetFilter("BET FN Brand", BITestToolParameter_PT."Brand Filter");

        if BITestToolParameter_PT."Season Filter" <> '' then
            Item_LT.SetFilter("BET FN Season Filter", BITestToolParameter_PT."Season Filter");

        if BITestToolParameter_PT."Item Category Filter" <> '' then
            Item_LT.SetFilter("Item Category Code", BITestToolParameter_PT."Item Category Filter");

        if BITestToolParameter_PT."Main Waregroup Filter" <> '' then
            Item_LT.SetFilter("BET FN Main Waregroup", BITestToolParameter_PT."Main Waregroup Filter");

        if BITestToolParameter_PT."Division Filter" <> '' then
            Item_LT.SetFilter("BET FN Division", BITestToolParameter_PT."Division Filter");

        if Item_LT.FindSet() then begin
            //Dialog öffnen
            Clear(DialogMgt_GC);
            DialogMgt_GC.OpenDialog(Item_LT.Count(), CreateNAVDataTxt);
            repeat
                ItemVariant_LT.Reset();
                ItemVariant_LT.SetCurrentKey("Item No.", Code);
                ItemVariant_LT.SetRange("Item No.", Item_LT."No.");
                if ItemVariant_LT.FindFirst() then
                    repeat
                        Location_LT.Reset();

                        if BITestToolParameter_PT."Location Filter" <> '' then
                            Location_LT.SetFilter(Code, BITestToolParameter_PT."Location Filter");

                        if Location_LT.FindSet() then
                            repeat

                                //Wertposten
                                ValueEntry_LT.Reset();
                                ValueEntry_LT.SetCurrentKey("Item No.", "Variant Code", "BET FN Colour", "BET FN Size Run", "BET FN Size", "Item Ledger Entry Type", "Location Code", "Entry Type", "BET FN Physical Inventory", "Drop Shipment", "BET FN Item Category Code", "Posting Date");
                                ValueEntry_LT.SetRange("Item No.", ItemVariant_LT."Item No.");
                                ValueEntry_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                                ValueEntry_LT.SetRange("Posting Date", BITestToolParameter_PT."Start Date", BITestToolParameter_PT."End Date");
                                if not ValueEntry_LT.IsEmpty() then begin
                                    BITestToolResults_LT.Reset();
                                    BITestToolResults_LT.SetRange("Request ID", BITestToolParameter_PT."Request ID");
                                    BITestToolResults_LT.SetRange("Item No.", ItemVariant_LT."Item No.");
                                    BITestToolResults_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                                    BITestToolResults_LT.SetRange("Location Code", Location_LT.Code);
                                    if not BITestToolResults_LT.Find('-') then begin
                                        NewRecID_L := NewRecID_L + 1;
                                        BITestToolResults_PT.Init();
                                        BITestToolResults_PT."Rec ID" := NewRecID_L;
                                        BITestToolResults_PT."Request ID" := BITestToolParameter_PT."Request ID";
                                        BITestToolResults_PT."Start Date" := BITestToolParameter_PT."Start Date";
                                        BITestToolResults_PT."End Date" := BITestToolParameter_PT."End Date";
                                        BITestToolResults_PT."Item No." := ItemVariant_LT."Item No.";
                                        BITestToolResults_PT."Variant Code" := ItemVariant_LT.Code;
                                        BITestToolResults_PT."Location Code" := Location_LT.Code;
                                        BITestToolResults_PT.Insert();
                                    end;
                                end;

                                //Einkauszeilen
                                PurchaseLine_LT.Reset();
                                PurchaseLine_LT.SetCurrentKey("No.", "Variant Code", "Document Type", Type, "Location Code", "Expected Receipt Date");
                                PurchaseLine_LT.SetRange("No.", ItemVariant_LT."Item No.");
                                PurchaseLine_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                                PurchaseLine_LT.SetRange("Location Code", Location_LT.Code);
                                PurchaseLine_LT.SetRange("Expected Receipt Date", BITestToolParameter_PT."Start Date", BITestToolParameter_PT."End Date");
                                PurchaseLine_LT.SetRange("BET FN Status", PurchaseLine_LT."BET FN Status"::Released); //BEDAV TK 29.01.2016
                                if not PurchaseLine_LT.IsEmpty() then begin
                                    BITestToolResults_LT.Reset();
                                    BITestToolResults_LT.SetRange("Request ID", BITestToolParameter_PT."Request ID");
                                    BITestToolResults_LT.SetRange("Item No.", ItemVariant_LT."Item No.");
                                    BITestToolResults_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                                    BITestToolResults_LT.SetRange("Location Code", Location_LT.Code);
                                    if not BITestToolResults_LT.Find('-') then begin
                                        NewRecID_L := NewRecID_L + 1;
                                        BITestToolResults_PT.Init();
                                        BITestToolResults_PT."Rec ID" := NewRecID_L;
                                        BITestToolResults_PT."Request ID" := BITestToolParameter_PT."Request ID";
                                        BITestToolResults_PT."Start Date" := BITestToolParameter_PT."Start Date";
                                        BITestToolResults_PT."End Date" := BITestToolParameter_PT."End Date";
                                        BITestToolResults_PT."Item No." := ItemVariant_LT."Item No.";
                                        BITestToolResults_PT."Variant Code" := ItemVariant_LT.Code;
                                        BITestToolResults_PT."Location Code" := Location_LT.Code;
                                        BITestToolResults_PT.Insert();
                                    end;
                                end;

                                //Verkaufszeilen
                                SalesLine_LT.Reset();
                                SalesLine_LT.SetCurrentKey("No.", "Variant Code", "Location Code", "Shipment Date", Type, "BET FN Latest Shipment Date");
                                SalesLine_LT.SetRange("No.", ItemVariant_LT."Item No.");
                                SalesLine_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                                SalesLine_LT.SetRange("Location Code", Location_LT.Code);
                                SalesLine_LT.SetRange("Posting Date", BITestToolParameter_PT."Start Date", BITestToolParameter_PT."End Date");
                                SalesLine_LT.SetRange("BET FN Status", SalesLine_LT."BET FN Status"::Released); //BEDAV TK 29.01.2016
                                if not SalesLine_LT.IsEmpty() then begin
                                    BITestToolResults_LT.Reset();
                                    BITestToolResults_LT.SetRange("Request ID", BITestToolParameter_PT."Request ID");
                                    BITestToolResults_LT.SetRange("Item No.", ItemVariant_LT."Item No.");
                                    BITestToolResults_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                                    BITestToolResults_LT.SetRange("Location Code", Location_LT.Code);
                                    if not BITestToolResults_LT.Find('-') then begin
                                        NewRecID_L := NewRecID_L + 1;
                                        BITestToolResults_PT.Init();
                                        BITestToolResults_PT."Rec ID" := NewRecID_L;
                                        BITestToolResults_PT."Request ID" := BITestToolParameter_PT."Request ID";
                                        BITestToolResults_PT."Start Date" := BITestToolParameter_PT."Start Date";
                                        BITestToolResults_PT."End Date" := BITestToolParameter_PT."End Date";
                                        BITestToolResults_PT."Item No." := ItemVariant_LT."Item No.";
                                        BITestToolResults_PT."Variant Code" := ItemVariant_LT.Code;
                                        BITestToolResults_PT."Location Code" := Location_LT.Code;
                                        BITestToolResults_PT.Insert();
                                    end;
                                end;

                                //Lagerwertposten
                                StockValueEntry_LT.Reset();
                                StockValueEntry_LT.SetCurrentKey("Item No.", "Location Code", "Variant Code", "Sales Stock Value");
                                StockValueEntry_LT.SetRange("Item No.", ItemVariant_LT."Item No.");
                                StockValueEntry_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                                StockValueEntry_LT.SetRange("Location Code", Location_LT.Code);
                                StockValueEntry_LT.SetRange("Posting Date", BITestToolParameter_PT."Start Date", BITestToolParameter_PT."End Date");
                                if not StockValueEntry_LT.IsEmpty() then begin
                                    BITestToolResults_LT.Reset();
                                    BITestToolResults_LT.SetRange("Request ID", BITestToolParameter_PT."Request ID");
                                    BITestToolResults_LT.SetRange("Item No.", ItemVariant_LT."Item No.");
                                    BITestToolResults_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                                    BITestToolResults_LT.SetRange("Location Code", Location_LT.Code);
                                    if BITestToolResults_LT.IsEmpty() then begin
                                        NewRecID_L := NewRecID_L + 1;
                                        BITestToolResults_PT.Init();
                                        BITestToolResults_PT."Rec ID" := NewRecID_L;
                                        BITestToolResults_PT."Request ID" := BITestToolParameter_PT."Request ID";
                                        BITestToolResults_PT."Start Date" := BITestToolParameter_PT."Start Date";
                                        BITestToolResults_PT."End Date" := BITestToolParameter_PT."End Date";
                                        BITestToolResults_PT."Item No." := ItemVariant_LT."Item No.";
                                        BITestToolResults_PT."Variant Code" := ItemVariant_LT.Code;
                                        BITestToolResults_PT."Location Code" := Location_LT.Code;
                                        BITestToolResults_PT.Insert();
                                    end;
                                end;

                            until Location_LT.Next() = 0;
                    until ItemVariant_LT.Next() = 0;
                DialogMgt_GC.UpdateDialog(0);
            until Item_LT.Next() = 0;
            DialogMgt_GC.CloseDialog();
        end;
    end;

    local procedure CheckFields(var BITestToolResults_PT: Record "BET FN BI Test Tool Results")
    var
        FieldRefBI_L: FieldRef;
        FieldRefNAV_L: FieldRef;
        RecRef_L: RecordRef;
        ValueBI_L: Decimal;
        ValueNAV_L: Decimal;
        i: Integer;
    begin
        Clear(FieldRefNAV_L);
        Clear(FieldRefBI_L);
        Clear(RecRef_L);
        ValueBI_L := 0;
        ValueNAV_L := 0;
        RecRef_L.GetTable(BITestToolResults_PT);
        for i := 100 to 119 do begin
            FieldRefNAV_L := RecRef_L.Field(i);
            FieldRefBI_L := RecRef_L.Field(i + 100);
            ValueNAV_L := FieldRefNAV_L.Value();
            ValueBI_L := FieldRefBI_L.Value();
            if Round(ValueNAV_L) <> Round(ValueBI_L) then begin
                BITestToolResults_PT."Error Exists" := true;
                BITestToolResults_PT.Modify();
            end;
        end;

        Clear(FieldRefNAV_L);
        Clear(FieldRefBI_L);
        Clear(RecRef_L);
        ValueBI_L := 0;
        ValueNAV_L := 0;
        RecRef_L.GetTable(BITestToolResults_PT);
        for i := 121 to 128 do
            if (i <> 124) and (i <> 125) then begin
                FieldRefNAV_L := RecRef_L.Field(i);
                FieldRefBI_L := RecRef_L.Field(i + 100);
                ValueNAV_L := FieldRefNAV_L.Value();
                ValueBI_L := FieldRefBI_L.Value();
                if Round(ValueNAV_L) <> Round(ValueBI_L) then begin
                    BITestToolResults_PT."Error Exists" := true;
                    BITestToolResults_PT.Modify();
                end;
            end;
    end;

    [Scope('OnPrem')]
    procedure FillTable5407646WithRandomValues(RequestID_P: Integer)
    var
        ResultsSalesOrderAnalysis_LT: Record "BET FN Rslts Sales Ord Analy ";
        Customer_LT: Record Customer;
        Item_LT: Record Item;
        Agent_LT: Record "BET FN Agent";
        i: Integer;
        j: Integer;
        Date_L: Date;
        LastRecID_L: Integer;
        NoOfItems_L: Integer;
        NoOfAgents_L: Integer;
    begin
        ResultsSalesOrderAnalysis_LT.Reset();
        if ResultsSalesOrderAnalysis_LT.FindLast() then
            LastRecID_L := ResultsSalesOrderAnalysis_LT."Rec ID"
        else
            LastRecID_L := 0;

        ResultsSalesOrderAnalysis_LT.Reset();
        ResultsSalesOrderAnalysis_LT.SetRange("Request ID", RequestID_P);
        if not ResultsSalesOrderAnalysis_LT.IsEmpty() then
            ResultsSalesOrderAnalysis_LT.DeleteAll();

        Date_L := 20160131D;
        j := 0;

        Item_LT.Reset();
        NoOfItems_L := Item_LT.Count();

        Agent_LT.Reset();
        NoOfAgents_L := Agent_LT.Count();

        Customer_LT.Reset();
        Customer_LT.SetFilter("No.", '10000..11500');
        Customer_LT.Find('-');
        repeat
            Item_LT.Reset();
            Item_LT.FindSet();
            Item_LT.Next(Random(NoOfItems_L));
            repeat
                for i := 1 to Random(4) do begin
                    j := j + 1;
                    ResultsSalesOrderAnalysis_LT.Init();
                    ResultsSalesOrderAnalysis_LT."Rec ID" := LastRecID_L + j;
                    ResultsSalesOrderAnalysis_LT."Request ID" := RequestID_P;
                    ResultsSalesOrderAnalysis_LT."Order Type" := 'TEST';
                    ResultsSalesOrderAnalysis_LT."Document No." := StrSubstNo('%1%2', 'DOC', j);
                    ResultsSalesOrderAnalysis_LT."Customer No." := Customer_LT."No.";

                    Agent_LT.Reset();
                    Agent_LT.FindSet();
                    Agent_LT.Next(Random(NoOfAgents_L));
                    ResultsSalesOrderAnalysis_LT.Agent := Agent_LT.Code;

                    ResultsSalesOrderAnalysis_LT.Season := Item_LT."BET FN Season";
                    ResultsSalesOrderAnalysis_LT."Shipment Date" := Date_L + Random(29);
                    ResultsSalesOrderAnalysis_LT."Item No." := Item_LT."No.";
                    ResultsSalesOrderAnalysis_LT."Item Category" := Item_LT."Item Category Code";
                    ResultsSalesOrderAnalysis_LT."Quantity Outst. Order" := Random(100);
                    ResultsSalesOrderAnalysis_LT."Quantity Shipped" := Random(100);
                    ResultsSalesOrderAnalysis_LT."Quantity Invoiced" := Random(100);
                    ResultsSalesOrderAnalysis_LT."Quantity Canceled" := Random(100);
                    ResultsSalesOrderAnalysis_LT."Quantity Supplied" := Random(100);
                    ResultsSalesOrderAnalysis_LT."Quantity Packed" := Random(100);
                    ResultsSalesOrderAnalysis_LT."Quantity To Pack" := Random(100);
                    ResultsSalesOrderAnalysis_LT."Quantity Overall" := ResultsSalesOrderAnalysis_LT."Quantity Outst. Order" +
                                                                       ResultsSalesOrderAnalysis_LT."Quantity Shipped" +
                                                                       ResultsSalesOrderAnalysis_LT."Quantity Invoiced" +
                                                                       ResultsSalesOrderAnalysis_LT."Quantity Canceled" +
                                                                       ResultsSalesOrderAnalysis_LT."Quantity Supplied" +
                                                                       ResultsSalesOrderAnalysis_LT."Quantity Packed" +
                                                                       ResultsSalesOrderAnalysis_LT."Quantity To Pack";
                    ResultsSalesOrderAnalysis_LT.Insert();
                end;
            until Item_LT.Next() = 0;
        until Customer_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure FillTable5407648WithRandomValues(RequestID_P: Integer)
    var
        ResultsChiefExecutiveInfo_LT: Record "BET FN Rslts Chief Exectv Info";
        Vendor_LT: Record Vendor;
        ItemCategory_LT: Record "Item Category";
        Item_LT: Record Item;
        ItemCategorySizeRun_LT: Record "BET FN Item Category Size Run";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        i: Integer;
        j: Integer;
        Date_L: Date;
        LastRecID_L: Integer;
        NoOfVendors_L: Integer;
        ItemCounter_L: Integer;
        Quantity_L: Decimal;
        TotalQuantity_L: Decimal;
        RandomPurchPrice_L: Decimal;
        RandomSalesPrice_L: Decimal;
        NoOfSizes_L: Integer;
        NoOfFields_L: Integer;
    begin
        ResultsChiefExecutiveInfo_LT.Reset();
        if ResultsChiefExecutiveInfo_LT.FindLast() then
            LastRecID_L := ResultsChiefExecutiveInfo_LT."Rec ID"
        else
            LastRecID_L := 0;

        ResultsChiefExecutiveInfo_LT.Reset();
        ResultsChiefExecutiveInfo_LT.SetRange("Request ID", RequestID_P);
        if not ResultsChiefExecutiveInfo_LT.IsEmpty() then
            ResultsChiefExecutiveInfo_LT.DeleteAll();

        Date_L := 20160131D;
        j := 0;

        Vendor_LT.Reset();
        NoOfVendors_L := Vendor_LT.Count();

        ItemCategory_LT.Reset();
        ItemCategory_LT.Find('-');
        repeat
            Item_LT.Reset();
            Item_LT.SetRange("Item Category Code", ItemCategory_LT.Code);
            if Item_LT.Find('-') then
                for ItemCounter_L := 1 to 4 do begin
                    //Kreditoren
                    Vendor_LT.Reset();
                    Vendor_LT.FindSet();
                    Vendor_LT.Next(Random(NoOfVendors_L));

                    //Verkauf
                    j := j + 1;
                    ResultsChiefExecutiveInfo_LT.Init();
                    ResultsChiefExecutiveInfo_LT."Rec ID" := LastRecID_L + j;
                    ResultsChiefExecutiveInfo_LT."Request ID" := RequestID_P;
                    ResultsChiefExecutiveInfo_LT."Item Category" := ItemCategory_LT.Code;
                    ResultsChiefExecutiveInfo_LT."Vendor No." := Vendor_LT."No.";
                    ResultsChiefExecutiveInfo_LT."Line Type" := ResultsChiefExecutiveInfo_LT."Line Type"::Sales;
                    ResultsChiefExecutiveInfo_LT."Item No." := Item_LT."No.";
                    ResultsChiefExecutiveInfo_LT."Start Date" := Date_L;
                    ResultsChiefExecutiveInfo_LT."End Date" := Date_L;

                    //Verkauf Größen
                    ItemCategorySizeRun_LT.Reset();
                    ItemCategorySizeRun_LT.SetRange("Item Category Code", ItemCategory_LT.Code);
                    if ItemCategorySizeRun_LT.FindFirst() then begin
                        SizesAssigned_LT.Reset();
                        SizesAssigned_LT.SetRange("Size Run", ItemCategorySizeRun_LT."Size Run");
                        NoOfSizes_L := SizesAssigned_LT.Count();
                        if SizesAssigned_LT.Find('-') then begin

                            Clear(RecRef_L);
                            Clear(FieldRef_L);
                            RecRef_L.GetTable(ResultsChiefExecutiveInfo_LT);
                            i := 200;
                            repeat
                                i := i + 1;
                                FieldRef_L := RecRef_L.Field(i);
                                FieldRef_L.Value(SizesAssigned_LT.Size);
                            //RecRef_L.sETTABLE(ResultsChiefExecutiveInfo_LT);
                            until SizesAssigned_LT.Next() = 0;
                            RecRef_L.SetTable(ResultsChiefExecutiveInfo_LT);

                            //Verkauf Mengen
                            Clear(RecRef_L);
                            Clear(FieldRef_L);
                            RecRef_L.GetTable(ResultsChiefExecutiveInfo_LT);
                            Quantity_L := 0;
                            TotalQuantity_L := 0;
                            NoOfFields_L := 301 + NoOfSizes_L - 1;
                            for i := 301 to NoOfFields_L do begin
                                FieldRef_L := RecRef_L.Field(i);
                                Quantity_L := Random(30);
                                FieldRef_L.Value(Quantity_L);
                                TotalQuantity_L := TotalQuantity_L + Quantity_L;
                                //RecRef_L.sETTABLE(ResultsChiefExecutiveInfo_LT);
                            end;
                            RecRef_L.SetTable(ResultsChiefExecutiveInfo_LT);
                            ResultsChiefExecutiveInfo_LT."Quantity Total" := TotalQuantity_L;

                            //Verkauf Werte
                            ResultsChiefExecutiveInfo_LT.Quantity := TotalQuantity_L;
                            ResultsChiefExecutiveInfo_LT."Quantity Old" := Random(TotalQuantity_L);
                            ResultsChiefExecutiveInfo_LT."Quantity New" := ResultsChiefExecutiveInfo_LT.Quantity - ResultsChiefExecutiveInfo_LT."Quantity Old";
                            RandomPurchPrice_L := Random(50) + Round(Random(100) / 100);
                            RandomSalesPrice_L := RandomPurchPrice_L + 20 + Random(50) + Round(Random(100) / 100);
                            ResultsChiefExecutiveInfo_LT."Cost Amount Old" := Round((ResultsChiefExecutiveInfo_LT.Quantity * RandomPurchPrice_L) * (Random(50) / 100));
                            ResultsChiefExecutiveInfo_LT."Cost Amount New" := Round((ResultsChiefExecutiveInfo_LT.Quantity * RandomPurchPrice_L) - ResultsChiefExecutiveInfo_LT."Cost Amount Old");
                            ResultsChiefExecutiveInfo_LT."Gross Sales Amount Old" := Round((ResultsChiefExecutiveInfo_LT.Quantity * RandomSalesPrice_L) * (Random(50) / 100));
                            ResultsChiefExecutiveInfo_LT."Gross Sales Amount New" := Round((ResultsChiefExecutiveInfo_LT.Quantity * RandomSalesPrice_L) - ResultsChiefExecutiveInfo_LT."Gross Sales Amount Old");
                            ResultsChiefExecutiveInfo_LT.Insert();
                        end;
                    end;

                    //Einkauf
                    j := j + 1;
                    ResultsChiefExecutiveInfo_LT.Init();
                    ResultsChiefExecutiveInfo_LT."Rec ID" := LastRecID_L + j;
                    ResultsChiefExecutiveInfo_LT."Request ID" := RequestID_P;
                    ResultsChiefExecutiveInfo_LT."Item Category" := ItemCategory_LT.Code;
                    ResultsChiefExecutiveInfo_LT."Vendor No." := Vendor_LT."No.";
                    ResultsChiefExecutiveInfo_LT."Line Type" := ResultsChiefExecutiveInfo_LT."Line Type"::Purchase;
                    ResultsChiefExecutiveInfo_LT."Item No." := Item_LT."No.";
                    ResultsChiefExecutiveInfo_LT."Start Date" := Date_L;
                    ResultsChiefExecutiveInfo_LT."End Date" := Date_L;

                    //Einkauf Größen
                    ItemCategorySizeRun_LT.Reset();
                    ItemCategorySizeRun_LT.SetRange("Item Category Code", ItemCategory_LT.Code);
                    if ItemCategorySizeRun_LT.FindFirst() then begin
                        SizesAssigned_LT.Reset();
                        SizesAssigned_LT.SetRange("Size Run", ItemCategorySizeRun_LT."Size Run");
                        NoOfSizes_L := SizesAssigned_LT.Count();
                        if SizesAssigned_LT.Find('-') then begin

                            Clear(RecRef_L);
                            Clear(FieldRef_L);
                            RecRef_L.GetTable(ResultsChiefExecutiveInfo_LT);
                            i := 200;
                            repeat
                                i := i + 1;
                                FieldRef_L := RecRef_L.Field(i);
                                FieldRef_L.Value(SizesAssigned_LT.Size);
                            //RecRef_L.sETTABLE(ResultsChiefExecutiveInfo_LT);
                            until SizesAssigned_LT.Next() = 0;
                            RecRef_L.SetTable(ResultsChiefExecutiveInfo_LT);

                            //Einkauf Mengen
                            Clear(RecRef_L);
                            Clear(FieldRef_L);
                            RecRef_L.GetTable(ResultsChiefExecutiveInfo_LT);
                            Quantity_L := 0;
                            TotalQuantity_L := 0;
                            NoOfFields_L := 301 + NoOfSizes_L - 1;
                            for i := 301 to NoOfFields_L do begin
                                FieldRef_L := RecRef_L.Field(i);
                                Quantity_L := Random(60);
                                FieldRef_L.Value(Quantity_L);
                                TotalQuantity_L := TotalQuantity_L + Quantity_L;
                                //RecRef_L.sETTABLE(ResultsChiefExecutiveInfo_LT);
                            end;
                            RecRef_L.SetTable(ResultsChiefExecutiveInfo_LT);
                            ResultsChiefExecutiveInfo_LT."Quantity Total" := TotalQuantity_L;

                            //Einkauf Werte
                            ResultsChiefExecutiveInfo_LT.Quantity := TotalQuantity_L;
                            ResultsChiefExecutiveInfo_LT."Quantity Old" := Random(TotalQuantity_L);
                            ResultsChiefExecutiveInfo_LT."Quantity New" := ResultsChiefExecutiveInfo_LT.Quantity - ResultsChiefExecutiveInfo_LT."Quantity Old";
                            RandomPurchPrice_L := Random(25) + Round(Random(100) / 100);
                            RandomSalesPrice_L := RandomPurchPrice_L + 20 + Random(50) + Round(Random(100) / 100);
                            ResultsChiefExecutiveInfo_LT."Cost Amount Old" := Round((ResultsChiefExecutiveInfo_LT.Quantity * RandomPurchPrice_L) * (Random(50) / 100));
                            ResultsChiefExecutiveInfo_LT."Cost Amount New" := Round((ResultsChiefExecutiveInfo_LT.Quantity * RandomPurchPrice_L) - ResultsChiefExecutiveInfo_LT."Cost Amount Old");
                            ResultsChiefExecutiveInfo_LT."Gross Sales Amount Old" := Round((ResultsChiefExecutiveInfo_LT.Quantity * RandomSalesPrice_L) * (Random(50) / 100));
                            ResultsChiefExecutiveInfo_LT."Gross Sales Amount New" := Round((ResultsChiefExecutiveInfo_LT.Quantity * RandomSalesPrice_L) - ResultsChiefExecutiveInfo_LT."Gross Sales Amount Old");
                            ResultsChiefExecutiveInfo_LT.Insert();
                        end;
                    end;

                    //Bestand
                    j := j + 1;
                    ResultsChiefExecutiveInfo_LT.Init();
                    ResultsChiefExecutiveInfo_LT."Rec ID" := LastRecID_L + j;
                    ResultsChiefExecutiveInfo_LT."Request ID" := RequestID_P;
                    ResultsChiefExecutiveInfo_LT."Item Category" := ItemCategory_LT.Code;
                    ResultsChiefExecutiveInfo_LT."Vendor No." := Vendor_LT."No.";
                    ResultsChiefExecutiveInfo_LT."Line Type" := ResultsChiefExecutiveInfo_LT."Line Type"::Inventory;
                    ResultsChiefExecutiveInfo_LT."Item No." := Item_LT."No.";
                    ResultsChiefExecutiveInfo_LT."Start Date" := Date_L;
                    ResultsChiefExecutiveInfo_LT."End Date" := Date_L;

                    //Bestand Größen
                    ItemCategorySizeRun_LT.Reset();
                    ItemCategorySizeRun_LT.SetRange("Item Category Code", ItemCategory_LT.Code);
                    if ItemCategorySizeRun_LT.FindFirst() then begin
                        SizesAssigned_LT.Reset();
                        SizesAssigned_LT.SetRange("Size Run", ItemCategorySizeRun_LT."Size Run");
                        NoOfSizes_L := SizesAssigned_LT.Count();
                        if SizesAssigned_LT.Find('-') then begin

                            Clear(RecRef_L);
                            Clear(FieldRef_L);
                            RecRef_L.GetTable(ResultsChiefExecutiveInfo_LT);
                            i := 200;
                            repeat
                                i := i + 1;
                                FieldRef_L := RecRef_L.Field(i);
                                FieldRef_L.Value(SizesAssigned_LT.Size);
                            //RecRef_L.sETTABLE(ResultsChiefExecutiveInfo_LT);
                            until SizesAssigned_LT.Next() = 0;
                            RecRef_L.SetTable(ResultsChiefExecutiveInfo_LT);

                            //Bestand Mengen
                            Clear(RecRef_L);
                            Clear(FieldRef_L);
                            RecRef_L.GetTable(ResultsChiefExecutiveInfo_LT);
                            Quantity_L := 0;
                            TotalQuantity_L := 0;
                            NoOfFields_L := 301 + NoOfSizes_L - 1;
                            for i := 301 to NoOfFields_L do begin
                                FieldRef_L := RecRef_L.Field(i);
                                Quantity_L := Random(100);
                                FieldRef_L.Value(Quantity_L);
                                TotalQuantity_L := TotalQuantity_L + Quantity_L;
                                //RecRef_L.sETTABLE(ResultsChiefExecutiveInfo_LT);
                            end;
                            RecRef_L.SetTable(ResultsChiefExecutiveInfo_LT);
                            ResultsChiefExecutiveInfo_LT."Quantity Total" := TotalQuantity_L;

                            //Bestand Werte
                            ResultsChiefExecutiveInfo_LT.Quantity := TotalQuantity_L;
                            ResultsChiefExecutiveInfo_LT."Quantity Old" := Random(TotalQuantity_L);
                            ResultsChiefExecutiveInfo_LT."Quantity New" := ResultsChiefExecutiveInfo_LT.Quantity - ResultsChiefExecutiveInfo_LT."Quantity Old";
                            RandomPurchPrice_L := Random(25) + Round(Random(100) / 100);
                            RandomSalesPrice_L := RandomPurchPrice_L + 20 + Random(50) + Round(Random(100) / 100);
                            ResultsChiefExecutiveInfo_LT."Cost Amount Old" := Round((ResultsChiefExecutiveInfo_LT.Quantity * RandomPurchPrice_L) * (Random(50) / 100));
                            ResultsChiefExecutiveInfo_LT."Cost Amount New" := Round((ResultsChiefExecutiveInfo_LT.Quantity * RandomPurchPrice_L) - ResultsChiefExecutiveInfo_LT."Cost Amount Old");
                            ResultsChiefExecutiveInfo_LT."Gross Sales Amount Old" := Round((ResultsChiefExecutiveInfo_LT.Quantity * RandomSalesPrice_L) * (Random(50) / 100));
                            ResultsChiefExecutiveInfo_LT."Gross Sales Amount New" := Round((ResultsChiefExecutiveInfo_LT.Quantity * RandomSalesPrice_L) - ResultsChiefExecutiveInfo_LT."Gross Sales Amount Old");
                            ResultsChiefExecutiveInfo_LT.Insert();
                        end;
                    end;

                    //Order
                    j := j + 1;
                    ResultsChiefExecutiveInfo_LT.Init();
                    ResultsChiefExecutiveInfo_LT."Rec ID" := LastRecID_L + j;
                    ResultsChiefExecutiveInfo_LT."Request ID" := RequestID_P;
                    ResultsChiefExecutiveInfo_LT."Item Category" := ItemCategory_LT.Code;
                    ResultsChiefExecutiveInfo_LT."Vendor No." := Vendor_LT."No.";
                    ResultsChiefExecutiveInfo_LT."Line Type" := ResultsChiefExecutiveInfo_LT."Line Type"::Order;
                    ResultsChiefExecutiveInfo_LT."Item No." := Item_LT."No.";
                    ResultsChiefExecutiveInfo_LT."Start Date" := Date_L;
                    ResultsChiefExecutiveInfo_LT."End Date" := Date_L;

                    //Order Größen
                    ItemCategorySizeRun_LT.Reset();
                    ItemCategorySizeRun_LT.SetRange("Item Category Code", ItemCategory_LT.Code);
                    if ItemCategorySizeRun_LT.FindFirst() then begin
                        SizesAssigned_LT.Reset();
                        SizesAssigned_LT.SetRange("Size Run", ItemCategorySizeRun_LT."Size Run");
                        NoOfSizes_L := SizesAssigned_LT.Count();
                        if SizesAssigned_LT.Find('-') then begin

                            Clear(RecRef_L);
                            Clear(FieldRef_L);
                            RecRef_L.GetTable(ResultsChiefExecutiveInfo_LT);
                            i := 200;
                            repeat
                                i := i + 1;
                                FieldRef_L := RecRef_L.Field(i);
                                FieldRef_L.Value(SizesAssigned_LT.Size);
                            //RecRef_L.sETTABLE(ResultsChiefExecutiveInfo_LT);
                            until SizesAssigned_LT.Next() = 0;
                            RecRef_L.SetTable(ResultsChiefExecutiveInfo_LT);

                            //Order Mengen
                            Clear(RecRef_L);
                            Clear(FieldRef_L);
                            RecRef_L.GetTable(ResultsChiefExecutiveInfo_LT);
                            Quantity_L := 0;
                            TotalQuantity_L := 0;
                            NoOfFields_L := 301 + NoOfSizes_L - 1;
                            for i := 301 to NoOfFields_L do begin
                                FieldRef_L := RecRef_L.Field(i);
                                Quantity_L := Random(50);
                                FieldRef_L.Value(Quantity_L);
                                TotalQuantity_L := TotalQuantity_L + Quantity_L;
                                //RecRef_L.sETTABLE(ResultsChiefExecutiveInfo_LT);
                            end;
                            RecRef_L.SetTable(ResultsChiefExecutiveInfo_LT);
                            ResultsChiefExecutiveInfo_LT."Quantity Total" := TotalQuantity_L;

                            //Order Werte
                            ResultsChiefExecutiveInfo_LT.Quantity := TotalQuantity_L;
                            ResultsChiefExecutiveInfo_LT."Quantity Old" := Random(TotalQuantity_L);
                            ResultsChiefExecutiveInfo_LT."Quantity New" := ResultsChiefExecutiveInfo_LT.Quantity - ResultsChiefExecutiveInfo_LT."Quantity Old";
                            RandomPurchPrice_L := Random(25) + Round(Random(100) / 100);
                            RandomSalesPrice_L := RandomPurchPrice_L + 20 + Random(50) + Round(Random(100) / 100);
                            ResultsChiefExecutiveInfo_LT."Cost Amount Old" := Round((ResultsChiefExecutiveInfo_LT.Quantity * RandomPurchPrice_L) * (Random(50) / 100));
                            ResultsChiefExecutiveInfo_LT."Cost Amount New" := Round((ResultsChiefExecutiveInfo_LT.Quantity * RandomPurchPrice_L) - ResultsChiefExecutiveInfo_LT."Cost Amount Old");
                            ResultsChiefExecutiveInfo_LT."Gross Sales Amount Old" := Round((ResultsChiefExecutiveInfo_LT.Quantity * RandomSalesPrice_L) * (Random(50) / 100));
                            ResultsChiefExecutiveInfo_LT."Gross Sales Amount New" := Round((ResultsChiefExecutiveInfo_LT.Quantity * RandomSalesPrice_L) - ResultsChiefExecutiveInfo_LT."Gross Sales Amount Old");
                            ResultsChiefExecutiveInfo_LT.Insert();
                        end;
                    end;


                    //Rentabilität
                    j := j + 1;
                    ResultsChiefExecutiveInfo_LT.Init();
                    ResultsChiefExecutiveInfo_LT."Rec ID" := LastRecID_L + j;
                    ResultsChiefExecutiveInfo_LT."Request ID" := RequestID_P;
                    ResultsChiefExecutiveInfo_LT."Item Category" := ItemCategory_LT.Code;
                    ResultsChiefExecutiveInfo_LT."Vendor No." := Vendor_LT."No.";
                    ResultsChiefExecutiveInfo_LT."Line Type" := ResultsChiefExecutiveInfo_LT."Line Type"::Profitability;
                    ResultsChiefExecutiveInfo_LT."Item No." := Item_LT."No.";
                    ResultsChiefExecutiveInfo_LT."Start Date" := Date_L;
                    ResultsChiefExecutiveInfo_LT."End Date" := Date_L;
                    ResultsChiefExecutiveInfo_LT.LUG := Round(Random(100) / 100);
                    ResultsChiefExecutiveInfo_LT."Success Figure" := Random(100);
                    ResultsChiefExecutiveInfo_LT.Insert();
                end;
        until ItemCategory_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure FillTable5407657WithRandomValues(RequestID_P: Integer)
    var
        ResultsOrderAnalysis_LT: Record "BET FN Results Order Analysis";
        Vendor_LT: Record Vendor;
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        i: Integer;
        j: Integer;
        OrderDate_L: Date;
        DeliveryDate_L: Date;
        LastRecID_L: Integer;
        NoOfVariants_L: Integer;
        RandomInt_L: Integer;
        RandomDec_L: Decimal;
        RandomAmount_L: Decimal;
    begin
        ResultsOrderAnalysis_LT.Reset();
        if ResultsOrderAnalysis_LT.FindLast() then
            LastRecID_L := ResultsOrderAnalysis_LT."Rec ID"
        else
            LastRecID_L := 0;

        ResultsOrderAnalysis_LT.Reset();
        ResultsOrderAnalysis_LT.SetRange("Request ID", RequestID_P);
        if not ResultsOrderAnalysis_LT.IsEmpty() then
            ResultsOrderAnalysis_LT.DeleteAll();

        OrderDate_L := 20151231D;
        DeliveryDate_L := 20160131D;
        j := 0;

        Vendor_LT.Reset();
        Vendor_LT.Find('-');
        repeat
            Item_LT.Reset();
            Item_LT.SetRange("Vendor No.", Vendor_LT."No.");
            if Item_LT.Find('-') then begin
                ItemVariant_LT.Reset();
                ItemVariant_LT.SetRange("Item No.", Item_LT."No.");
                NoOfVariants_L := ItemVariant_LT.Count();
                RandomInt_L := Random(100);
                RandomDec_L := Round(Random(99) / 100);
                RandomAmount_L := RandomInt_L + RandomDec_L;

                repeat
                    for i := 1 to Random(4) do begin
                        j := j + 1;
                        ResultsOrderAnalysis_LT.Init();
                        ResultsOrderAnalysis_LT."Rec ID" := LastRecID_L + j;
                        ResultsOrderAnalysis_LT."Request ID" := RequestID_P;
                        ResultsOrderAnalysis_LT."Item No." := Item_LT."No.";

                        ItemVariant_LT.Reset();
                        ItemVariant_LT.FindSet();
                        ItemVariant_LT.Next(Random(NoOfVariants_L));
                        ResultsOrderAnalysis_LT."Colour Code" := ItemVariant_LT."BET FN Colour";
                        ResultsOrderAnalysis_LT.Size := ItemVariant_LT."BET FN Size";

                        ResultsOrderAnalysis_LT."Vendor No." := Vendor_LT."No.";
                        ResultsOrderAnalysis_LT."Season Code" := Item_LT."BET FN Season";
                        ResultsOrderAnalysis_LT."Order Code" := StrSubstNo('%1%2', 'ORDER', j);
                        ResultsOrderAnalysis_LT."Document No." := StrSubstNo('%1%2', 'DOC', j);
                        ResultsOrderAnalysis_LT."Order Date" := OrderDate_L + Random(31);
                        ResultsOrderAnalysis_LT."Delivery Date" := DeliveryDate_L + Random(29);
                        ResultsOrderAnalysis_LT."Total Quantity" := Random(9999);
                        ResultsOrderAnalysis_LT."Quantity Outst. Order" := Random(9999);
                        ResultsOrderAnalysis_LT."Quantity Advice" := Random(9999);
                        ResultsOrderAnalysis_LT."Total Amount" := ResultsOrderAnalysis_LT."Total Quantity" * RandomAmount_L;
                        ResultsOrderAnalysis_LT."Amount Outst. Order" := ResultsOrderAnalysis_LT."Quantity Outst. Order" * RandomAmount_L;
                        ResultsOrderAnalysis_LT."Sales Gross Amount" := ResultsOrderAnalysis_LT."Total Quantity" * (Random(50) + RandomAmount_L);
                        ResultsOrderAnalysis_LT."Sales Gross Profit" := ResultsOrderAnalysis_LT."Sales Gross Amount" * Random(100) / 100;
                        ResultsOrderAnalysis_LT.Insert();
                    end;
                until Item_LT.Next() = 0;
            end;

        until Vendor_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure FillTable5407659WithRandomValues(RequestID_P: Integer)
    var
        ResultsDailySalesComparison_LT: Record "BET FN Results Dly Sales Cmpsn";
        Location_LT: Record Location;
        i: Integer;
        j: Integer;
        Date_L: Date;
        DateCY_L: Date;
        LastRecID_L: Integer;
    begin
        ResultsDailySalesComparison_LT.Reset();
        if ResultsDailySalesComparison_LT.FindLast() then
            LastRecID_L := ResultsDailySalesComparison_LT."Rec ID"
        else
            LastRecID_L := 0;

        ResultsDailySalesComparison_LT.Reset();
        ResultsDailySalesComparison_LT.SetRange("Request ID", RequestID_P);
        if not ResultsDailySalesComparison_LT.IsEmpty() then
            ResultsDailySalesComparison_LT.DeleteAll();

        Date_L := 20160131D;
        j := 0;

        Location_LT.Reset();
        Location_LT.Find('-');
        repeat
            for i := 1 to 29 do begin
                j := j + 1;
                DateCY_L := Date_L + i;
                ResultsDailySalesComparison_LT.Init();
                ResultsDailySalesComparison_LT."Rec ID" := LastRecID_L + j;
                ResultsDailySalesComparison_LT."Request ID" := RequestID_P;
                ResultsDailySalesComparison_LT."Location Code" := Location_LT.Code;
                ResultsDailySalesComparison_LT."Date CY" := DateCY_L;
                ResultsDailySalesComparison_LT."Net Sales Amount CY" := Random(99999);
                ResultsDailySalesComparison_LT."Net Sales Amount PY" := Random(99999);
                ResultsDailySalesComparison_LT.Insert();
            end;
        until Location_LT.Next() = 0;

        ResultsDailySalesComparison_LT.Reset();
        ResultsDailySalesComparison_LT.SetRange("Request ID", RequestID_P);
        ResultsDailySalesComparison_LT.FindSet();
        repeat
            ResultsDailySalesComparison_LT."Sales Gross Profit CY" := ResultsDailySalesComparison_LT."Net Sales Amount CY" * Random(10) / 100;
            ResultsDailySalesComparison_LT."Sales Gross Profit PY" := ResultsDailySalesComparison_LT."Net Sales Amount PY" * Random(10) / 100;
            ResultsDailySalesComparison_LT.Modify();
        until ResultsDailySalesComparison_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure FillTable5407661WithRandomValues(RequestID_P: Integer)
    var
        ResultsPriceLevelAnalysis_LT: Record "BET FN Results Pr Lvl Analy ";
        MainWaregroup_LT: Record "BET FN Main Waregroup";
        ItemCategory_LT: Record "Item Category";
        PriceClassRanges_LT: Record "BET FN Price Class Rngs";
        i: Integer;
        j: Integer;
        Date_L: Date;
        DateCY_L: Date;
        LastRecID_L: Integer;
    begin
        ResultsPriceLevelAnalysis_LT.Reset();
        if ResultsPriceLevelAnalysis_LT.FindLast() then
            LastRecID_L := ResultsPriceLevelAnalysis_LT."Rec ID"
        else
            LastRecID_L := 0;

        ResultsPriceLevelAnalysis_LT.Reset();
        ResultsPriceLevelAnalysis_LT.SetRange("Request ID", RequestID_P);
        if not ResultsPriceLevelAnalysis_LT.IsEmpty() then
            ResultsPriceLevelAnalysis_LT.DeleteAll();

        Date_L := 20160131D;
        j := 0;

        MainWaregroup_LT.Reset();
        MainWaregroup_LT.Find('-');
        repeat
            ItemCategory_LT.Reset();
            ItemCategory_LT.SetRange("BET FN Main Waregroup", MainWaregroup_LT.Code);
            if ItemCategory_LT.Find('-') then
                repeat
                    PriceClassRanges_LT.Reset();
                    PriceClassRanges_LT.SetRange("Price Class Code", ItemCategory_LT."BET FN Price Class Code");
                    if PriceClassRanges_LT.Find('-') then
                        repeat
                            j := j + 1;
                            DateCY_L := Date_L + i;
                            ResultsPriceLevelAnalysis_LT.Init();
                            ResultsPriceLevelAnalysis_LT."Rec ID" := LastRecID_L + j;
                            ResultsPriceLevelAnalysis_LT."Request ID" := RequestID_P;
                            ResultsPriceLevelAnalysis_LT."Key Date" := DateCY_L;
                            ResultsPriceLevelAnalysis_LT."Main Waregroup" := MainWaregroup_LT.Code;
                            ResultsPriceLevelAnalysis_LT."Item Category" := ItemCategory_LT.Code;
                            ResultsPriceLevelAnalysis_LT."Price Class" := PriceClassRanges_LT."Price Class Code";
                            ResultsPriceLevelAnalysis_LT."Price Area" := PriceClassRanges_LT.Area;
                            ResultsPriceLevelAnalysis_LT."From Sales Price Level" := PriceClassRanges_LT."From Price";
                            ResultsPriceLevelAnalysis_LT."To Sales Price Level" := PriceClassRanges_LT."To Price";
                            ResultsPriceLevelAnalysis_LT."Inventory Quantity" := Random(1000);
                            ResultsPriceLevelAnalysis_LT."Inventory Cost Amount" := ResultsPriceLevelAnalysis_LT."Inventory Quantity" * Random(10);
                            ResultsPriceLevelAnalysis_LT."Key Date Sales Quantity" := Random(1000);
                            ResultsPriceLevelAnalysis_LT."Key Date Sales Gross Amount" := ResultsPriceLevelAnalysis_LT."Key Date Sales Quantity" * Random(50);
                            ResultsPriceLevelAnalysis_LT."Key Date Sales Gross Profit" := ResultsPriceLevelAnalysis_LT."Key Date Sales Gross Amount" * Random(10) / 100;
                            ResultsPriceLevelAnalysis_LT."Month Sales Quantity" := Random(1000);
                            ResultsPriceLevelAnalysis_LT."Month Sales Gross Amount" := ResultsPriceLevelAnalysis_LT."Month Sales Quantity" * Random(50);
                            ResultsPriceLevelAnalysis_LT."Month Sales Gross Profit" := ResultsPriceLevelAnalysis_LT."Month Sales Gross Amount" * Random(10) / 100;
                            ResultsPriceLevelAnalysis_LT."Year Sales Quantity" := Random(1000);
                            ResultsPriceLevelAnalysis_LT."Year Sales Gross Amount" := ResultsPriceLevelAnalysis_LT."Year Sales Quantity" * Random(50);
                            ResultsPriceLevelAnalysis_LT."Year Sales Gross Profit" := ResultsPriceLevelAnalysis_LT."Year Sales Gross Amount" * Random(10) / 100;
                            ResultsPriceLevelAnalysis_LT.Insert();
                        until PriceClassRanges_LT.Next() = 0;
                until ItemCategory_LT.Next() = 0;
        until MainWaregroup_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure FillTable5407663WithRandomValues(RequestID_P: Integer)
    var
        ResultsNetSalesDaily_LT: Record "BET FN Results Net Sales Daily";
        Location_LT: Record Location;
        i: Integer;
        j: Integer;
        Date_L: Date;
        DateCY_L: Date;
        LastRecID_L: Integer;
        RandomInt_L: Integer;
        RandomDec_L: Decimal;
        RandomPurchPrice_L: Decimal;
        RandomSalesPrice_L: Decimal;
    begin
        ResultsNetSalesDaily_LT.Reset();
        if ResultsNetSalesDaily_LT.FindLast() then
            LastRecID_L := ResultsNetSalesDaily_LT."Rec ID"
        else
            LastRecID_L := 0;

        ResultsNetSalesDaily_LT.Reset();
        ResultsNetSalesDaily_LT.SetRange("Request ID", RequestID_P);
        if not ResultsNetSalesDaily_LT.IsEmpty() then
            ResultsNetSalesDaily_LT.DeleteAll();

        Date_L := 20160131D;
        j := 0;

        Location_LT.Reset();
        Location_LT.Find('-');
        repeat
            RandomInt_L := Random(50) + 10;
            RandomDec_L := Round(Random(100) / 100);
            RandomPurchPrice_L := RandomInt_L + RandomDec_L;
            RandomSalesPrice_L := RandomInt_L + RandomDec_L + 20 + Random(20);
            j := j + 1;
            DateCY_L := Date_L + i;
            ResultsNetSalesDaily_LT.Init();
            ResultsNetSalesDaily_LT."Rec ID" := LastRecID_L + j;
            ResultsNetSalesDaily_LT."Request ID" := RequestID_P;
            ResultsNetSalesDaily_LT."Location Code" := Location_LT.Code;
            ResultsNetSalesDaily_LT."Key Date" := DateCY_L;
            ResultsNetSalesDaily_LT."Inventory Quantity" := Random(1000);
            ResultsNetSalesDaily_LT."Inventory Cost Amount" := ResultsNetSalesDaily_LT."Inventory Quantity" * RandomPurchPrice_L;

            ResultsNetSalesDaily_LT."Key Date Sales Quantity CY" := Random(1000);
            ResultsNetSalesDaily_LT."Key Date Sales Quantity PY" := Random(1000);
            ResultsNetSalesDaily_LT."Key Date Net Sales Amount CY" := ResultsNetSalesDaily_LT."Key Date Sales Quantity CY" * RandomSalesPrice_L;
            ResultsNetSalesDaily_LT."Key Date Net Sales Amount PY" := ResultsNetSalesDaily_LT."Key Date Sales Quantity PY" * RandomSalesPrice_L;
            ResultsNetSalesDaily_LT."Key Date Gross Profit CY" := ResultsNetSalesDaily_LT."Key Date Net Sales Amount CY" -
                                                                 (ResultsNetSalesDaily_LT."Key Date Net Sales Amount CY" * 0.19) -
                                                                 (ResultsNetSalesDaily_LT."Key Date Sales Quantity CY" * RandomPurchPrice_L);
            ResultsNetSalesDaily_LT."Key Date Gross Profit PY" := ResultsNetSalesDaily_LT."Key Date Net Sales Amount PY" -
                                                                 (ResultsNetSalesDaily_LT."Key Date Net Sales Amount PY" * 0.19) -
                                                                 (ResultsNetSalesDaily_LT."Key Date Sales Quantity PY" * RandomPurchPrice_L);

            ResultsNetSalesDaily_LT."Month Sales Quantity CY" := (ResultsNetSalesDaily_LT."Key Date Sales Quantity CY" * 10) + Random(3000);
            ResultsNetSalesDaily_LT."Month Sales Quantity PY" := (ResultsNetSalesDaily_LT."Key Date Sales Quantity PY" * 10) + Random(3000);
            ResultsNetSalesDaily_LT."Month Net Sales Amount CY" := ResultsNetSalesDaily_LT."Month Sales Quantity CY" * RandomSalesPrice_L;
            ResultsNetSalesDaily_LT."Month Net Sales Amount PY" := ResultsNetSalesDaily_LT."Month Sales Quantity PY" * RandomSalesPrice_L;
            ResultsNetSalesDaily_LT."Month Gross Profit CY" := ResultsNetSalesDaily_LT."Month Net Sales Amount CY" -
                                                              (ResultsNetSalesDaily_LT."Month Net Sales Amount CY" * 0.19) -
                                                              (ResultsNetSalesDaily_LT."Month Sales Quantity CY" * RandomPurchPrice_L);
            ResultsNetSalesDaily_LT."Month Gross Profit PY" := ResultsNetSalesDaily_LT."Month Net Sales Amount PY" -
                                                              (ResultsNetSalesDaily_LT."Month Net Sales Amount PY" * 0.19) -
                                                              (ResultsNetSalesDaily_LT."Month Sales Quantity PY" * RandomPurchPrice_L);

            ResultsNetSalesDaily_LT."Year Sales Quantity CY" := (ResultsNetSalesDaily_LT."Month Sales Quantity CY" * 5) + Random(40000);
            ResultsNetSalesDaily_LT."Year Sales Quantity PY" := (ResultsNetSalesDaily_LT."Month Sales Quantity PY" * 5) + Random(40000);
            ResultsNetSalesDaily_LT."Year Net Sales Amount CY" := ResultsNetSalesDaily_LT."Year Sales Quantity CY" * RandomSalesPrice_L;
            ResultsNetSalesDaily_LT."Year Net Sales Amount PY" := ResultsNetSalesDaily_LT."Year Sales Quantity PY" * RandomSalesPrice_L;
            ResultsNetSalesDaily_LT."Year Gross Profit CY" := ResultsNetSalesDaily_LT."Year Net Sales Amount CY" -
                                                             (ResultsNetSalesDaily_LT."Year Net Sales Amount CY" * 0.19) -
                                                             (ResultsNetSalesDaily_LT."Year Sales Quantity CY" * RandomPurchPrice_L);
            ResultsNetSalesDaily_LT."Year Gross Profit PY" := ResultsNetSalesDaily_LT."Year Net Sales Amount PY" -
                                                             (ResultsNetSalesDaily_LT."Year Net Sales Amount PY" * 0.19) -
                                                             (ResultsNetSalesDaily_LT."Year Sales Quantity PY" * RandomPurchPrice_L);
            ResultsNetSalesDaily_LT.Insert();
        until Location_LT.Next() = 0;
    end;
}

