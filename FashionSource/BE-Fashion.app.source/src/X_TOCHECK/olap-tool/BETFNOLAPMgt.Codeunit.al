/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
codeunit 5407609 "BET FN OLAP Mgt"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    Access = Public;
#pragma warning disable AL0432 // Agent will be moved to Commission module in future. Object in X_TOCHECK. No migration of this function yet.
    Permissions = tabledata "BET FN Agent" = r,
#pragma warning restore AL0432 // Agent will be moved to Commission module in future. Object in X_TOCHECK. No migration of this function yet.
        tabledata "BET FN BI Test Tool Parameter" = m,
        tabledata "BET FN BI Test Tool Results" = rimd,
        tabledata "BET FN Brand" = r,
        tabledata "BET FN Division" = r,
        tabledata "BET FN Item Category Size Run" = r,
        tabledata "BET FN Main Waregroup" = r,
        tabledata "BET FN Order Type" = r,
        tabledata "BET FN Param Brf Info By Mth" = r,
        tabledata "BET FN Price Class Rngs" = r,
        tabledata "BET FN Results Brf Info By Mth" = ri,
        tabledata "BET FN Results Dly Sales Cmpsn" = rmid,
        tabledata "BET FN Results Net Sales Daily" = rid,
        tabledata "BET FN Results Order Analysis" = rid,
        tabledata "BET FN Results Pr Lvl Analy" = rid,
        tabledata "BET FN Rslts Chief Exectv Info" = rid,
        tabledata "BET FN Rslts Sales Ord Analy" = rid,
        tabledata "BET FN Season" = r,
        tabledata "BET FN Sizes Assigned" = r,
        tabledata "BET FN Stock Value Entry" = r,
        tabledata "Customer" = r,
        tabledata "Item" = r,
        tabledata "Item Category" = r,
        tabledata "Item Variant" = r,
        tabledata "Location" = r,
        tabledata "Purchase Line" = r,
        tabledata "Sales Line" = r,
        tabledata "Value Entry" = r,
        tabledata "Vendor" = r;

    var
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        RecordInTableNotFoundErr: Label 'Record %1 in table %2 was not found', Comment = '%1 %2';

    /// <summary>
    /// CreateAnalysisMonthResultTable.
    /// </summary>
    /// <param name="BETFNResultsBrfInfoByMth">VAR Record "BET FN Results Brf Info By Mth".</param>
    /// <param name="BETFNParamBrfInfoByMth">Record "BET FN Param Brf Info By Mth".</param>
    procedure CreateAnalysisMonthResultTable(var BETFNResultsBrfInfoByMth: Record "BET FN Results Brf Info By Mth"; BETFNParamBrfInfoByMth: Record "BET FN Param Brf Info By Mth")
    var
        EndDateMonth: Date;
        EndDateMonthPrevYear: Date;
        StartDateMonth: Date;
        StartDateMonthPrevYear: Date;
    begin
        // Creation of result table with month rows
        BETFNResultsBrfInfoByMth.Reset();

        //Calculation for start and end date of months for the current and prior year
        StartDateMonth := BETFNParamBrfInfoByMth."Start Date";
        EndDateMonth := CalcDate('<+1M-1D>', StartDateMonth);
        StartDateMonthPrevYear := CalcDate('<-1Y>', StartDateMonth);
        EndDateMonthPrevYear := CalcDate('<+1M-1D>', StartDateMonthPrevYear);

        if EndDateMonth < BETFNParamBrfInfoByMth."End Date" then
            repeat
                //Creation of month rows
                BETFNResultsBrfInfoByMth.Init();
                BETFNResultsBrfInfoByMth."Rec ID" := GetNextRecID();
                BETFNResultsBrfInfoByMth."Request ID" := BETFNParamBrfInfoByMth."Request ID";
                BETFNResultsBrfInfoByMth."Start Date" := StartDateMonth;
                BETFNResultsBrfInfoByMth."End Date" := EndDateMonth;
                BETFNResultsBrfInfoByMth."PY Start Date" := StartDateMonthPrevYear;
                BETFNResultsBrfInfoByMth."PY End Date" := EndDateMonthPrevYear;
                BETFNResultsBrfInfoByMth.Insert();

                //Calculation new month and month of the prior year
                StartDateMonth := CalcDate('<+1D>', EndDateMonth);
                EndDateMonth := CalcDate('<+1M-1D>', StartDateMonth);
                StartDateMonthPrevYear := CalcDate('<+1D>', EndDateMonthPrevYear);
                EndDateMonthPrevYear := CalcDate('<+1M-1D>', StartDateMonthPrevYear);
            until EndDateMonth >= BETFNParamBrfInfoByMth."End Date";

        //Last month
        BETFNResultsBrfInfoByMth.Init();
        BETFNResultsBrfInfoByMth."Rec ID" := GetNextRecID();
        BETFNResultsBrfInfoByMth."Request ID" := BETFNParamBrfInfoByMth."Request ID";
        BETFNResultsBrfInfoByMth."Start Date" := StartDateMonth;
        BETFNResultsBrfInfoByMth."End Date" := BETFNParamBrfInfoByMth."End Date";
        BETFNResultsBrfInfoByMth."PY Start Date" := StartDateMonthPrevYear;
        BETFNResultsBrfInfoByMth."PY End Date" := EndDateMonthPrevYear;
        BETFNResultsBrfInfoByMth.Insert();
    end;

    /// <summary>
    /// GetNextRecID.
    /// </summary>
    /// <returns>Return variable RecID of type Integer.</returns>
    procedure GetNextRecID() RecID: Integer
    var
        BETFNResultsBrfInfoByMth: Record "BET FN Results Brf Info By Mth";
    begin
        BETFNResultsBrfInfoByMth.Reset();
        if not BETFNResultsBrfInfoByMth.FindLast() then
            RecID := 1
        else
            RecID := BETFNResultsBrfInfoByMth."Rec ID" + 1;
    end;

    /// <summary>
    /// GetNextRequestID.
    /// </summary>
    /// <returns>Return variable RequestID of type Integer.</returns>
    procedure GetNextRequestID() RequestID: Integer
    var
        BETFNParamBrfInfoByMth: Record "BET FN Param Brf Info By Mth";
    begin
        BETFNParamBrfInfoByMth.Reset();
        if not BETFNParamBrfInfoByMth.FindLast() then
            RequestID := 1
        else
            RequestID := BETFNParamBrfInfoByMth."Request ID" + 1;
    end;

    /// <summary>
    /// SetInitDate.
    /// </summary>
    /// <param name="StartDate">VAR Date.</param>
    /// <param name="EndDate">VAR Date.</param>
    procedure SetInitDate(var StartDate: Date; var EndDate: Date)
    begin
        Clear(StartDate);
        Clear(EndDate);
        StartDate := CalcDate('<D1>', CalcDate('<-1Y-1M>', WorkDate()));
        EndDate := CalcDate('<-1D>', WorkDate());
    end;

    /// <summary>
    /// CheckEndDate.
    /// </summary>
    /// <param name="StartDate">Date.</param>
    /// <param name="EndDate">Date.</param>
    procedure CheckEndDate(StartDate: Date; EndDate: Date)
    var
        StartDateMustBeBeforeEndDateErr: Label 'The start date has to be before the end date';
    begin
        if StartDate > EndDate then
            Error(StartDateMustBeBeforeEndDateErr);
    end;

    /// <summary>
    /// CheckStartDate.
    /// </summary>
    /// <param name="StartDate">Date.</param>
    procedure CheckStartDate(StartDate: Date)
    var
        StartDateMustNotBeEmptyErr: Label 'The starting date is not allowed to be empty';
    begin
        if Format(StartDate) = '' then
            Error(StartDateMustNotBeEmptyErr);
    end;

    /// <summary>
    /// CheckAgentFilter.
    /// </summary>
    /// <param name="FilterText">Text.</param>
    procedure CheckAgentFilter(FilterText: Text)
    var
#pragma warning disable AL0432 // Agent will be moved to Commission module in future. Object in X_TOCHECK. No migration of this function yet.
        BETFNAgent: Record "BET FN Agent";
#pragma warning restore AL0432 // Agent will be moved to Commission module in future. Object in X_TOCHECK. No migration of this function yet.
    begin
        BETFNAgent.Reset();
        if FilterText <> '' then begin
            BETFNAgent.SetFilter(Code, FilterText);
            if not BETFNAgent.FindSet() then
                Error(RecordInTableNotFoundErr, FilterText, BETFNAgent.TableCaption());
        end;
    end;

    /// <summary>
    /// CheckBrandFilter.
    /// </summary>
    /// <param name="FilterText">Text.</param>
    procedure CheckBrandFilter(FilterText: Text)
    var
        BETFNBrand: Record "BET FN Brand";
    begin
        BETFNBrand.Reset();
        if FilterText <> '' then begin
            BETFNBrand.SetFilter(Code, FilterText);
            if not BETFNBrand.FindSet() then
                Error(RecordInTableNotFoundErr, FilterText, BETFNBrand.TableCaption());
        end;
    end;

    /// <summary>
    /// CheckCustomerFilter.
    /// </summary>
    /// <param name="FilterText">Text.</param>
    procedure CheckCustomerFilter(FilterText: Text)
    var
        Customer: Record Customer;
    begin
        Customer.Reset();
        if FilterText <> '' then begin
            Customer.SetFilter("No.", FilterText);
            if not Customer.FindSet() then
                Error(RecordInTableNotFoundErr, FilterText, Customer.TableCaption());
        end;
    end;

    /// <summary>
    /// CheckDivisionFilter.
    /// </summary>
    /// <param name="FilterText">Text.</param>
    procedure CheckDivisionFilter(FilterText: Text)
    var
        BETFNDivision: Record "BET FN Division";
    begin
        BETFNDivision.Reset();
        if FilterText <> '' then begin
            BETFNDivision.SetFilter(Code, FilterText);
            if not BETFNDivision.FindSet() then
                Error(RecordInTableNotFoundErr, FilterText, BETFNDivision.TableCaption());
        end;
    end;

    /// <summary>
    /// CheckItemFilter.
    /// </summary>
    /// <param name="FilterText">Text.</param>
    procedure CheckItemFilter(FilterText: Text)
    var
        Item: Record Item;
    begin
        Item.Reset();
        if FilterText <> '' then begin
            Item.SetFilter("No.", FilterText);
            if not Item.FindSet() then
                Error(RecordInTableNotFoundErr, FilterText, Item.TableCaption());
        end;
    end;

    /// <summary>
    /// CheckItemCategoryFilter.
    /// </summary>
    /// <param name="FilterText">Text.</param>
    procedure CheckItemCategoryFilter(FilterText: Text)
    var
        ItemCategory: Record "Item Category";
    begin
        ItemCategory.Reset();
        if FilterText <> '' then begin
            ItemCategory.SetFilter(Code, FilterText);
            if not ItemCategory.FindSet() then
                Error(RecordInTableNotFoundErr, FilterText, ItemCategory.TableCaption());
        end;
    end;

    /// <summary>
    /// CheckLocationFilter.
    /// </summary>
    /// <param name="FilterText">Text.</param>
    procedure CheckLocationFilter(FilterText: Text)
    var
        Location: Record Location;
    begin
        Location.Reset();
        if FilterText <> '' then begin
            Location.SetFilter(Code, FilterText);
            if not Location.FindSet() then
                Error(RecordInTableNotFoundErr, FilterText, Location.TableCaption());
        end;
    end;

    /// <summary>
    /// CheckMainWaregroupFilter.
    /// </summary>
    /// <param name="FilterText">Text.</param>
    procedure CheckMainWaregroupFilter(FilterText: Text)
    var
        BETFNMainWaregroup: Record "BET FN Main Waregroup";
    begin
        BETFNMainWaregroup.Reset();
        if FilterText <> '' then begin
            BETFNMainWaregroup.SetFilter(Code, FilterText);
            if not BETFNMainWaregroup.FindSet() then
                Error(RecordInTableNotFoundErr, FilterText, BETFNMainWaregroup.TableCaption());
        end;
    end;

    /// <summary>
    /// CheckOrderTypeFilter.
    /// </summary>
    /// <param name="FilterText">Text.</param>
    procedure CheckOrderTypeFilter(FilterText: Text)
    var
        BETFNOrderType: Record "BET FN Order Type";
    begin
        BETFNOrderType.Reset();
        if FilterText <> '' then begin
            BETFNOrderType.SetFilter(Code, FilterText);
            if not BETFNOrderType.FindSet() then
                Error(RecordInTableNotFoundErr, FilterText, BETFNOrderType.TableCaption());
        end;
    end;

    /// <summary>
    /// CheckSeasonFilter.
    /// </summary>
    /// <param name="FilterText">Text.</param>
    procedure CheckSeasonFilter(FilterText: Text)
    var
        BETFNSeason: Record "BET FN Season";
    begin
        BETFNSeason.Reset();
        if FilterText <> '' then begin
            BETFNSeason.SetFilter(Code, FilterText);
            if not BETFNSeason.FindSet() then
                Error(RecordInTableNotFoundErr, FilterText, BETFNSeason.TableCaption());
        end;
    end;

    /// <summary>
    /// CheckVendorFilter.
    /// </summary>
    /// <param name="FilterText">Text.</param>
    procedure CheckVendorFilter(FilterText: Text)
    var
        Vendor: Record Vendor;
    begin
        Vendor.Reset();
        if FilterText <> '' then begin
            Vendor.SetFilter("No.", FilterText);
            if not Vendor.FindSet() then
                Error(RecordInTableNotFoundErr, FilterText, Vendor.TableCaption());
        end;
    end;

    /// <summary>
    /// StartComparison.
    /// </summary>
    /// <param name="BETFNBITestToolParameter">VAR Record "BET FN BI Test Tool Parameter".</param>
    /// <param name="BETFNBITestToolResults">VAR Record "BET FN BI Test Tool Results".</param>
    procedure StartComparison(var BETFNBITestToolParameter: Record "BET FN BI Test Tool Parameter"; var BETFNBITestToolResults: Record "BET FN BI Test Tool Results")
    var
        BITestToolResults: Record "BET FN BI Test Tool Results";
        StockValueEntryInvt: Record "BET FN Stock Value Entry";
        StockValueEntryPurch: Record "BET FN Stock Value Entry";
        Item: Record Item;
        PurchaseLine: Record "Purchase Line";
        ValueEntryInvt: Record "Value Entry";
        ValueEntryPurch: Record "Value Entry";
        ValueEntrySales: Record "Value Entry";
        Apostrophe: Char;
        //ODBCConnection: Automation;
        AverageInventory: Decimal;
        DiscountAmount: Decimal;
        ExpectedReduction: Decimal;
        FinalInventory: Decimal;
        InitialInventory: Decimal;
        OutStockMovement: Decimal;
        SalesStockValueInvt: Decimal;
        CompareDataLbl: Label 'Compare data';
    begin
        //Creation of request for BI-data
        BETFNBITestToolResults.Reset();
        BETFNBITestToolResults.SetRange("Request ID", BETFNBITestToolParameter."Request ID");
        BETFNBITestToolResults.DeleteAll();

        //Control character for replacement of inverted commas
        Apostrophe := 39;

        BETFNBITestToolParameter."Item Filter" := DelChr(BETFNBITestToolParameter."Item Filter", '=', Format(Apostrophe));
        BETFNBITestToolParameter."Brand Filter" := DelChr(BETFNBITestToolParameter."Brand Filter", '=', Format(Apostrophe));
        BETFNBITestToolParameter."Location Filter" := DelChr(BETFNBITestToolParameter."Location Filter", '=', Format(Apostrophe));
        BETFNBITestToolParameter."Season Filter" := DelChr(BETFNBITestToolParameter."Season Filter", '=', Format(Apostrophe));
        BETFNBITestToolParameter."Item Category Filter" := DelChr(BETFNBITestToolParameter."Item Category Filter", '=', Format(Apostrophe));
        BETFNBITestToolParameter."Main Waregroup Filter" := DelChr(BETFNBITestToolParameter."Main Waregroup Filter", '=', Format(Apostrophe));
        BETFNBITestToolParameter."Division Filter" := DelChr(BETFNBITestToolParameter."Division Filter", '=', Format(Apostrophe));
        BETFNBITestToolParameter."Vendor Filter" := DelChr(BETFNBITestToolParameter."Vendor Filter", '=', Format(Apostrophe));
        BETFNBITestToolParameter."Customer Filter" := DelChr(BETFNBITestToolParameter."Customer Filter", '=', Format(Apostrophe));
        BETFNBITestToolParameter."Agent Filter" := DelChr(BETFNBITestToolParameter."Agent Filter", '=', Format(Apostrophe));
        BETFNBITestToolParameter.Modify();
        //Abfrage BI --> Füllen der BI-Felder in Ergebnistabelle
        //if Confirm(Text001) then begin

        //  //Setuptabelle auf Pflichtfelder prüfen
        //  OLAPSetup.Get();
        //  OLAPSetup.TestField("OLEDB User");
        //  OLAPSetup.TestField("OLEDB PW");
        //  OLAPSetup.TestField("Connection Timeout");
        //  OLAPSetup.TestField("Command Timeout");

        //  //ConnectionString erstellen
        //  ConnectionString := '';
        //  ConnectionString := CreateConnectionString();

        //  //SQL Aufruf starten
        //  CREATE(ODBCConnection,false,true);
        //  ODBCConnection.ConnectionTimeout := OLAPSetup."Connection Timeout";
        //  ODBCConnection.CommandTimeout := OLAPSetup."Command Timeout";
        //  ODBCConnection.Open(ConnectionString,OLAPSetup."OLEDB User",OLAPSetup."OLEDB PW");

        //  Commit();
        //  ODBCConnection.Execute(StrSubstNo('EXEC bv_BI_Testtool ''%1'',''%2''',COMPANYNAME,BITestToolParameter_PT."Request ID"));

        //  //Verbindung beenden
        //  ODBCConnection.Close();

        //  //Sperren aufheben
        //  Commit();
        //end;

        BETFNBITestToolParameter.Processed := true;
        BETFNBITestToolParameter.Modify();
        //.. FN CLI 27.01.16

        BITestToolResults.Reset();
        BITestToolResults.SetRange("Request ID", BETFNBITestToolParameter."Request ID");

        //Creation fields NAV
        CreateRecord(BETFNBITestToolParameter, BETFNBITestToolResults);

        //Request NAV --> Filling NAV-fields in result table --> Function
        BITestToolResults.Reset();
        BITestToolResults.SetRange("Request ID", BETFNBITestToolParameter."Request ID");
        BITestToolResults.SetFilter("Item No.", '<>%1', '');
        if BITestToolResults.FindSet(true) then begin
            //Opening dialogue
            Clear(DialogMgt);
            DialogMgt.OpenDialog(BITestToolResults.Count(), CompareDataLbl);
            repeat

                //Enriching data
                Item.Get(BITestToolResults."Item No.");
                BITestToolResults.Brand := Item."BET FN Brand";
                BITestToolResults."Item Category Code" := Item."Item Category Code";
                BITestToolResults."Main Waregroup" := Item."BET FN Main Waregroup";
                BITestToolResults.Season := Item."BET FN Season";
                BITestToolResults.Division := Item."BET FN Division";

                //Sale
                ValueEntrySales.Reset();
                ValueEntrySales.SetCurrentKey("Item No.", "Variant Code", "BET FN Colour", "BET FN Size Run", "BET FN Size", "Item Ledger Entry Type", "Location Code", "Entry Type", "BET FN Physical Inventory", "Drop Shipment", "BET FN Item Category Code", "Posting Date");
                ValueEntrySales.SetRange("Item Ledger Entry Type", ValueEntrySales."Item Ledger Entry Type"::Sale);
                ValueEntrySales.SetRange("Posting Date", BETFNBITestToolParameter."Start Date", BETFNBITestToolParameter."End Date");
                if BITestToolResults."Item No." <> '' then
                    ValueEntrySales.SetRange("Item No.", BITestToolResults."Item No.");
                if BITestToolResults."Variant Code" <> '' then
                    ValueEntrySales.SetRange("Variant Code", BITestToolResults."Variant Code");
                if BITestToolResults."Location Code" <> '' then
                    ValueEntrySales.SetRange("Location Code", BITestToolResults."Location Code");
                ValueEntrySales.CalcSums("Cost Amount (Actual)", "Cost Amount (Expected)", "BET FN Realized Gs Sales Amt", "BET FN Discount Amount Gs LCY", "Item Ledger Entry Quantity", "BET FN Discount Amount Gs LCY");

                BITestToolResults."NAV Sale Quantity" := ValueEntrySales."Item Ledger Entry Quantity" * -1;
                BITestToolResults."NAV Sale Cost Amount" := (ValueEntrySales."Cost Amount (Actual)" + ValueEntrySales."Cost Amount (Expected)") * -1;
                BITestToolResults."NAV Sale Gross Amount" := ValueEntrySales."BET FN Realized Gs Sales Amt" * -1;
                BITestToolResults."NAV Sale Disc Amount Gross" := ValueEntrySales."BET FN Discount Amount Gs LCY" * -1;

                if BITestToolResults."NAV Sale Cost Amount" <> 0 then
                    BITestToolResults."NAV Sale Margin" := ((BITestToolResults."NAV Sale Gross Amount" - BITestToolResults."NAV Sale Cost Amount") / BITestToolResults."NAV Sale Cost Amount") * 100
                else
                    BITestToolResults."NAV Sale Margin" := 0;

                if (BITestToolResults."NAV Sale Gross Amount" <> 0) and (BITestToolResults."NAV Sale Quantity" <> 0) then
                    BITestToolResults."NAV Sale Average Gross Price" := BITestToolResults."NAV Sale Gross Amount" / BITestToolResults."NAV Sale Quantity"
                else
                    BITestToolResults."NAV Sale Average Gross Price" := 0;

                //Discount
                DiscountAmount := 0;
                DiscountAmount := ValueEntrySales."BET FN Discount Amount Gs LCY" * -1;

                ///Goods receipt without rearrangement
                ValueEntryPurch.Reset();
                ValueEntryPurch.SetCurrentKey("Item No.", "Variant Code", "BET FN Colour", "BET FN Size Run", "BET FN Size", "Item Ledger Entry Type", "Location Code", "Entry Type", "BET FN Physical Inventory", "Drop Shipment", "BET FN Item Category Code", "Posting Date");
                ValueEntryPurch.SetRange("Item Ledger Entry Type", ValueEntryPurch."Item Ledger Entry Type"::Purchase);
                ValueEntryPurch.SetRange("Posting Date", BETFNBITestToolParameter."Start Date", BETFNBITestToolParameter."End Date");
                if BITestToolResults."Item No." <> '' then
                    ValueEntryPurch.SetRange("Item No.", BITestToolResults."Item No.");
                if BITestToolResults."Variant Code" <> '' then
                    ValueEntryPurch.SetRange("Variant Code", BITestToolResults."Variant Code");
                if BITestToolResults."Location Code" <> '' then
                    ValueEntryPurch.SetRange("Location Code", BITestToolResults."Location Code");
                ValueEntryPurch.CalcSums("Cost Amount (Actual)", "Cost Amount (Expected)", "BET FN Realized Gs Sales Amt", "Item Ledger Entry Quantity");

                BITestToolResults."NAV Purch Quantity Incl CrMemo" := ValueEntryPurch."Item Ledger Entry Quantity";
                BITestToolResults."NAV Purch Cost Amt Incl CrMemo" := ValueEntryPurch."Cost Amount (Actual)" + ValueEntryPurch."Cost Amount (Expected)";

                StockValueEntryPurch.Reset();
                StockValueEntryPurch.SetCurrentKey("Item No.", "Location Code", "Variant Code", "Sales Stock Value");
                StockValueEntryPurch.SetRange("Item Ledger Entry Type", StockValueEntryPurch."Item Ledger Entry Type"::Purchase);
                StockValueEntryPurch.SetRange("Posting Date", BETFNBITestToolParameter."Start Date", BETFNBITestToolParameter."End Date");
                if BITestToolResults."Item No." <> '' then
                    StockValueEntryPurch.SetRange("Item No.", BITestToolResults."Item No.");
                if BITestToolResults."Variant Code" <> '' then
                    StockValueEntryPurch.SetRange("Variant Code", BITestToolResults."Variant Code");
                if BITestToolResults."Location Code" <> '' then
                    StockValueEntryPurch.SetRange("Location Code", BITestToolResults."Location Code");
                StockValueEntryPurch.CalcSums("Sales Stock Value");

                BITestToolResults."NAV Purch Gross Value Incl CrM" := StockValueEntryPurch."Sales Stock Value";

                if BITestToolResults."NAV Purch Cost Amt Incl CrMemo" <> 0 then
                    BITestToolResults."NAV Purch Margin Sale Incl CrM" := ((BITestToolResults."NAV Purch Gross Value Incl CrM" - BITestToolResults."NAV Purch Cost Amt Incl CrMemo") /
                                                                               BITestToolResults."NAV Purch Cost Amt Incl CrMemo") * 100
                else
                    BITestToolResults."NAV Purch Margin Sale Incl CrM" := 0;

                //Goods receipt with rearrangement
                ValueEntryPurch.SetFilter("Item Ledger Entry Type", '%1|%2', ValueEntryPurch."Item Ledger Entry Type"::Purchase, ValueEntryPurch."Item Ledger Entry Type"::Transfer);
                ValueEntryPurch.CalcSums("Cost Amount (Actual)", "Cost Amount (Expected)", "BET FN Realized Gs Sales Amt", "Item Ledger Entry Quantity");

                BITestToolResults."NAV Purch Quantity Incl Trans" := ValueEntryPurch."Item Ledger Entry Quantity";
                BITestToolResults."NAV Purch Cost Amt Incl Trans" := ValueEntryPurch."Cost Amount (Actual)" + ValueEntryPurch."Cost Amount (Expected)";

                StockValueEntryPurch.SetFilter("Item Ledger Entry Type", '%1|%2', StockValueEntryPurch."Item Ledger Entry Type"::Purchase, StockValueEntryPurch."Item Ledger Entry Type"::Transfer);
                StockValueEntryPurch.CalcSums("Sales Stock Value");

                BITestToolResults."NAV Purch Gross Value Incl Tra" := StockValueEntryPurch."Sales Stock Value";

                if BITestToolResults."NAV Purch Cost Amt Incl Trans" <> 0 then
                    BITestToolResults."NAV Purch Margin Sale Incl Tra" := ((BITestToolResults."NAV Purch Gross Value Incl Tra" - BITestToolResults."NAV Purch Cost Amt Incl Trans") /
                                                                               BITestToolResults."NAV Purch Cost Amt Incl Trans") * 100
                else
                    BITestToolResults."NAV Purch Margin Sale Incl Tra" := 0;

                //Initial inventory
                ValueEntryInvt.Reset();
                ValueEntryInvt.SetCurrentKey("Item No.", "Variant Code", "BET FN Colour", "BET FN Size Run", "BET FN Size", "Item Ledger Entry Type", "Location Code", "Entry Type", "BET FN Physical Inventory", "Drop Shipment", "BET FN Item Category Code", "Posting Date");
                ValueEntryInvt.SetRange("Posting Date", 0D, BETFNBITestToolParameter."Start Date");
                if BITestToolResults."Item No." <> '' then
                    ValueEntryInvt.SetRange("Item No.", BITestToolResults."Item No.");
                if BITestToolResults."Variant Code" <> '' then
                    ValueEntryInvt.SetRange("Variant Code", BITestToolResults."Variant Code");
                if BITestToolResults."Location Code" <> '' then
                    ValueEntryInvt.SetRange("Location Code", BITestToolResults."Location Code");
                ValueEntryInvt.CalcSums("Item Ledger Entry Quantity");

                InitialInventory := 0;
                InitialInventory := ValueEntryInvt."Item Ledger Entry Quantity";

                //Closing inventory
                ValueEntryInvt.SetRange("Posting Date", 0D, BETFNBITestToolParameter."End Date");
                ValueEntryInvt.CalcSums("Cost Amount (Actual)", "Cost Amount (Expected)", "BET FN Realized Gs Sales Amt", "Item Ledger Entry Quantity");

                FinalInventory := 0;
                FinalInventory := ValueEntryInvt."Item Ledger Entry Quantity";

                //Average inventory
                AverageInventory := 0;

                if (InitialInventory <> 0) or (FinalInventory <> 0) then
                    AverageInventory := (InitialInventory + FinalInventory) / 2
                else
                    AverageInventory := 0;

                BITestToolResults."NAV Inventory Quantity" := ValueEntryInvt."Item Ledger Entry Quantity";
                BITestToolResults."NAV Inventory Cost Amount" := ValueEntryInvt."Cost Amount (Actual)" + ValueEntryInvt."Cost Amount (Expected)";

                //VK-inventory value + copies
                SalesStockValueInvt := 0;
                ExpectedReduction := 0;

                StockValueEntryInvt.Reset();
                StockValueEntryInvt.SetCurrentKey("Item No.", "Location Code", "Variant Code", "Sales Stock Value");
                StockValueEntryInvt.SetRange("Posting Date", 0D, BETFNBITestToolParameter."End Date");
                if BITestToolResults."Item No." <> '' then
                    StockValueEntryInvt.SetRange("Item No.", BITestToolResults."Item No.");
                if BITestToolResults."Variant Code" <> '' then
                    StockValueEntryInvt.SetRange("Variant Code", BITestToolResults."Variant Code");
                if BITestToolResults."Location Code" <> '' then
                    StockValueEntryInvt.SetRange("Location Code", BITestToolResults."Location Code");
                StockValueEntryInvt.CalcSums("Sales Stock Value", "Reduction (Expected)");

                SalesStockValueInvt := StockValueEntryInvt."Sales Stock Value";
                ExpectedReduction := StockValueEntryInvt."Reduction (Expected)";

                BITestToolResults."NAV Inventory Gross Amount" := SalesStockValueInvt;

                if BITestToolResults."NAV Inventory Cost Amount" <> 0 then
                    BITestToolResults."NAV Inventory Margin Sale" := ((BITestToolResults."NAV Inventory Gross Amount" - BITestToolResults."NAV Inventory Cost Amount") /
                                                                          BITestToolResults."NAV Inventory Cost Amount") * 100
                else
                    BITestToolResults."NAV Inventory Margin Sale" := 0;


                BITestToolResults."NAV Disc Amt Gross Incl Deduce" := DiscountAmount + ExpectedReduction;

                if (ExpectedReduction <> 0) and (BITestToolResults."NAV Sale Gross Amount" <> 0) then
                    BITestToolResults."NAV Deducer Amt Expected Rate" := ExpectedReduction / (BITestToolResults."NAV Sale Gross Amount" + DiscountAmount + ExpectedReduction)
                else
                    BITestToolResults."NAV Deducer Amt Expected Rate" := 0;

                if (BITestToolResults."NAV Sale Disc Amount Gross" <> 0) and (BITestToolResults."NAV Sale Gross Amount" <> 0) then
                    BITestToolResults."NAV Disc Amt Gross Rate" := BITestToolResults."NAV Sale Disc Amount Gross" / (BITestToolResults."NAV Sale Gross Amount" + DiscountAmount + ExpectedReduction)
                else
                    BITestToolResults."NAV Disc Amt Gross Rate" := 0;

                //Outflows
                ValueEntryInvt.SetFilter("Item Ledger Entry Type", '%1|%2', ValueEntryInvt."Item Ledger Entry Type"::Sale, ValueEntryInvt."Item Ledger Entry Type"::"Negative Adjmt.");
                ValueEntryInvt.CalcSums("Item Ledger Entry Quantity");

                OutStockMovement := 0;
                OutStockMovement := ValueEntryInvt."Item Ledger Entry Quantity" * -1;

                //LUG
                if (OutStockMovement <> 0) and (AverageInventory <> 0) then
                    BITestToolResults."NAV LUG" := OutStockMovement / AverageInventory
                else
                    BITestToolResults."NAV LUG" := 0;

                //Orders
                PurchaseLine.Reset();
                PurchaseLine.SetCurrentKey("No.", "Variant Code", "Location Code", "Expected Receipt Date", "Document Type", Type, "BET FN Colour", "BET FN Size", "BET FN Size Run");
                PurchaseLine.SetRange("Expected Receipt Date", 0D, BETFNBITestToolParameter."End Date");
                PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
                PurchaseLine.SetRange("BET FN Status", PurchaseLine."BET FN Status"::Released);

                if BITestToolResults."Item No." <> '' then
                    PurchaseLine.SetRange("No.", BITestToolResults."Item No.");
                if BITestToolResults."Variant Code" <> '' then
                    PurchaseLine.SetRange("Variant Code", BITestToolResults."Variant Code");
                if BITestToolResults."Location Code" <> '' then
                    PurchaseLine.SetRange("Location Code", BITestToolResults."Location Code");
                PurchaseLine.CalcSums("Outstanding Qty. (Base)", "BET FN Net Outstanding Amt LCY", "BET FN Outstd Gs Sales Amt LCY");

                BITestToolResults."NAV Order Quantity" := PurchaseLine."Outstanding Qty. (Base)";
                BITestToolResults."NAV Order Cost Amount" := Round(PurchaseLine."BET FN Net Outstanding Amt LCY");
                BITestToolResults."NAV Order Gross Amount" := Round(PurchaseLine."BET FN Outstd Gs Sales Amt LCY");

                if BITestToolResults."NAV Order Cost Amount" <> 0 then
                    BITestToolResults."NAV Order Margin Sale" := ((BITestToolResults."NAV Order Gross Amount" - BITestToolResults."NAV Order Cost Amount") /
                                                                      BITestToolResults."NAV Order Cost Amount") * 100
                else
                    BITestToolResults."NAV Order Margin Sale" := 0;

                //Gross profit
                BITestToolResults."NAV Sale Gross Profit" := BITestToolResults."NAV Sale Gross Amount" - BITestToolResults."NAV Sale Cost Amount";

                //AVQ
                if (BITestToolResults."NAV Sale Quantity" <> 0) and (BITestToolResults."NAV Purch Quantity Incl CrMemo" <> 0) then
                    BITestToolResults."NAV Sale Rate Cost Amount" := BITestToolResults."NAV Sale Cost Amount" / (BITestToolResults."NAV Sale Cost Amount" + BITestToolResults."NAV Inventory Cost Amount")
                else
                    BITestToolResults."NAV Sale Rate Cost Amount" := 0;

                BITestToolResults.Modify();
                CheckFields(BITestToolResults);
                DialogMgt.UpdateDialog(0);
            until BITestToolResults.Next() = 0;
            DialogMgt.CloseDialog();
        end;
    end;

    local procedure CreateRecord(BITestToolParameter: Record "BET FN BI Test Tool Parameter"; var BETFNBITestToolResults: Record "BET FN BI Test Tool Results")
    var
        BITestToolResults: Record "BET FN BI Test Tool Results";
        BITestToolResultsNew: Record "BET FN BI Test Tool Results";
        StockValueEntry: Record "BET FN Stock Value Entry";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        SalesLine: Record "Sales Line";
        ValueEntry: Record "Value Entry";
        NewRecID: Integer;
        CreateNAVDataTxt: Label 'Create NAV data';
    begin
        NewRecID := 0;

        BITestToolResultsNew.Reset();
        if BITestToolResultsNew.FindLast() then
            NewRecID := BITestToolResultsNew."Rec ID";

        Item.Reset();
        Item.SetCurrentKey("No.");

        if BITestToolParameter."Item Filter" <> '' then
            Item.SetFilter("No.", BITestToolParameter."Item Filter");

        if BITestToolParameter."Brand Filter" <> '' then
            Item.SetFilter("BET FN Brand", BITestToolParameter."Brand Filter");

        if BITestToolParameter."Season Filter" <> '' then
            Item.SetFilter("BET FN Season Filter", BITestToolParameter."Season Filter");

        if BITestToolParameter."Item Category Filter" <> '' then
            Item.SetFilter("Item Category Code", BITestToolParameter."Item Category Filter");

        if BITestToolParameter."Main Waregroup Filter" <> '' then
            Item.SetFilter("BET FN Main Waregroup", BITestToolParameter."Main Waregroup Filter");

        if BITestToolParameter."Division Filter" <> '' then
            Item.SetFilter("BET FN Division", BITestToolParameter."Division Filter");

        if Item.FindSet() then begin
            //Opening dialogue
            Clear(DialogMgt);
            DialogMgt.OpenDialog(Item.Count(), CreateNAVDataTxt);
            repeat
                ItemVariant.Reset();
                ItemVariant.SetCurrentKey("Item No.", Code);
                ItemVariant.SetRange("Item No.", Item."No.");
                if ItemVariant.FindSet() then
                    repeat
                        Location.Reset();

                        if BITestToolParameter."Location Filter" <> '' then
                            Location.SetFilter(Code, BITestToolParameter."Location Filter");

                        if Location.FindSet() then
                            repeat

                                //Value entries
                                ValueEntry.Reset();
                                ValueEntry.SetCurrentKey("Item No.", "Variant Code", "BET FN Colour", "BET FN Size Run", "BET FN Size", "Item Ledger Entry Type", "Location Code", "Entry Type", "BET FN Physical Inventory", "Drop Shipment", "BET FN Item Category Code", "Posting Date");
                                ValueEntry.SetRange("Item No.", ItemVariant."Item No.");
                                ValueEntry.SetRange("Variant Code", ItemVariant.Code);
                                ValueEntry.SetRange("Posting Date", BITestToolParameter."Start Date", BITestToolParameter."End Date");
                                if not ValueEntry.IsEmpty() then begin
                                    BITestToolResults.Reset();
                                    BITestToolResults.SetRange("Request ID", BITestToolParameter."Request ID");
                                    BITestToolResults.SetRange("Item No.", ItemVariant."Item No.");
                                    BITestToolResults.SetRange("Variant Code", ItemVariant.Code);
                                    BITestToolResults.SetRange("Location Code", Location.Code);
                                    if not BITestToolResults.Find('-') then begin
                                        NewRecID := NewRecID + 1;
                                        BETFNBITestToolResults.Init();
                                        BETFNBITestToolResults."Rec ID" := NewRecID;
                                        BETFNBITestToolResults."Request ID" := BITestToolParameter."Request ID";
                                        BETFNBITestToolResults."Start Date" := BITestToolParameter."Start Date";
                                        BETFNBITestToolResults."End Date" := BITestToolParameter."End Date";
                                        BETFNBITestToolResults."Item No." := ItemVariant."Item No.";
                                        BETFNBITestToolResults."Variant Code" := ItemVariant.Code;
                                        BETFNBITestToolResults."Location Code" := Location.Code;
                                        BETFNBITestToolResults.Insert();
                                    end;
                                end;

                                //Purchase rows
                                PurchaseLine.Reset();
                                PurchaseLine.SetCurrentKey("No.", "Variant Code", "Document Type", Type, "Location Code", "Expected Receipt Date");
                                PurchaseLine.SetRange("No.", ItemVariant."Item No.");
                                PurchaseLine.SetRange("Variant Code", ItemVariant.Code);
                                PurchaseLine.SetRange("Location Code", Location.Code);
                                PurchaseLine.SetRange("Expected Receipt Date", BITestToolParameter."Start Date", BITestToolParameter."End Date");
                                PurchaseLine.SetRange("BET FN Status", PurchaseLine."BET FN Status"::Released);
                                if not PurchaseLine.IsEmpty() then begin
                                    BITestToolResults.Reset();
                                    BITestToolResults.SetRange("Request ID", BITestToolParameter."Request ID");
                                    BITestToolResults.SetRange("Item No.", ItemVariant."Item No.");
                                    BITestToolResults.SetRange("Variant Code", ItemVariant.Code);
                                    BITestToolResults.SetRange("Location Code", Location.Code);
                                    if not BITestToolResults.Find('-') then begin
                                        NewRecID := NewRecID + 1;
                                        BETFNBITestToolResults.Init();
                                        BETFNBITestToolResults."Rec ID" := NewRecID;
                                        BETFNBITestToolResults."Request ID" := BITestToolParameter."Request ID";
                                        BETFNBITestToolResults."Start Date" := BITestToolParameter."Start Date";
                                        BETFNBITestToolResults."End Date" := BITestToolParameter."End Date";
                                        BETFNBITestToolResults."Item No." := ItemVariant."Item No.";
                                        BETFNBITestToolResults."Variant Code" := ItemVariant.Code;
                                        BETFNBITestToolResults."Location Code" := Location.Code;
                                        BETFNBITestToolResults.Insert();
                                    end;
                                end;

                                //Selling rows
                                SalesLine.Reset();
                                SalesLine.SetCurrentKey("No.", "Variant Code", "Location Code", "Shipment Date", Type, "BET FN Latest Shipment Date");
                                SalesLine.SetRange("No.", ItemVariant."Item No.");
                                SalesLine.SetRange("Variant Code", ItemVariant.Code);
                                SalesLine.SetRange("Location Code", Location.Code);
                                SalesLine.SetRange("Posting Date", BITestToolParameter."Start Date", BITestToolParameter."End Date");
                                SalesLine.SetRange("BET FN Status", SalesLine."BET FN Status"::Released);
                                if not SalesLine.IsEmpty() then begin
                                    BITestToolResults.Reset();
                                    BITestToolResults.SetRange("Request ID", BITestToolParameter."Request ID");
                                    BITestToolResults.SetRange("Item No.", ItemVariant."Item No.");
                                    BITestToolResults.SetRange("Variant Code", ItemVariant.Code);
                                    BITestToolResults.SetRange("Location Code", Location.Code);
                                    if not BITestToolResults.Find('-') then begin
                                        NewRecID := NewRecID + 1;
                                        BETFNBITestToolResults.Init();
                                        BETFNBITestToolResults."Rec ID" := NewRecID;
                                        BETFNBITestToolResults."Request ID" := BITestToolParameter."Request ID";
                                        BETFNBITestToolResults."Start Date" := BITestToolParameter."Start Date";
                                        BETFNBITestToolResults."End Date" := BITestToolParameter."End Date";
                                        BETFNBITestToolResults."Item No." := ItemVariant."Item No.";
                                        BETFNBITestToolResults."Variant Code" := ItemVariant.Code;
                                        BETFNBITestToolResults."Location Code" := Location.Code;
                                        BETFNBITestToolResults.Insert();
                                    end;
                                end;

                                //Lagerwertposten
                                StockValueEntry.Reset();
                                StockValueEntry.SetCurrentKey("Item No.", "Location Code", "Variant Code", "Sales Stock Value");
                                StockValueEntry.SetRange("Item No.", ItemVariant."Item No.");
                                StockValueEntry.SetRange("Variant Code", ItemVariant.Code);
                                StockValueEntry.SetRange("Location Code", Location.Code);
                                StockValueEntry.SetRange("Posting Date", BITestToolParameter."Start Date", BITestToolParameter."End Date");
                                if not StockValueEntry.IsEmpty() then begin
                                    BITestToolResults.Reset();
                                    BITestToolResults.SetRange("Request ID", BITestToolParameter."Request ID");
                                    BITestToolResults.SetRange("Item No.", ItemVariant."Item No.");
                                    BITestToolResults.SetRange("Variant Code", ItemVariant.Code);
                                    BITestToolResults.SetRange("Location Code", Location.Code);
                                    if BITestToolResults.IsEmpty() then begin
                                        NewRecID := NewRecID + 1;
                                        BETFNBITestToolResults.Init();
                                        BETFNBITestToolResults."Rec ID" := NewRecID;
                                        BETFNBITestToolResults."Request ID" := BITestToolParameter."Request ID";
                                        BETFNBITestToolResults."Start Date" := BITestToolParameter."Start Date";
                                        BETFNBITestToolResults."End Date" := BITestToolParameter."End Date";
                                        BETFNBITestToolResults."Item No." := ItemVariant."Item No.";
                                        BETFNBITestToolResults."Variant Code" := ItemVariant.Code;
                                        BETFNBITestToolResults."Location Code" := Location.Code;
                                        BETFNBITestToolResults.Insert();
                                    end;
                                end;

                            until Location.Next() = 0;
                    until ItemVariant.Next() = 0;
                DialogMgt.UpdateDialog(0);
            until Item.Next() = 0;
            DialogMgt.CloseDialog();
        end;
    end;

    local procedure CheckFields(var BETFNBITestToolResults: Record "BET FN BI Test Tool Results")
    var
        RecRef: RecordRef;
        FieldRefBI: FieldRef;
        FieldRefNAV: FieldRef;
        ValueBI: Decimal;
        ValueNAV: Decimal;
        i: Integer;
    begin
        Clear(FieldRefNAV);
        Clear(FieldRefBI);
        Clear(RecRef);
        ValueBI := 0;
        ValueNAV := 0;
        RecRef.GetTable(BETFNBITestToolResults);
        for i := 100 to 119 do begin
            FieldRefNAV := RecRef.Field(i);
            FieldRefBI := RecRef.Field(i + 100);
            ValueNAV := FieldRefNAV.Value();
            ValueBI := FieldRefBI.Value();
            if Round(ValueNAV) <> Round(ValueBI) then begin
                BETFNBITestToolResults."Error Exists" := true;
                BETFNBITestToolResults.Modify();
            end;
        end;

        Clear(FieldRefNAV);
        Clear(FieldRefBI);
        Clear(RecRef);
        ValueBI := 0;
        ValueNAV := 0;
        RecRef.GetTable(BETFNBITestToolResults);
        for i := 121 to 128 do
            if (i <> 124) and (i <> 125) then begin
                FieldRefNAV := RecRef.Field(i);
                FieldRefBI := RecRef.Field(i + 100);
                ValueNAV := FieldRefNAV.Value();
                ValueBI := FieldRefBI.Value();
                if Round(ValueNAV) <> Round(ValueBI) then begin
                    BETFNBITestToolResults."Error Exists" := true;
                    BETFNBITestToolResults.Modify();
                end;
            end;
    end;

    /// <summary>
    /// FillTable5407646WithRandomValues.
    /// </summary>
    /// <param name="RequestId">Integer.</param>
    procedure FillTable5407646WithRandomValues(RequestId: Integer)
    var

#pragma warning disable AL0432 // Agent will be moved to Commission module in future. Object in X_TOCHECK. No migration of this function yet.
        BETFNAgent: Record "BET FN Agent";
#pragma warning restore AL0432 // Agent will be moved to Commission module in future. Object in X_TOCHECK. No migration of this function yet.
        BETFNRsltsSalesOrdAnaly: Record "BET FN Rslts Sales Ord Analy";
        Customer: Record Customer;
        Item: Record Item;
        Date: Date;
        I: Integer;
        J: Integer;
        LastRecId: Integer;
        NoOfAgents: Integer;
        NoOfItems: Integer;
    begin
        BETFNRsltsSalesOrdAnaly.Reset();
        if BETFNRsltsSalesOrdAnaly.FindLast() then
            LastRecId := BETFNRsltsSalesOrdAnaly."Rec ID"
        else
            LastRecId := 0;

        BETFNRsltsSalesOrdAnaly.Reset();
        BETFNRsltsSalesOrdAnaly.SetRange("Request ID", RequestId);
        if not BETFNRsltsSalesOrdAnaly.IsEmpty() then
            BETFNRsltsSalesOrdAnaly.DeleteAll();

        Date := 20160131D;
        J := 0;

        Item.Reset();
        NoOfItems := Item.Count();

        BETFNAgent.Reset();
        NoOfAgents := BETFNAgent.Count();

        Customer.Reset();
        Customer.SetFilter("No.", '10000..11500');
        Customer.Find('-');
        repeat
            Item.Reset();
            Item.FindSet();
            Item.Next(Random(NoOfItems));
            repeat
                for I := 1 to Random(4) do begin
                    J := J + 1;
                    BETFNRsltsSalesOrdAnaly.Init();
                    BETFNRsltsSalesOrdAnaly."Rec ID" := LastRecId + J;
                    BETFNRsltsSalesOrdAnaly."Request ID" := RequestId;
                    BETFNRsltsSalesOrdAnaly."Order Type" := 'TEST';
                    BETFNRsltsSalesOrdAnaly."Document No." := 'DOC' + Format(J);
                    BETFNRsltsSalesOrdAnaly."Customer No." := Customer."No.";

                    BETFNAgent.Reset();
                    BETFNAgent.FindSet();
                    BETFNAgent.Next(Random(NoOfAgents));
                    BETFNRsltsSalesOrdAnaly.Agent := BETFNAgent.Code;

                    BETFNRsltsSalesOrdAnaly.Season := Item."BET FN Season";
                    BETFNRsltsSalesOrdAnaly."Shipment Date" := Date + Random(29);
                    BETFNRsltsSalesOrdAnaly."Item No." := Item."No.";
                    BETFNRsltsSalesOrdAnaly."Item Category" := Item."Item Category Code";
                    BETFNRsltsSalesOrdAnaly."Quantity Outst. Order" := Random(100);
                    BETFNRsltsSalesOrdAnaly."Quantity Shipped" := Random(100);
                    BETFNRsltsSalesOrdAnaly."Quantity Invoiced" := Random(100);
                    BETFNRsltsSalesOrdAnaly."Quantity Canceled" := Random(100);
                    BETFNRsltsSalesOrdAnaly."Quantity Supplied" := Random(100);
                    BETFNRsltsSalesOrdAnaly."Quantity Packed" := Random(100);
                    BETFNRsltsSalesOrdAnaly."Quantity To Pack" := Random(100);
                    BETFNRsltsSalesOrdAnaly."Quantity Overall" := BETFNRsltsSalesOrdAnaly."Quantity Outst. Order" +
                                                                       BETFNRsltsSalesOrdAnaly."Quantity Shipped" +
                                                                       BETFNRsltsSalesOrdAnaly."Quantity Invoiced" +
                                                                       BETFNRsltsSalesOrdAnaly."Quantity Canceled" +
                                                                       BETFNRsltsSalesOrdAnaly."Quantity Supplied" +
                                                                       BETFNRsltsSalesOrdAnaly."Quantity Packed" +
                                                                       BETFNRsltsSalesOrdAnaly."Quantity To Pack";
                    BETFNRsltsSalesOrdAnaly.Insert();
                end;
            until Item.Next() = 0;
        until Customer.Next() = 0;
    end;

    /// <summary>
    /// FillTable5407648WithRandomValues.
    /// </summary>
    /// <param name="RequestId">Integer.</param>
    procedure FillTable5407648WithRandomValues(RequestId: Integer)
    var
        BETFNItemCategorySizeRun: Record "BET FN Item Category Size Run";
        BETFNRsltsChiefExectvInfo: Record "BET FN Rslts Chief Exectv Info";
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        Item: Record Item;
        ItemCategory: Record "Item Category";
        Vendor: Record Vendor;
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        Date: Date;
        Quantity: Decimal;
        RandomPurchPrice: Decimal;
        RandomSalesPrice: Decimal;
        TotalQuantity: Decimal;
        I: Integer;
        ItemCounter: Integer;
        J: Integer;
        LastRecId: Integer;
        NoOfFields: Integer;
        NoOfSizes: Integer;
        NoOfVendors: Integer;
    begin
        BETFNRsltsChiefExectvInfo.Reset();
        if BETFNRsltsChiefExectvInfo.FindLast() then
            LastRecId := BETFNRsltsChiefExectvInfo."Rec ID"
        else
            LastRecId := 0;

        BETFNRsltsChiefExectvInfo.Reset();
        BETFNRsltsChiefExectvInfo.SetRange("Request ID", RequestId);
        if not BETFNRsltsChiefExectvInfo.IsEmpty() then
            BETFNRsltsChiefExectvInfo.DeleteAll();

        Date := 20160131D;
        J := 0;

        Vendor.Reset();
        NoOfVendors := Vendor.Count();

        ItemCategory.Reset();
        ItemCategory.Find('-');
        repeat
            Item.Reset();
            Item.SetRange("Item Category Code", ItemCategory.Code);
            if Item.FindFirst() then
                for ItemCounter := 1 to 4 do begin
                    //Kreditoren
                    Vendor.Reset();
                    Vendor.FindSet();
                    Vendor.Next(Random(NoOfVendors));

                    //Verkauf
                    J := J + 1;
                    BETFNRsltsChiefExectvInfo.Init();
                    BETFNRsltsChiefExectvInfo."Rec ID" := LastRecId + J;
                    BETFNRsltsChiefExectvInfo."Request ID" := RequestId;
                    BETFNRsltsChiefExectvInfo."Item Category" := ItemCategory.Code;
                    BETFNRsltsChiefExectvInfo."Vendor No." := Vendor."No.";
                    BETFNRsltsChiefExectvInfo."Line Type" := BETFNRsltsChiefExectvInfo."Line Type"::Sales;
                    BETFNRsltsChiefExectvInfo."Item No." := Item."No.";
                    BETFNRsltsChiefExectvInfo."Start Date" := Date;
                    BETFNRsltsChiefExectvInfo."End Date" := Date;

                    //Verkauf Größen
                    BETFNItemCategorySizeRun.Reset();
                    BETFNItemCategorySizeRun.SetRange("Item Category Code", ItemCategory.Code);
                    if BETFNItemCategorySizeRun.FindFirst() then begin
                        BETFNSizesAssigned.Reset();
                        BETFNSizesAssigned.SetRange("Size Run", BETFNItemCategorySizeRun."Size Run");
                        NoOfSizes := BETFNSizesAssigned.Count();
                        if BETFNSizesAssigned.Find('-') then begin

                            Clear(RecordRef);
                            Clear(FieldRef);
                            RecordRef.GetTable(BETFNRsltsChiefExectvInfo);
                            I := 200;
                            repeat
                                I := I + 1;
                                FieldRef := RecordRef.Field(I);
                                FieldRef.Value(BETFNSizesAssigned.Size);
                            //RecRef.SetTable(ResultsChiefExecutiveInfo);
                            until BETFNSizesAssigned.Next() = 0;
                            RecordRef.SetTable(BETFNRsltsChiefExectvInfo);

                            //Verkauf Mengen
                            Clear(RecordRef);
                            Clear(FieldRef);
                            RecordRef.GetTable(BETFNRsltsChiefExectvInfo);
                            Quantity := 0;
                            TotalQuantity := 0;
                            NoOfFields := 301 + NoOfSizes - 1;
                            for I := 301 to NoOfFields do begin
                                FieldRef := RecordRef.Field(I);
                                Quantity := Random(30);
                                FieldRef.Value(Quantity);
                                TotalQuantity := TotalQuantity + Quantity;
                                //RecRef.SetTable(ResultsChiefExecutiveInfo);
                            end;
                            RecordRef.SetTable(BETFNRsltsChiefExectvInfo);
                            BETFNRsltsChiefExectvInfo."Quantity Total" := TotalQuantity;

                            //Verkauf Werte
                            BETFNRsltsChiefExectvInfo.Quantity := TotalQuantity;
                            BETFNRsltsChiefExectvInfo."Quantity Old" := Random(TotalQuantity);
                            BETFNRsltsChiefExectvInfo."Quantity New" := BETFNRsltsChiefExectvInfo.Quantity - BETFNRsltsChiefExectvInfo."Quantity Old";
                            RandomPurchPrice := Random(50) + Round(Random(100) / 100);
                            RandomSalesPrice := RandomPurchPrice + 20 + Random(50) + Round(Random(100) / 100);
                            BETFNRsltsChiefExectvInfo."Cost Amount Old" := Round((BETFNRsltsChiefExectvInfo.Quantity * RandomPurchPrice) * (Random(50) / 100));
                            BETFNRsltsChiefExectvInfo."Cost Amount New" := Round((BETFNRsltsChiefExectvInfo.Quantity * RandomPurchPrice) - BETFNRsltsChiefExectvInfo."Cost Amount Old");
                            BETFNRsltsChiefExectvInfo."Gross Sales Amount Old" := Round((BETFNRsltsChiefExectvInfo.Quantity * RandomSalesPrice) * (Random(50) / 100));
                            BETFNRsltsChiefExectvInfo."Gross Sales Amount New" := Round((BETFNRsltsChiefExectvInfo.Quantity * RandomSalesPrice) - BETFNRsltsChiefExectvInfo."Gross Sales Amount Old");
                            BETFNRsltsChiefExectvInfo.Insert();
                        end;
                    end;

                    //Einkauf
                    J := J + 1;
                    BETFNRsltsChiefExectvInfo.Init();
                    BETFNRsltsChiefExectvInfo."Rec ID" := LastRecId + J;
                    BETFNRsltsChiefExectvInfo."Request ID" := RequestId;
                    BETFNRsltsChiefExectvInfo."Item Category" := ItemCategory.Code;
                    BETFNRsltsChiefExectvInfo."Vendor No." := Vendor."No.";
                    BETFNRsltsChiefExectvInfo."Line Type" := BETFNRsltsChiefExectvInfo."Line Type"::Purchase;
                    BETFNRsltsChiefExectvInfo."Item No." := Item."No.";
                    BETFNRsltsChiefExectvInfo."Start Date" := Date;
                    BETFNRsltsChiefExectvInfo."End Date" := Date;

                    //Einkauf Größen
                    BETFNItemCategorySizeRun.Reset();
                    BETFNItemCategorySizeRun.SetRange("Item Category Code", ItemCategory.Code);
                    if BETFNItemCategorySizeRun.FindFirst() then begin
                        BETFNSizesAssigned.Reset();
                        BETFNSizesAssigned.SetRange("Size Run", BETFNItemCategorySizeRun."Size Run");
                        NoOfSizes := BETFNSizesAssigned.Count();
                        if BETFNSizesAssigned.Find('-') then begin

                            Clear(RecordRef);
                            Clear(FieldRef);
                            RecordRef.GetTable(BETFNRsltsChiefExectvInfo);
                            I := 200;
                            repeat
                                I := I + 1;
                                FieldRef := RecordRef.Field(I);
                                FieldRef.Value(BETFNSizesAssigned.Size);
                            //RecRef.SetTable(ResultsChiefExecutiveInfo);
                            until BETFNSizesAssigned.Next() = 0;
                            RecordRef.SetTable(BETFNRsltsChiefExectvInfo);

                            //Einkauf Mengen
                            Clear(RecordRef);
                            Clear(FieldRef);
                            RecordRef.GetTable(BETFNRsltsChiefExectvInfo);
                            Quantity := 0;
                            TotalQuantity := 0;
                            NoOfFields := 301 + NoOfSizes - 1;
                            for I := 301 to NoOfFields do begin
                                FieldRef := RecordRef.Field(I);
                                Quantity := Random(60);
                                FieldRef.Value(Quantity);
                                TotalQuantity := TotalQuantity + Quantity;
                                //RecRef.SetTable(ResultsChiefExecutiveInfo);
                            end;
                            RecordRef.SetTable(BETFNRsltsChiefExectvInfo);
                            BETFNRsltsChiefExectvInfo."Quantity Total" := TotalQuantity;

                            //Einkauf Werte
                            BETFNRsltsChiefExectvInfo.Quantity := TotalQuantity;
                            BETFNRsltsChiefExectvInfo."Quantity Old" := Random(TotalQuantity);
                            BETFNRsltsChiefExectvInfo."Quantity New" := BETFNRsltsChiefExectvInfo.Quantity - BETFNRsltsChiefExectvInfo."Quantity Old";
                            RandomPurchPrice := Random(25) + Round(Random(100) / 100);
                            RandomSalesPrice := RandomPurchPrice + 20 + Random(50) + Round(Random(100) / 100);
                            BETFNRsltsChiefExectvInfo."Cost Amount Old" := Round((BETFNRsltsChiefExectvInfo.Quantity * RandomPurchPrice) * (Random(50) / 100));
                            BETFNRsltsChiefExectvInfo."Cost Amount New" := Round((BETFNRsltsChiefExectvInfo.Quantity * RandomPurchPrice) - BETFNRsltsChiefExectvInfo."Cost Amount Old");
                            BETFNRsltsChiefExectvInfo."Gross Sales Amount Old" := Round((BETFNRsltsChiefExectvInfo.Quantity * RandomSalesPrice) * (Random(50) / 100));
                            BETFNRsltsChiefExectvInfo."Gross Sales Amount New" := Round((BETFNRsltsChiefExectvInfo.Quantity * RandomSalesPrice) - BETFNRsltsChiefExectvInfo."Gross Sales Amount Old");
                            BETFNRsltsChiefExectvInfo.Insert();
                        end;
                    end;

                    //Bestand
                    J := J + 1;
                    BETFNRsltsChiefExectvInfo.Init();
                    BETFNRsltsChiefExectvInfo."Rec ID" := LastRecId + J;
                    BETFNRsltsChiefExectvInfo."Request ID" := RequestId;
                    BETFNRsltsChiefExectvInfo."Item Category" := ItemCategory.Code;
                    BETFNRsltsChiefExectvInfo."Vendor No." := Vendor."No.";
                    BETFNRsltsChiefExectvInfo."Line Type" := BETFNRsltsChiefExectvInfo."Line Type"::Inventory;
                    BETFNRsltsChiefExectvInfo."Item No." := Item."No.";
                    BETFNRsltsChiefExectvInfo."Start Date" := Date;
                    BETFNRsltsChiefExectvInfo."End Date" := Date;

                    //Bestand Größen
                    BETFNItemCategorySizeRun.Reset();
                    BETFNItemCategorySizeRun.SetRange("Item Category Code", ItemCategory.Code);
                    if BETFNItemCategorySizeRun.FindFirst() then begin
                        BETFNSizesAssigned.Reset();
                        BETFNSizesAssigned.SetRange("Size Run", BETFNItemCategorySizeRun."Size Run");
                        NoOfSizes := BETFNSizesAssigned.Count();
                        if BETFNSizesAssigned.Find('-') then begin

                            Clear(RecordRef);
                            Clear(FieldRef);
                            RecordRef.GetTable(BETFNRsltsChiefExectvInfo);
                            I := 200;
                            repeat
                                I := I + 1;
                                FieldRef := RecordRef.Field(I);
                                FieldRef.Value(BETFNSizesAssigned.Size);
                            //RecRef.SetTable(ResultsChiefExecutiveInfo);
                            until BETFNSizesAssigned.Next() = 0;
                            RecordRef.SetTable(BETFNRsltsChiefExectvInfo);

                            //Bestand Mengen
                            Clear(RecordRef);
                            Clear(FieldRef);
                            RecordRef.GetTable(BETFNRsltsChiefExectvInfo);
                            Quantity := 0;
                            TotalQuantity := 0;
                            NoOfFields := 301 + NoOfSizes - 1;
                            for I := 301 to NoOfFields do begin
                                FieldRef := RecordRef.Field(I);
                                Quantity := Random(100);
                                FieldRef.Value(Quantity);
                                TotalQuantity := TotalQuantity + Quantity;
                                //RecRef.SetTable(ResultsChiefExecutiveInfo);
                            end;
                            RecordRef.SetTable(BETFNRsltsChiefExectvInfo);
                            BETFNRsltsChiefExectvInfo."Quantity Total" := TotalQuantity;

                            //Bestand Werte
                            BETFNRsltsChiefExectvInfo.Quantity := TotalQuantity;
                            BETFNRsltsChiefExectvInfo."Quantity Old" := Random(TotalQuantity);
                            BETFNRsltsChiefExectvInfo."Quantity New" := BETFNRsltsChiefExectvInfo.Quantity - BETFNRsltsChiefExectvInfo."Quantity Old";
                            RandomPurchPrice := Random(25) + Round(Random(100) / 100);
                            RandomSalesPrice := RandomPurchPrice + 20 + Random(50) + Round(Random(100) / 100);
                            BETFNRsltsChiefExectvInfo."Cost Amount Old" := Round((BETFNRsltsChiefExectvInfo.Quantity * RandomPurchPrice) * (Random(50) / 100));
                            BETFNRsltsChiefExectvInfo."Cost Amount New" := Round((BETFNRsltsChiefExectvInfo.Quantity * RandomPurchPrice) - BETFNRsltsChiefExectvInfo."Cost Amount Old");
                            BETFNRsltsChiefExectvInfo."Gross Sales Amount Old" := Round((BETFNRsltsChiefExectvInfo.Quantity * RandomSalesPrice) * (Random(50) / 100));
                            BETFNRsltsChiefExectvInfo."Gross Sales Amount New" := Round((BETFNRsltsChiefExectvInfo.Quantity * RandomSalesPrice) - BETFNRsltsChiefExectvInfo."Gross Sales Amount Old");
                            BETFNRsltsChiefExectvInfo.Insert();
                        end;
                    end;

                    //Order
                    J := J + 1;
                    BETFNRsltsChiefExectvInfo.Init();
                    BETFNRsltsChiefExectvInfo."Rec ID" := LastRecId + J;
                    BETFNRsltsChiefExectvInfo."Request ID" := RequestId;
                    BETFNRsltsChiefExectvInfo."Item Category" := ItemCategory.Code;
                    BETFNRsltsChiefExectvInfo."Vendor No." := Vendor."No.";
                    BETFNRsltsChiefExectvInfo."Line Type" := BETFNRsltsChiefExectvInfo."Line Type"::Order;
                    BETFNRsltsChiefExectvInfo."Item No." := Item."No.";
                    BETFNRsltsChiefExectvInfo."Start Date" := Date;
                    BETFNRsltsChiefExectvInfo."End Date" := Date;

                    //Order Größen
                    BETFNItemCategorySizeRun.Reset();
                    BETFNItemCategorySizeRun.SetRange("Item Category Code", ItemCategory.Code);
                    if BETFNItemCategorySizeRun.FindFirst() then begin
                        BETFNSizesAssigned.Reset();
                        BETFNSizesAssigned.SetRange("Size Run", BETFNItemCategorySizeRun."Size Run");
                        NoOfSizes := BETFNSizesAssigned.Count();
                        if BETFNSizesAssigned.Find('-') then begin

                            Clear(RecordRef);
                            Clear(FieldRef);
                            RecordRef.GetTable(BETFNRsltsChiefExectvInfo);
                            I := 200;
                            repeat
                                I := I + 1;
                                FieldRef := RecordRef.Field(I);
                                FieldRef.Value(BETFNSizesAssigned.Size);
                            //RecRef.SetTable(ResultsChiefExecutiveInfo);
                            until BETFNSizesAssigned.Next() = 0;
                            RecordRef.SetTable(BETFNRsltsChiefExectvInfo);

                            //Order Mengen
                            Clear(RecordRef);
                            Clear(FieldRef);
                            RecordRef.GetTable(BETFNRsltsChiefExectvInfo);
                            Quantity := 0;
                            TotalQuantity := 0;
                            NoOfFields := 301 + NoOfSizes - 1;
                            for I := 301 to NoOfFields do begin
                                FieldRef := RecordRef.Field(I);
                                Quantity := Random(50);
                                FieldRef.Value(Quantity);
                                TotalQuantity := TotalQuantity + Quantity;
                                //RecRef.SetTable(ResultsChiefExecutiveInfo);
                            end;
                            RecordRef.SetTable(BETFNRsltsChiefExectvInfo);
                            BETFNRsltsChiefExectvInfo."Quantity Total" := TotalQuantity;

                            //Order Werte
                            BETFNRsltsChiefExectvInfo.Quantity := TotalQuantity;
                            BETFNRsltsChiefExectvInfo."Quantity Old" := Random(TotalQuantity);
                            BETFNRsltsChiefExectvInfo."Quantity New" := BETFNRsltsChiefExectvInfo.Quantity - BETFNRsltsChiefExectvInfo."Quantity Old";
                            RandomPurchPrice := Random(25) + Round(Random(100) / 100);
                            RandomSalesPrice := RandomPurchPrice + 20 + Random(50) + Round(Random(100) / 100);
                            BETFNRsltsChiefExectvInfo."Cost Amount Old" := Round((BETFNRsltsChiefExectvInfo.Quantity * RandomPurchPrice) * (Random(50) / 100));
                            BETFNRsltsChiefExectvInfo."Cost Amount New" := Round((BETFNRsltsChiefExectvInfo.Quantity * RandomPurchPrice) - BETFNRsltsChiefExectvInfo."Cost Amount Old");
                            BETFNRsltsChiefExectvInfo."Gross Sales Amount Old" := Round((BETFNRsltsChiefExectvInfo.Quantity * RandomSalesPrice) * (Random(50) / 100));
                            BETFNRsltsChiefExectvInfo."Gross Sales Amount New" := Round((BETFNRsltsChiefExectvInfo.Quantity * RandomSalesPrice) - BETFNRsltsChiefExectvInfo."Gross Sales Amount Old");
                            BETFNRsltsChiefExectvInfo.Insert();
                        end;
                    end;


                    //Rentabilität
                    J := J + 1;
                    BETFNRsltsChiefExectvInfo.Init();
                    BETFNRsltsChiefExectvInfo."Rec ID" := LastRecId + J;
                    BETFNRsltsChiefExectvInfo."Request ID" := RequestId;
                    BETFNRsltsChiefExectvInfo."Item Category" := ItemCategory.Code;
                    BETFNRsltsChiefExectvInfo."Vendor No." := Vendor."No.";
                    BETFNRsltsChiefExectvInfo."Line Type" := BETFNRsltsChiefExectvInfo."Line Type"::Profitability;
                    BETFNRsltsChiefExectvInfo."Item No." := Item."No.";
                    BETFNRsltsChiefExectvInfo."Start Date" := Date;
                    BETFNRsltsChiefExectvInfo."End Date" := Date;
                    BETFNRsltsChiefExectvInfo.LUG := Round(Random(100) / 100);
                    BETFNRsltsChiefExectvInfo."Success Figure" := Random(100);
                    BETFNRsltsChiefExectvInfo.Insert();
                end;
        until ItemCategory.Next() = 0;
    end;

    /// <summary>
    /// FillTable5407657WithRandomValues.
    /// </summary>
    /// <param name="RequestId">Integer.</param>
    procedure FillTable5407657WithRandomValues(RequestId: Integer)
    var
        BETFNResultsOrderAnalysis: Record "BET FN Results Order Analysis";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Vendor: Record Vendor;
        DeliveryDate: Date;
        OrderDate: Date;
        RandomAmount: Decimal;
        RandomDec: Decimal;
        I: Integer;
        J: Integer;
        LastRecId: Integer;
        NoOfVariants: Integer;
        RandomInt: Integer;
    begin
        BETFNResultsOrderAnalysis.Reset();
        if BETFNResultsOrderAnalysis.FindLast() then
            LastRecId := BETFNResultsOrderAnalysis."Rec ID"
        else
            LastRecId := 0;

        BETFNResultsOrderAnalysis.Reset();
        BETFNResultsOrderAnalysis.SetRange("Request ID", RequestId);
        if not BETFNResultsOrderAnalysis.IsEmpty() then
            BETFNResultsOrderAnalysis.DeleteAll();

        OrderDate := 20151231D;
        DeliveryDate := 20160131D;
        J := 0;

        Vendor.Reset();
        Vendor.Find('-');
        repeat
            Item.Reset();
            Item.SetRange("Vendor No.", Vendor."No.");
            if Item.Find('-') then begin
                ItemVariant.Reset();
                ItemVariant.SetRange("Item No.", Item."No.");
                NoOfVariants := ItemVariant.Count();
                RandomInt := Random(100);
                RandomDec := Round(Random(99) / 100);
                RandomAmount := RandomInt + RandomDec;

                repeat
                    for I := 1 to Random(4) do begin
                        J := J + 1;
                        BETFNResultsOrderAnalysis.Init();
                        BETFNResultsOrderAnalysis."Rec ID" := LastRecId + J;
                        BETFNResultsOrderAnalysis."Request ID" := RequestId;
                        BETFNResultsOrderAnalysis."Item No." := Item."No.";

                        ItemVariant.Reset();
                        ItemVariant.FindSet();
                        ItemVariant.Next(Random(NoOfVariants));
                        BETFNResultsOrderAnalysis."Colour Code" := ItemVariant."BET FN Colour";
                        BETFNResultsOrderAnalysis.Size := ItemVariant."BET FN Size";

                        BETFNResultsOrderAnalysis."Vendor No." := Vendor."No.";
                        BETFNResultsOrderAnalysis."Season Code" := Item."BET FN Season";
                        BETFNResultsOrderAnalysis."Order Code" := 'ORDER' + Format(J);
                        BETFNResultsOrderAnalysis."Document No." := 'DOC' + Format(J);
                        BETFNResultsOrderAnalysis."Order Date" := OrderDate + Random(31);
                        BETFNResultsOrderAnalysis."Delivery Date" := DeliveryDate + Random(29);
                        BETFNResultsOrderAnalysis."Total Quantity" := Random(9999);
                        BETFNResultsOrderAnalysis."Quantity Outst. Order" := Random(9999);
                        BETFNResultsOrderAnalysis."Quantity Advice" := Random(9999);
                        BETFNResultsOrderAnalysis."Total Amount" := BETFNResultsOrderAnalysis."Total Quantity" * RandomAmount;
                        BETFNResultsOrderAnalysis."Amount Outst. Order" := BETFNResultsOrderAnalysis."Quantity Outst. Order" * RandomAmount;
                        BETFNResultsOrderAnalysis."Sales Gross Amount" := BETFNResultsOrderAnalysis."Total Quantity" * (Random(50) + RandomAmount);
                        BETFNResultsOrderAnalysis."Sales Gross Profit" := BETFNResultsOrderAnalysis."Sales Gross Amount" * Random(100) / 100;
                        BETFNResultsOrderAnalysis.Insert();
                    end;
                until Item.Next() = 0;
            end;

        until Vendor.Next() = 0;
    end;

    /// <summary>
    /// FillTable5407659WithRandomValues.
    /// </summary>
    /// <param name="RequestId">Integer.</param>
    procedure FillTable5407659WithRandomValues(RequestId: Integer)
    var
        BETFNResultsDlySalesCmpsn: Record "BET FN Results Dly Sales Cmpsn";
        Location: Record Location;
        Date: Date;
        DateCY: Date;
        I: Integer;
        J: Integer;
        LastRecId: Integer;
    begin
        BETFNResultsDlySalesCmpsn.Reset();
        if BETFNResultsDlySalesCmpsn.FindLast() then
            LastRecId := BETFNResultsDlySalesCmpsn."Rec ID"
        else
            LastRecId := 0;

        BETFNResultsDlySalesCmpsn.Reset();
        BETFNResultsDlySalesCmpsn.SetRange("Request ID", RequestId);
        if not BETFNResultsDlySalesCmpsn.IsEmpty() then
            BETFNResultsDlySalesCmpsn.DeleteAll();

        Date := 20160131D;
        J := 0;

        Location.Reset();
        Location.Find('-');
        repeat
            for I := 1 to 29 do begin
                J := J + 1;
                DateCY := Date + I;
                BETFNResultsDlySalesCmpsn.Init();
                BETFNResultsDlySalesCmpsn."Rec ID" := LastRecId + J;
                BETFNResultsDlySalesCmpsn."Request ID" := RequestId;
                BETFNResultsDlySalesCmpsn."Loc. Code" := Location.Code;
                BETFNResultsDlySalesCmpsn."Date CY" := DateCY;
                BETFNResultsDlySalesCmpsn."Net Sales Amount CY" := Random(99999);
                BETFNResultsDlySalesCmpsn."Net Sales Amount PY" := Random(99999);
                BETFNResultsDlySalesCmpsn.Insert();
            end;
        until Location.Next() = 0;

        BETFNResultsDlySalesCmpsn.Reset();
        BETFNResultsDlySalesCmpsn.SetRange("Request ID", RequestId);
        BETFNResultsDlySalesCmpsn.FindSet();
        repeat
            BETFNResultsDlySalesCmpsn."Sales Gross Profit CY" := BETFNResultsDlySalesCmpsn."Net Sales Amount CY" * Random(10) / 100;
            BETFNResultsDlySalesCmpsn."Sales Gross Profit PY" := BETFNResultsDlySalesCmpsn."Net Sales Amount PY" * Random(10) / 100;
            BETFNResultsDlySalesCmpsn.Modify();
        until BETFNResultsDlySalesCmpsn.Next() = 0;
    end;

    /// <summary>
    /// FillTable5407661WithRandomValues.
    /// </summary>
    /// <param name="RequestId">Integer.</param>
    procedure FillTable5407661WithRandomValues(RequestId: Integer)
    var
        BETFNMainWaregroup: Record "BET FN Main Waregroup";
        BETFNPriceClassRngs: Record "BET FN Price Class Rngs";
        BETFNResultsPrLvlAnaly: Record "BET FN Results Pr Lvl Analy";
        ItemCategory: Record "Item Category";
        Date: Date;
        DateCY: Date;
        I: Integer;
        J: Integer;
        LastRecId: Integer;
    begin
        BETFNResultsPrLvlAnaly.Reset();
        if BETFNResultsPrLvlAnaly.FindLast() then
            LastRecId := BETFNResultsPrLvlAnaly."Rec ID"
        else
            LastRecId := 0;

        BETFNResultsPrLvlAnaly.Reset();
        BETFNResultsPrLvlAnaly.SetRange("Request ID", RequestId);
        if not BETFNResultsPrLvlAnaly.IsEmpty() then
            BETFNResultsPrLvlAnaly.DeleteAll();

        Date := 20160131D;
        J := 0;
        I := 0;

        BETFNMainWaregroup.Reset();
        BETFNMainWaregroup.Find('-');
        repeat
            ItemCategory.Reset();
            ItemCategory.SetRange("BET FN Main Waregroup", BETFNMainWaregroup.Code);
            if ItemCategory.Find('-') then
                repeat
                    BETFNPriceClassRngs.Reset();
                    BETFNPriceClassRngs.SetRange("Price Class Code", ItemCategory."BET FN Price Class Code");
                    if BETFNPriceClassRngs.Find('-') then
                        repeat
                            J := J + 1;
                            DateCY := Date + I;
                            BETFNResultsPrLvlAnaly.Init();
                            BETFNResultsPrLvlAnaly."Rec ID" := LastRecId + J;
                            BETFNResultsPrLvlAnaly."Request ID" := RequestId;
                            BETFNResultsPrLvlAnaly."Key Date" := DateCY;
                            BETFNResultsPrLvlAnaly."Main Waregroup" := BETFNMainWaregroup.Code;
                            BETFNResultsPrLvlAnaly."Item Category" := ItemCategory.Code;
                            BETFNResultsPrLvlAnaly."Price Class" := BETFNPriceClassRngs."Price Class Code";
                            BETFNResultsPrLvlAnaly."Price Area" := BETFNPriceClassRngs.Area;
                            BETFNResultsPrLvlAnaly."From Sales Price Level" := BETFNPriceClassRngs."From Price";
                            BETFNResultsPrLvlAnaly."To Sales Price Level" := BETFNPriceClassRngs."To Price";
                            BETFNResultsPrLvlAnaly."Inventory Quantity" := Random(1000);
                            BETFNResultsPrLvlAnaly."Inventory Cost Amount" := BETFNResultsPrLvlAnaly."Inventory Quantity" * Random(10);
                            BETFNResultsPrLvlAnaly."Key Date Sales Quantity" := Random(1000);
                            BETFNResultsPrLvlAnaly."Key Date Sales Gross Amount" := BETFNResultsPrLvlAnaly."Key Date Sales Quantity" * Random(50);
                            BETFNResultsPrLvlAnaly."Key Date Sales Gross Profit" := BETFNResultsPrLvlAnaly."Key Date Sales Gross Amount" * Random(10) / 100;
                            BETFNResultsPrLvlAnaly."Month Sales Quantity" := Random(1000);
                            BETFNResultsPrLvlAnaly."Month Sales Gross Amount" := BETFNResultsPrLvlAnaly."Month Sales Quantity" * Random(50);
                            BETFNResultsPrLvlAnaly."Month Sales Gross Profit" := BETFNResultsPrLvlAnaly."Month Sales Gross Amount" * Random(10) / 100;
                            BETFNResultsPrLvlAnaly."Year Sales Quantity" := Random(1000);
                            BETFNResultsPrLvlAnaly."Year Sales Gross Amount" := BETFNResultsPrLvlAnaly."Year Sales Quantity" * Random(50);
                            BETFNResultsPrLvlAnaly."Year Sales Gross Profit" := BETFNResultsPrLvlAnaly."Year Sales Gross Amount" * Random(10) / 100;
                            BETFNResultsPrLvlAnaly.Insert();
                        until BETFNPriceClassRngs.Next() = 0;
                until ItemCategory.Next() = 0;
        until BETFNMainWaregroup.Next() = 0;
    end;

    /// <summary>
    /// FillTable5407663WithRandomValues.
    /// </summary>
    /// <param name="RequestId">Integer.</param>
    procedure FillTable5407663WithRandomValues(RequestId: Integer)
    var
        BETFNResultsNetSalesDaily: Record "BET FN Results Net Sales Daily";
        Location: Record Location;
        Date: Date;
        DateCY: Date;
        RandomDec: Decimal;
        RandomPurchPrice: Decimal;
        RandomSalesPrice: Decimal;
        I: Integer;
        J: Integer;
        LastRecId: Integer;
        RandomInt: Integer;
    begin
        BETFNResultsNetSalesDaily.Reset();
        if BETFNResultsNetSalesDaily.FindLast() then
            LastRecId := BETFNResultsNetSalesDaily."Rec ID"
        else
            LastRecId := 0;

        BETFNResultsNetSalesDaily.Reset();
        BETFNResultsNetSalesDaily.SetRange("Request ID", RequestId);
        if not BETFNResultsNetSalesDaily.IsEmpty() then
            BETFNResultsNetSalesDaily.DeleteAll();

        Date := 20160131D;
        J := 0;
        I := 0;

        Location.Reset();
        Location.Find('-');
        repeat
            RandomInt := Random(50) + 10;
            RandomDec := Round(Random(100) / 100);
            RandomPurchPrice := RandomInt + RandomDec;
            RandomSalesPrice := RandomInt + RandomDec + 20 + Random(20);
            J := J + 1;
            DateCY := Date + I;
            BETFNResultsNetSalesDaily.Init();
            BETFNResultsNetSalesDaily."Rec ID" := LastRecId + J;
            BETFNResultsNetSalesDaily."Request ID" := RequestId;
            BETFNResultsNetSalesDaily."Location Code" := Location.Code;
            BETFNResultsNetSalesDaily."Key Date" := DateCY;
            BETFNResultsNetSalesDaily."Inventory Quantity" := Random(1000);
            BETFNResultsNetSalesDaily."Inventory Cost Amount" := BETFNResultsNetSalesDaily."Inventory Quantity" * RandomPurchPrice;

            BETFNResultsNetSalesDaily."Key Date Sales Quantity CY" := Random(1000);
            BETFNResultsNetSalesDaily."Key Date Sales Quantity PY" := Random(1000);
            BETFNResultsNetSalesDaily."Key Date Net Sales Amount CY" := BETFNResultsNetSalesDaily."Key Date Sales Quantity CY" * RandomSalesPrice;
            BETFNResultsNetSalesDaily."Key Date Net Sales Amount PY" := BETFNResultsNetSalesDaily."Key Date Sales Quantity PY" * RandomSalesPrice;
            BETFNResultsNetSalesDaily."Key Date Gross Profit CY" := BETFNResultsNetSalesDaily."Key Date Net Sales Amount CY" -
                                                                 (BETFNResultsNetSalesDaily."Key Date Net Sales Amount CY" * 0.19) -
                                                                 (BETFNResultsNetSalesDaily."Key Date Sales Quantity CY" * RandomPurchPrice);
            BETFNResultsNetSalesDaily."Key Date Gross Profit PY" := BETFNResultsNetSalesDaily."Key Date Net Sales Amount PY" -
                                                                 (BETFNResultsNetSalesDaily."Key Date Net Sales Amount PY" * 0.19) -
                                                                 (BETFNResultsNetSalesDaily."Key Date Sales Quantity PY" * RandomPurchPrice);

            BETFNResultsNetSalesDaily."Month Sales Quantity CY" := (BETFNResultsNetSalesDaily."Key Date Sales Quantity CY" * 10) + Random(3000);
            BETFNResultsNetSalesDaily."Month Sales Quantity PY" := (BETFNResultsNetSalesDaily."Key Date Sales Quantity PY" * 10) + Random(3000);
            BETFNResultsNetSalesDaily."Month Net Sales Amount CY" := BETFNResultsNetSalesDaily."Month Sales Quantity CY" * RandomSalesPrice;
            BETFNResultsNetSalesDaily."Month Net Sales Amount PY" := BETFNResultsNetSalesDaily."Month Sales Quantity PY" * RandomSalesPrice;
            BETFNResultsNetSalesDaily."Month Gross Profit CY" := BETFNResultsNetSalesDaily."Month Net Sales Amount CY" -
                                                              (BETFNResultsNetSalesDaily."Month Net Sales Amount CY" * 0.19) -
                                                              (BETFNResultsNetSalesDaily."Month Sales Quantity CY" * RandomPurchPrice);
            BETFNResultsNetSalesDaily."Month Gross Profit PY" := BETFNResultsNetSalesDaily."Month Net Sales Amount PY" -
                                                              (BETFNResultsNetSalesDaily."Month Net Sales Amount PY" * 0.19) -
                                                              (BETFNResultsNetSalesDaily."Month Sales Quantity PY" * RandomPurchPrice);

            BETFNResultsNetSalesDaily."Year Sales Quantity CY" := (BETFNResultsNetSalesDaily."Month Sales Quantity CY" * 5) + Random(40000);
            BETFNResultsNetSalesDaily."Year Sales Quantity PY" := (BETFNResultsNetSalesDaily."Month Sales Quantity PY" * 5) + Random(40000);
            BETFNResultsNetSalesDaily."Year Net Sales Amount CY" := BETFNResultsNetSalesDaily."Year Sales Quantity CY" * RandomSalesPrice;
            BETFNResultsNetSalesDaily."Year Net Sales Amount PY" := BETFNResultsNetSalesDaily."Year Sales Quantity PY" * RandomSalesPrice;
            BETFNResultsNetSalesDaily."Year Gross Profit CY" := BETFNResultsNetSalesDaily."Year Net Sales Amount CY" -
                                                             (BETFNResultsNetSalesDaily."Year Net Sales Amount CY" * 0.19) -
                                                             (BETFNResultsNetSalesDaily."Year Sales Quantity CY" * RandomPurchPrice);
            BETFNResultsNetSalesDaily."Year Gross Profit PY" := BETFNResultsNetSalesDaily."Year Net Sales Amount PY" -
                                                             (BETFNResultsNetSalesDaily."Year Net Sales Amount PY" * 0.19) -
                                                             (BETFNResultsNetSalesDaily."Year Sales Quantity PY" * RandomPurchPrice);
            BETFNResultsNetSalesDaily.Insert();
        until Location.Next() = 0;
    end;
}