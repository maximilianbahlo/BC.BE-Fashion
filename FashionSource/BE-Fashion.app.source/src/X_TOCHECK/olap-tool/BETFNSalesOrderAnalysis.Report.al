/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
report 5407615 "BET FN Sales Order Analysis"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';

    ApplicationArea = All;
    UsageCategory = None;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/SalesOrderAnalysis.rdlc';

    Caption = 'Order Statistic';
    Extensible = true;
    Permissions = tabledata "BET FN Brand" = r,
        tabledata "BET FN OLAP Setup" = r,
        tabledata "BET FN Param Sales Ord Analy" = rmi,
        tabledata "Customer" = r,
        tabledata "Item" = r;

    dataset
    {
        dataitem("Integer"; "Integer")
        {
            DataItemTableView = sorting(Number);
            MaxIteration = 1;
            column(ReportName; ReportName)
            {
            }
            column(ServerName; ServerName)
            {
            }
            column(CompanyName; CompanyName)
            {
            }
            column(ObjectID; ObjectID)
            {
            }
        }
        dataitem("Param. Sales Order Analysis"; "BET FN Param Sales Ord Analy")
        {
            DataItemTableView = sorting("Request ID");
            column(ItemFilterTextParameter; "Param. Sales Order Analysis"."Item Filter Text")
            {
            }
            column(BrandFilterTextParameter; "Param. Sales Order Analysis"."Brand Filter Text")
            {
            }
            column(LocationFilterTextParameter; "Param. Sales Order Analysis"."Location Filter Text")
            {
            }
            column(SeasonFilterTextParameter; "Param. Sales Order Analysis"."Season Filter Text")
            {
            }
            column(ItemCategoryFilterTextParameter; "Param. Sales Order Analysis"."Item Category Filter Text")
            {
            }
            column(MainWaregroupFilterTextParameter; "Param. Sales Order Analysis"."Main Waregroup Filter Text")
            {
            }
            column(DivisionFilterTextParameter; "Param. Sales Order Analysis"."Division Filter Text")
            {
            }
            column(VendorFilterTextParameter; "Param. Sales Order Analysis"."Vendor Filter Text")
            {
            }
            column(CustomerFilterTextParameter; "Param. Sales Order Analysis"."Customer Filter Text")
            {
            }
            column(OrderTypeFilterTextParameter; "Param. Sales Order Analysis"."Order Type Filter Text")
            {
            }
            column(AgentFilterTextParameter; "Param. Sales Order Analysis"."Agent Filter Text")
            {
            }
            column(StartDateParameter; "Param. Sales Order Analysis"."Start Date")
            {
            }
            column(EndDateParameter; "Param. Sales Order Analysis"."End Date")
            {
            }
            dataitem(Results; "BET FN Rslts Sales Ord Analy")
            {
                DataItemLink = "Request ID" = field("Request ID");
                DataItemTableView = sorting("Rec ID");
                column(RecIDResults; Results."Rec ID")
                {
                }
                column(RequestIDResults; Results."Request ID")
                {
                }
                column(OrderTypeResults; Results."Order Type")
                {
                }
                column(DocumentNoResults; Results."Document No.")
                {
                }
                column(CustomerNoResults; Results."Customer No.")
                {
                }
                column(AgentResults; Results.Agent)
                {
                }
                column(SeasonResults; Results.Season)
                {
                }
                column(ShipmentDateResults; Results."Shipment Date")
                {
                }
                column(ItemNoResults; Results."Item No.")
                {
                }
                column(ItemCategoryResults; Results."Item Category")
                {
                }
                column(QuantityOverallResults; Results."Quantity Overall")
                {
                }
                column(QuantityOutstOrderResults; Results."Quantity Outst. Order")
                {
                }
                column(QuantityShippedResults; Results."Quantity Shipped")
                {
                }
                column(QuantityInvoicedResults; Results."Quantity Invoiced")
                {
                }
                column(QuantityCanceledResults; Results."Quantity Canceled")
                {
                }
                column(QuantitySuppliedResults; Results."Quantity Supplied")
                {
                }
                column(QuantityPackedResults; Results."Quantity Packed")
                {
                }
                column(QuantityToPackResults; Results."Quantity To Pack")
                {
                }
                column(BrandDescription; BrandDescription)
                {
                }
                column(CustomerName; CustomerName)
                {
                }
                column(ItemDescription; ItemDescription)
                {
                }

                trigger OnAfterGetRecord()
                var
                    BETFNBrand: Record "BET FN Brand";
                    Customer: Record Customer;
                    Item: Record Item;
                begin
                    if Item.Get("Item No.") then
                        ItemDescription := Item.Description
                    else
                        ItemDescription := '';

                    if BETFNBrand.Get(Item."BET FN Brand") then
                        BrandDescription := BETFNBrand.Description
                    else
                        BrandDescription := '';

                    if Customer.Get("Customer No.") then
                        CustomerName := Customer.Name
                    else
                        CustomerName := '';
                end;

                trigger OnPreDataItem()
                begin
                    Reset();
                    SetRange("Request ID", BETFNParamSalesOrdAnaly."Request ID");    //einkommentieren!!!!!!!!!!!!!!
                    //SetRange("Request ID",1);  //auskommentieren!!!!!!!!!!!!!!
                end;
            }

            trigger OnPreDataItem()
            begin
                Reset();
                SetRange("Request ID", BETFNParamSalesOrdAnaly."Request ID");  //einkommentieren!!!!!!!!!!!!!!
                //SetRange("Request ID",1);  //auskommentieren!!!!!!!!!!!!!!
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                group("Evaluation Period")
                {
                    Caption = 'Evaluation Period';
                    field(From; StartDate)
                    {
                        ApplicationArea = All;
                        Caption = 'From';
                        NotBlank = true;
                        ToolTip = 'Specifies the value of the From field.';

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckStartDate(StartDate);
                        end;
                    }
                    field("To"; EndDate)
                    {
                        ApplicationArea = All;
                        Caption = 'To';
                        NotBlank = true;
                        ToolTip = 'Specifies the value of the To field.';

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckEndDate(StartDate, EndDate);
                        end;
                    }
                }
                group("Filter")
                {
                    Caption = 'Filter';
                    field(Item; ItemFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Item';
                        Editable = true;
                        HideValue = false;
                        ToolTip = 'Specifies the value of the Item field.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ItemList: Page "Item List";
                        begin
                            ItemList.LookupMode(true);
                            if ItemList.RunModal() = Action::LookupOK then begin
                                Text := ItemList.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckItemFilter(ItemFilterText);
                        end;
                    }
                    field(Brand; BrandFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Brand';
                        ToolTip = 'Specifies the value of the Brand field.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            BETFNBrandsList: Page "BET FN Brands List";
                        begin
                            BETFNBrandsList.LookupMode(true);
                            if BETFNBrandsList.RunModal() = Action::LookupOK then begin
                                Text := BETFNBrandsList.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckBrandFilter(BrandFilterText);
                        end;
                    }
                    field(Division; DivisionFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Division';
                        ToolTip = 'Specifies the value of the Division field.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            BETFNDivision: Page "BET FN Division";
                        begin
                            BETFNDivision.LookupMode(true);
                            if BETFNDivision.RunModal() = Action::LookupOK then begin
                                Text := BETFNDivision.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckDivisionFilter(DivisionFilterText);
                        end;
                    }
                    field("Item Category"; ItemCategoryFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Item Category';
                        ToolTip = 'Specifies the value of the Item Category field.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ItemCategories: Page "Item Categories";
                        begin
                            ItemCategories.LookupMode(true);
                            if ItemCategories.RunModal() = Action::LookupOK then begin
                                Text := ItemCategories.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckItemCategoryFilter(ItemCategoryFilterText);
                        end;
                    }
                    field(Location; LocationFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Location';
                        ToolTip = 'Specifies the value of the Location field.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            LocationList: Page "Location List";
                        begin
                            LocationList.LookupMode(true);
                            if LocationList.RunModal() = Action::LookupOK then begin
                                Text := LocationList.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckLocationFilter(LocationFilterText);
                        end;
                    }
                    field("Main Waregroup"; MainWaregroupFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Main Waregroup';
                        ToolTip = 'Specifies the value of the Main Waregroup field.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            BETFNMainWaregroup: Page "BET FN Main Waregroup";
                        begin
                            BETFNMainWaregroup.LookupMode(true);
                            if BETFNMainWaregroup.RunModal() = Action::LookupOK then begin
                                Text := BETFNMainWaregroup.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckMainWaregroupFilter(MainWaregroupFilterText);
                        end;
                    }
                    field(Season; SeasonFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Season';
                        ToolTip = 'Specifies the value of the Season field.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            BETFNSeason: Page "BET FN Season";
                        begin
                            BETFNSeason.LookupMode(true);
                            if BETFNSeason.RunModal() = Action::LookupOK then begin
                                Text := BETFNSeason.GetSelectionFilter_FN();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckSeasonFilter(SeasonFilterText);
                        end;
                    }
                    field(Vendor; VendorFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Vendor';
                        ToolTip = 'Specifies the value of the Vendor field.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            VendorList: Page "Vendor List";
                        begin
                            VendorList.LookupMode(true);
                            if VendorList.RunModal() = Action::LookupOK then begin
                                Text := VendorList.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckVendorFilter(VendorFilterText);
                        end;
                    }
                    field(Agent; AgentFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Agent';
                        ToolTip = 'Specifies the value of the Agent field.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
#pragma warning disable AL0432 // Agent will be moved to Commission module in future. Object in X_TOCHECK. No migration of this function yet.
                            BETFNAgentList: Page "BET FN Agent List";
#pragma warning restore AL0432 // Agent will be moved to Commission module in future. Object in X_TOCHECK. No migration of this function yet.
                        begin
                            BETFNAgentList.LookupMode(true);
                            if BETFNAgentList.RunModal() = Action::LookupOK then begin
                                Text := BETFNAgentList.GetSelectionFilter_FN();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckAgentFilter(AgentFilterText);
                        end;
                    }
                    field(Customer; CustomerFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Customer';
                        ToolTip = 'Specifies the value of the Customer field.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            CustomerList: Page "Customer List";
                        begin
                            CustomerList.LookupMode(true);
                            if CustomerList.RunModal() = Action::LookupOK then begin
                                Text := CustomerList.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckCustomerFilter(CustomerFilterText);
                        end;
                    }
                    field("Order Type"; OrderTypeFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Order Type';
                        ToolTip = 'Specifies the value of the Order Type field.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            BETFNOrderTypes: Page "BET FN Order Types";
                        begin
                            BETFNOrderTypes.LookupMode(true);
                            if BETFNOrderTypes.RunModal() = Action::LookupOK then begin
                                Text := BETFNOrderTypes.GetSelectionFilter_FN();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckOrderTypeFilter(OrderTypeFilterText);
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
        AgentLbl = 'Agent';
        AgentFilterLbl = 'Representative Filter';
        BrandLbl = 'Label';
        BrandFilterLbl = 'Brand Filter';
        CanceledLbl = 'Canceled';
        CustomerLbl = 'Customer';
        CustomerFilterLbl = 'Customer Filter';
        DivisionFilterLbl = 'Division Filter';
        DocumentNoLbl = 'Doc No.';
        EvaluationPeriodLbl = 'Evaluation Period';
        InvoicedLbl = 'Invoiced';
        ItemLbl = 'Item';
        ItemCategoryLbl = 'Item Cat.';
        ItemCategoryFilterLbl = 'Item Category Filter';
        ItemDescriptionLbl = 'Description';
        ItemFilterLbl = 'Item Filter';
        ItemNoLbl = 'No.';
        LocationFilterLbl = 'Location Filter';
        MainWaregroupFilterLbl = 'Main Waregroup Filter';
        NameLbl = 'Name';
        OfLbl = 'of';
        OrderLbl = 'Order';
        OrderTypeFilterLbl = 'Order Type Filter';
        OutstandingLbl = 'Outst.';
        OverallLbl = 'Overall';
        PackedLbl = 'Packed';
        PageLbl = 'Page';
        QuantityLbl = 'Quantity';
        SeasonLbl = 'Season';
        SeasonFilterLbl = 'Season Filter';
        ShippedLbl = 'Shipped';
        ShipmentDateLbl = 'Shipm. Date';
        SuppliedLbl = 'Supplied';
        ToPackLbl = 'To Pack';
        VendorFilterLbl = 'Vendor Filter';
    }

    trigger OnPostReport()
    begin
        //einkommentieren!!!!!!!!!!!!!!
        //ResultsSalesOrderAnalysis.SetRange("Request ID",ParamSalesOrderAnalysis."Request ID");
        //ResultsSalesOrderAnalysis.DeleteAll();
        //einkommentieren!!!!!!!!!!!!!!
    end;

    trigger OnPreReport()
    var
        BETFNOLAPMgtCodeunit: Codeunit "BET FN OLAP Mgt";
        CompanyTxt: Label 'Company';
    begin
        ListID := 0;
        RequestID := 0;
        ReportName := CurrReport.ObjectId();
        ReportName := DelStr(ReportName, 1, 7);
        CompanyName := StrSubstNo('%1: %2', CompanyTxt, CompanyName());
        ServerName := StrSubstNo('%1', WorkDate());

        //Setuptabelle auf Pflichtfelder prüfen
        OLAPSetup.Get();
        OLAPSetup.TestField("OLEDB User");
        OLAPSetup.TestField("OLEDB PW");
        OLAPSetup.TestField("Connection Timeout");
        OLAPSetup.TestField("Command Timeout");

        //Steuerzeichen zum Ersetzen der Hochkommas
        Apostrophe := 39;

        //neuen Datensatz in Parametertabelle anlegen
        BETFNParamSalesOrdAnaly.Reset();
        BETFNParamSalesOrdAnaly.ReadIsolation := BETFNParamSalesOrdAnaly.ReadIsolation::UpdLock;

        if BETFNParamSalesOrdAnaly.FindLast() then
            RequestID := BETFNParamSalesOrdAnaly."Request ID";

        RequestID := RequestID + 1;

        BETFNParamSalesOrdAnaly.Init();
        BETFNParamSalesOrdAnaly."Request ID" := RequestID;
        BETFNParamSalesOrdAnaly."List ID" := ListID;
        BETFNParamSalesOrdAnaly."Start Date" := StartDate;
        BETFNParamSalesOrdAnaly."End Date" := EndDate;
        BETFNParamSalesOrdAnaly."Sort Order" := SortOrder;
        BETFNParamSalesOrdAnaly."Sort Key" := SortKey;
        BETFNParamSalesOrdAnaly."Brand Filter Text" := DelChr(BrandFilterText, '=', Format(Apostrophe));
        BETFNParamSalesOrdAnaly."Division Filter Text" := DelChr(DivisionFilterText, '=', Format(Apostrophe));
        BETFNParamSalesOrdAnaly."Item Filter Text" := DelChr(ItemFilterText, '=', Format(Apostrophe));
        BETFNParamSalesOrdAnaly."Item Category Filter Text" := DelChr(ItemCategoryFilterText, '=', Format(Apostrophe));
        BETFNParamSalesOrdAnaly."Location Filter Text" := DelChr(LocationFilterText, '=', Format(Apostrophe));
        BETFNParamSalesOrdAnaly."Main Waregroup Filter Text" := DelChr(MainWaregroupFilterText, '=', Format(Apostrophe));
        BETFNParamSalesOrdAnaly."Season Filter Text" := DelChr(SeasonFilterText, '=', Format(Apostrophe));
        BETFNParamSalesOrdAnaly."Vendor Filter Text" := DelChr(VendorFilterText, '=', Format(Apostrophe));
        BETFNParamSalesOrdAnaly."Order Type Filter Text" := DelChr(OrderTypeFilterText, '=', Format(Apostrophe));
        BETFNParamSalesOrdAnaly."Agent Filter Text" := DelChr(AgentFilterText, '=', Format(Apostrophe));
        BETFNParamSalesOrdAnaly."Customer Filter Text" := DelChr(CustomerFilterText, '=', Format(Apostrophe));

        BETFNParamSalesOrdAnaly.Insert();

        //Trigger ansteuern
        BETFNParamSalesOrdAnaly.Processed := true;
        BETFNParamSalesOrdAnaly.Modify();

        //TEST --> wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!
        BETFNOLAPMgtCodeunit.FillTable5407646WithRandomValues(RequestID);
        //TEST --> wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!
    end;

    var
        // ResultsSalesOrderAnalysis: Record "Results Sales Order Analysis";
        OLAPSetup: Record "BET FN OLAP Setup";
        BETFNParamSalesOrdAnaly: Record "BET FN Param Sales Ord Analy";
        BETFNOLAPMgt: Codeunit "BET FN OLAP Mgt";
        Apostrophe: Char;
        BrandDescription: Code[30];
        EndDate: Date;
        StartDate: Date;
        SortKey: Enum "BET FN Param Sales Ord An SK";
        SortOrder: Enum "BET FN Sort Order";
        ListID: Integer;
        RequestID: Integer;
        CompanyName: Text;
        CustomerName: Text;
        ItemDescription: Text;
        ObjectID: Text;
        ReportName: Text;
        ServerName: Text;
        AgentFilterText: Text[250];
        BrandFilterText: Text[250];
        CustomerFilterText: Text[250];
        DivisionFilterText: Text[250];
        ItemCategoryFilterText: Text[250];
        ItemFilterText: Text[250];
        LocationFilterText: Text[250];
        MainWaregroupFilterText: Text[250];
        OrderTypeFilterText: Text[250];
        SeasonFilterText: Text[250];
        VendorFilterText: Text[250];
}

