/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
report 5407615 "BET FN Sales Order Analysis"
{
    // FN CLI 23.02.16 Objekt erstellt

    ApplicationArea = All;
    UsageCategory = Administration;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/SalesOrderAnalysis.rdlc';

    Caption = 'Auftragsstatistik';

    dataset
    {
        dataitem("Integer"; "Integer")
        {
            DataItemTableView = SORTING(Number);
            MaxIteration = 1;
            column(ReportName_G; ReportName_G)
            {
            }
            column(ServerName_G; ServerName_G)
            {
            }
            column(CompanyName_G; CompanyName_G)
            {
            }
            column(ObjectID_G; ObjectID_G)
            {
            }
        }
        dataitem("Param. Sales Order Analysis"; "BET FN Param Sales Ord Analy ")
        {
            DataItemTableView = SORTING("Request ID");
            column(ItemFilterText_Parameter; "Param. Sales Order Analysis"."Item Filter Text")
            {
            }
            column(BrandFilterText_Parameter; "Param. Sales Order Analysis"."Brand Filter Text")
            {
            }
            column(LocationFilterText_Parameter; "Param. Sales Order Analysis"."Location Filter Text")
            {
            }
            column(SeasonFilterText_Parameter; "Param. Sales Order Analysis"."Season Filter Text")
            {
            }
            column(ItemCategoryFilterText_Parameter; "Param. Sales Order Analysis"."Item Category Filter Text")
            {
            }
            column(MainWaregroupFilterText_Parameter; "Param. Sales Order Analysis"."Main Waregroup Filter Text")
            {
            }
            column(DivisionFilterText_Parameter; "Param. Sales Order Analysis"."Division Filter Text")
            {
            }
            column(VendorFilterText_Parameter; "Param. Sales Order Analysis"."Vendor Filter Text")
            {
            }
            column(CustomerFilterText_Parameter; "Param. Sales Order Analysis"."Customer Filter Text")
            {
            }
            column(OrderTypeFilterText_Parameter; "Param. Sales Order Analysis"."Order Type Filter Text")
            {
            }
            column(AgentFilterText_Parameter; "Param. Sales Order Analysis"."Agent Filter Text")
            {
            }
            column(StartDate_Parameter; "Param. Sales Order Analysis"."Start Date")
            {
            }
            column(EndDate_Parameter; "Param. Sales Order Analysis"."End Date")
            {
            }
            dataitem(Results; "BET FN Rslts Sales Ord Analy ")
            {
                DataItemLink = "Request ID" = FIELD("Request ID");
                DataItemTableView = SORTING("Rec ID");
                column(RecID_Results; Results."Rec ID")
                {
                }
                column(RequestID_Results; Results."Request ID")
                {
                }
                column(OrderType_Results; Results."Order Type")
                {
                }
                column(DocumentNo_Results; Results."Document No.")
                {
                }
                column(CustomerNo_Results; Results."Customer No.")
                {
                }
                column(Agent_Results; Results.Agent)
                {
                }
                column(Season_Results; Results.Season)
                {
                }
                column(ShipmentDate_Results; Results."Shipment Date")
                {
                }
                column(ItemNo_Results; Results."Item No.")
                {
                }
                column(ItemCategory_Results; Results."Item Category")
                {
                }
                column(QuantityOverall_Results; Results."Quantity Overall")
                {
                }
                column(QuantityOutstOrder_Results; Results."Quantity Outst. Order")
                {
                }
                column(QuantityShipped_Results; Results."Quantity Shipped")
                {
                }
                column(QuantityInvoiced_Results; Results."Quantity Invoiced")
                {
                }
                column(QuantityCanceled_Results; Results."Quantity Canceled")
                {
                }
                column(QuantitySupplied_Results; Results."Quantity Supplied")
                {
                }
                column(QuantityPacked_Results; Results."Quantity Packed")
                {
                }
                column(QuantityToPack_Results; Results."Quantity To Pack")
                {
                }
                column(BrandDescription_G; BrandDescription_G)
                {
                }
                column(CustomerName_G; CustomerName_G)
                {
                }
                column(ItemDescription_G; ItemDescription_G)
                {
                }

                trigger OnAfterGetRecord()
                var
                    Brand_LT: Record "BET FN Brand";
                    Customer_LT: Record Customer;
                    Item_LT: Record Item;
                begin
                    if Item_LT.Get("Item No.") then
                        ItemDescription_G := Item_LT.Description
                    else
                        ItemDescription_G := '';

                    if Brand_LT.Get(Item_LT."BET FN Brand") then
                        BrandDescription_G := Brand_LT.Description
                    else
                        BrandDescription_G := '';

                    if Customer_LT.Get("Customer No.") then
                        CustomerName_G := Customer_LT.Name
                    else
                        CustomerName_G := '';
                end;

                trigger OnPreDataItem()
                begin
                    Reset();
                    SetRange("Request ID", ParamSalesOrderAnalysis_GT."Request ID");    //einkommentieren!!!!!!!!!!!!!!
                    //SETRANGE("Request ID",1);  //auskommentieren!!!!!!!!!!!!!!
                end;
            }

            trigger OnPreDataItem()
            begin
                Reset();
                SetRange("Request ID", ParamSalesOrderAnalysis_GT."Request ID");  //einkommentieren!!!!!!!!!!!!!!
                //SETRANGE("Request ID",1);  //auskommentieren!!!!!!!!!!!!!!
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group("Evaluation Period")
                {
                    Caption = 'Evaluation Period';
                    field(From; StartDate_G)
                    {
                        ApplicationArea = All;
                        Caption = 'From';
                        NotBlank = true;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckStartDate(StartDate_G);
                        end;
                    }
                    field("To"; EndDate_G)
                    {
                        ApplicationArea = All;
                        Caption = 'To';
                        NotBlank = true;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckEndDate(StartDate_G, EndDate_G);
                        end;
                    }
                }
                group("Filter")
                {
                    Caption = 'Filter';
                    field(Item; ItemFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Item';
                        Editable = true;
                        HideValue = false;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ItemList_LP: Page "Item List";
                        begin
                            ItemList_LP.LookupMode(true);
                            if ItemList_LP.RunModal() = Action::LookupOK then begin
                                Text := ItemList_LP.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckItemFilter(ItemFilterText_G);
                        end;
                    }
                    field(Brand; BrandFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Brand';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            BrandsList_LP: Page "BET FN Brands List";
                        begin
                            BrandsList_LP.LookupMode(true);
                            if BrandsList_LP.RunModal() = Action::LookupOK then begin
                                Text := BrandsList_LP.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckBrandFilter(BrandFilterText_G);
                        end;
                    }
                    field(Division; DivisionFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Division';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Division_LP: Page "BET FN Division";
                        begin
                            Division_LP.LookupMode(true);
                            if Division_LP.RunModal() = Action::LookupOK then begin
                                Text := Division_LP.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckDivisionFilter(DivisionFilterText_G);
                        end;
                    }
                    field("Item Category"; ItemCategoryFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Item Category';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ItemCategories_LP: Page "Item Categories";
                        begin
                            ItemCategories_LP.LookupMode(true);
                            if ItemCategories_LP.RunModal() = Action::LookupOK then begin
                                Text := ItemCategories_LP.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckItemCategoryFilter(ItemCategoryFilterText_G);
                        end;
                    }
                    field(Location; LocationFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Location';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            LocationList_LP: Page "Location List";
                        begin
                            LocationList_LP.LookupMode(true);
                            if LocationList_LP.RunModal() = Action::LookupOK then begin
                                Text := LocationList_LP.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckLocationFilter(LocationFilterText_G);
                        end;
                    }
                    field("Main Waregroup"; MainWaregroupFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Main Waregroup';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            MainWaregroup_LP: Page "BET FN Main Waregroup";
                        begin
                            MainWaregroup_LP.LookupMode(true);
                            if MainWaregroup_LP.RunModal() = Action::LookupOK then begin
                                Text := MainWaregroup_LP.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckMainWaregroupFilter(MainWaregroupFilterText_G);
                        end;
                    }
                    field(Season; SeasonFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Season';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Season_LP: Page "BET FN Season";
                        begin
                            Season_LP.LookupMode(true);
                            if Season_LP.RunModal() = Action::LookupOK then begin
                                Text := Season_LP.GetSelectionFilter_FN();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckSeasonFilter(SeasonFilterText_G);
                        end;
                    }
                    field(Vendor; VendorFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Vendor';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            VendorList_LP: Page "Vendor List";
                        begin
                            VendorList_LP.LookupMode(true);
                            if VendorList_LP.RunModal() = Action::LookupOK then begin
                                Text := VendorList_LP.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckVendorFilter(VendorFilterText_G);
                        end;
                    }
                    field(Agent; AgentFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Agent';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            AgentList_LP: Page "BET FN Agent List";
                        begin
                            AgentList_LP.LookupMode(true);
                            if AgentList_LP.RunModal() = Action::LookupOK then begin
                                Text := AgentList_LP.GetSelectionFilter_FN();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckAgentFilter(AgentFilterText_G);
                        end;
                    }
                    field(Customer; CustomerFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Customer';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            CustomerList_LP: Page "Customer List";
                        begin
                            CustomerList_LP.LookupMode(true);
                            if CustomerList_LP.RunModal() = Action::LookupOK then begin
                                Text := CustomerList_LP.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckCustomerFilter(CustomerFilterText_G);
                        end;
                    }
                    field("Order Type"; OrderTypeFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Order Type';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            OrderTypes_LP: Page "BET FN Order Types";
                        begin
                            OrderTypes_LP.LookupMode(true);
                            if OrderTypes_LP.RunModal() = Action::LookupOK then begin
                                Text := OrderTypes_LP.GetSelectionFilter_FN();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckOrderTypeFilter(OrderTypeFilterText_G);
                        end;
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
        Agent_Lbl = 'Agent';
        AgentFilter_Lbl = 'Vertreterfilter';
        Brand_Lbl = 'Label';
        BrandFilter_Lbl = 'Brand Filter';
        Canceled_Lbl = 'Canceled';
        Customer_Lbl = 'Customer';
        CustomerFilter_Lbl = 'Customer Filter';
        DivisionFilter_Lbl = 'Division Filter';
        DocumentNo_Lbl = 'Doc No.';
        EvaluationPeriod_Lbl = 'Evaluation Period';
        Invoiced_Lbl = 'Invoiced';
        Item_Lbl = 'Item';
        ItemCategory_Lbl = 'Item Cat.';
        ItemCategoryFilter_Lbl = 'Item Category Filter';
        ItemDescription_Lbl = 'Description';
        ItemFilter_Lbl = 'Item Filter';
        ItemNo_Lbl = 'No.';
        LocationFilter_Lbl = 'Location Filter';
        MainWaregroupFilter_Lbl = 'Main Waregroup Filter';
        Name_Lbl = 'Name';
        Of_Lbl = 'of';
        Order_Lbl = 'Order';
        OrderTypeFilter_Lbl = 'Auftragsartenfilter';
        Outstanding_Lbl = 'Outst.';
        Overall_Lbl = 'Overall';
        Packed_Lbl = 'Packed';
        Page_Lbl = 'Page';
        Quantity_Lbl = 'Quantity';
        Season_Lbl = 'Season';
        SeasonFilter_Lbl = 'Season Filter';
        Shipped_Lbl = 'Shipped';
        ShipmentDate_Lbl = 'Shipm. Date';
        Supplied_Lbl = 'Supplied';
        ToPack_Lbl = 'To Pack';
        VendorFilter_Lbl = 'Vendor Filter';
    }

    trigger OnPostReport()
    begin
        //einkommentieren!!!!!!!!!!!!!!
        //ResultsSalesOrderAnalysis_GT.SetRange("Request ID",ParamSalesOrderAnalysis_GT."Request ID");
        //ResultsSalesOrderAnalysis_GT.DeleteAll();
        //einkommentieren!!!!!!!!!!!!!!
    end;

    trigger OnPreReport()
    var
        OLAPManagement_LC: Codeunit "BET FN OLAP Mgt";
        CompanyTxt: Label 'Company';
    begin
        RequestID_G := 0;
        ReportName_G := CurrReport.ObjectId();
        ReportName_G := DelStr(ReportName_G, 1, 7);
        CompanyName_G := StrSubstNo('%1: %2', CompanyTxt, CompanyName());
        ServerName_G := StrSubstNo('%1', WorkDate());

        //Setuptabelle auf Pflichtfelder prüfen
        OLAPSetup_GT.Get();
        OLAPSetup_GT.TestField("OLEDB User");
        OLAPSetup_GT.TestField("OLEDB PW");
        OLAPSetup_GT.TestField("Connection Timeout");
        OLAPSetup_GT.TestField("Command Timeout");

        //Steuerzeichen zum Ersetzen der Hochkommas
        Apostrophe_G := 39;

        //neuen Datensatz in Parametertabelle anlegen
        ParamSalesOrderAnalysis_GT.Reset();
        ParamSalesOrderAnalysis_GT.LockTable();
        if ParamSalesOrderAnalysis_GT.FindLast() then
            RequestID_G := ParamSalesOrderAnalysis_GT."Request ID";
        RequestID_G := RequestID_G + 1;

        ParamSalesOrderAnalysis_GT.Init();
        ParamSalesOrderAnalysis_GT."Request ID" := RequestID_G;
        ParamSalesOrderAnalysis_GT."List ID" := ListID_G;
        ParamSalesOrderAnalysis_GT."Start Date" := StartDate_G;
        ParamSalesOrderAnalysis_GT."End Date" := EndDate_G;
        ParamSalesOrderAnalysis_GT."Sort Order" := SortOrder_G;
        ParamSalesOrderAnalysis_GT."Sort Key" := SortKey_G;
        ParamSalesOrderAnalysis_GT."Brand Filter Text" := DelChr(BrandFilterText_G, '=', Format(Apostrophe_G));
        ParamSalesOrderAnalysis_GT."Division Filter Text" := DelChr(DivisionFilterText_G, '=', Format(Apostrophe_G));
        ParamSalesOrderAnalysis_GT."Item Filter Text" := DelChr(ItemFilterText_G, '=', Format(Apostrophe_G));
        ParamSalesOrderAnalysis_GT."Item Category Filter Text" := DelChr(ItemCategoryFilterText_G, '=', Format(Apostrophe_G));
        ParamSalesOrderAnalysis_GT."Location Filter Text" := DelChr(LocationFilterText_G, '=', Format(Apostrophe_G));
        ParamSalesOrderAnalysis_GT."Main Waregroup Filter Text" := DelChr(MainWaregroupFilterText_G, '=', Format(Apostrophe_G));
        ParamSalesOrderAnalysis_GT."Season Filter Text" := DelChr(SeasonFilterText_G, '=', Format(Apostrophe_G));
        ParamSalesOrderAnalysis_GT."Vendor Filter Text" := DelChr(VendorFilterText_G, '=', Format(Apostrophe_G));
        ParamSalesOrderAnalysis_GT."Order Type Filter Text" := DelChr(OrderTypeFilterText_G, '=', Format(Apostrophe_G));
        ParamSalesOrderAnalysis_GT."Agent Filter Text" := DelChr(AgentFilterText_G, '=', Format(Apostrophe_G));
        ParamSalesOrderAnalysis_GT."Customer Filter Text" := DelChr(CustomerFilterText_G, '=', Format(Apostrophe_G));

        ParamSalesOrderAnalysis_GT.Insert();

        //Trigger ansteuern
        ParamSalesOrderAnalysis_GT.Processed := true;
        ParamSalesOrderAnalysis_GT.Modify();

        //TEST --> wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!
        OLAPManagement_LC.FillTable5407646WithRandomValues(RequestID_G);
        //TEST --> wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!
    end;

    var
        ParamSalesOrderAnalysis_GT: Record "BET FN Param Sales Ord Analy ";
        // ResultsSalesOrderAnalysis_GT: Record "Results Sales Order Analysis";
        OLAPSetup_GT: Record "BET FN OLAP Setup";
        OLAPManagement_GC: Codeunit "BET FN OLAP Mgt";
        Apostrophe_G: Char;
        ListID_G: Integer;
        RequestID_G: Integer;
        AgentFilterText_G: Text;
        BrandFilterText_G: Text;
        CustomerFilterText_G: Text;
        DivisionFilterText_G: Text;
        ItemFilterText_G: Text;
        ItemCategoryFilterText_G: Text;
        LocationFilterText_G: Text;
        MainWaregroupFilterText_G: Text;
        OrderTypeFilterText_G: Text;
        SeasonFilterText_G: Text;
        VendorFilterText_G: Text;
        ReportName_G: Text;
        ServerName_G: Text;
        CompanyName_G: Text;
        ObjectID_G: Text;
        SortOrder_G: Option "ascending","descending";
        SortKey_G: Option "Item No.",Description,"Sales Quantity","Sales Value","Inventory Quantity","Inventory Value","Sales Quote",Margin,"Inventory Turnover";
        EndDate_G: Date;
        StartDate_G: Date;
        BrandDescription_G: Code[10];
        CustomerName_G: Text;
        ItemDescription_G: Text;

    [Scope('OnPrem')]
    procedure SetListID(ListID_P: Integer)
    begin
        ListID_G := ListID_P;
    end;
}

