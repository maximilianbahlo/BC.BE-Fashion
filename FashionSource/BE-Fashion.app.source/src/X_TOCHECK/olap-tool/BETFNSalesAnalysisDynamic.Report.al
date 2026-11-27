/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
report 5407611 "BET FN Sales Analysis Dynamic"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';

    ApplicationArea = All;
    UsageCategory = None;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/SalesAnalysisDynamic.rdlc';

    Caption = 'Sales Analysis Dynamic';
    Extensible = true;
    Permissions = tabledata "BET FN OLAP Setup" = r,
        tabledata "BET FN Param Sales Analy Dyn" = rmi,
        tabledata "BET FN Results Sales Analy Dyn" = d;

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
        dataitem("Param. Sales Analysis Dynamic"; "BET FN Param Sales Analy Dyn")
        {
            DataItemTableView = sorting("Request ID");
            MaxIteration = 1;
            column(StartDateParameter; "Param. Sales Analysis Dynamic"."Start Date")
            {
            }
            column(EndDateParameter; "Param. Sales Analysis Dynamic"."End Date")
            {
            }
            column(DetailParameter; Detail)
            {
            }
            column(DetailFilterParameter; "Param. Sales Analysis Dynamic"."Detail Filter")
            {
            }
            column(Filter1Parameter; Filter1)
            {
            }
            column(FilterSelection1Parameter; "Param. Sales Analysis Dynamic"."Filter Selection 1")
            {
            }
            column(Filter2Parameter; Filter2)
            {
            }
            column(FilterSelection2Parameter; "Param. Sales Analysis Dynamic"."Filter Selection 2")
            {
            }
            column(SortOrderParameter; "Param. Sales Analysis Dynamic"."Sort Order")
            {
            }
            column(SortKeyParameter; "Param. Sales Analysis Dynamic"."Sort Key")
            {
            }
            dataitem("Results Sales Analysis Dynamic"; "BET FN Results Sales Analy Dyn")
            {
                DataItemLink = "Request ID" = field("Request ID");
                DataItemTableView = sorting("Rec ID");
                column(TopText; TopText)
                {
                }
                column(RecIDResults; "Results Sales Analysis Dynamic"."Rec ID")
                {
                }
                column(RequestIDResults; "Results Sales Analysis Dynamic"."Request ID")
                {
                }
                column(NoResults; "Results Sales Analysis Dynamic"."No.")
                {
                }
                column(DescriptionResults; "Results Sales Analysis Dynamic".Description)
                {
                }
                column(TextResults; "Results Sales Analysis Dynamic".Text)
                {
                }
                column(SaleQuantityResults; "Results Sales Analysis Dynamic"."Sale Quantity")
                {
                }
                column(SaleRealizedAmountGrossResults; "Results Sales Analysis Dynamic"."Sale Realized Amount Gross")
                {
                }
                column(SaleGrossProfitResults; "Results Sales Analysis Dynamic"."Sale Gross Profit")
                {
                }
                column(SaleMarginSalesResults; "Results Sales Analysis Dynamic"."Sale Margin Sales")
                {
                }
                column(InventoryQuantityResults; "Results Sales Analysis Dynamic"."Closing Inventory Quantity")
                {
                }
                column(InventorySaleAmountResults; "Results Sales Analysis Dynamic"."Closing Inventory Sale Amount")
                {
                }
                column(PurchaseQuantityResults; "Results Sales Analysis Dynamic"."Purch Quantity incl Transfer")
                {
                }
                column(PurchaseOrderQuantityResults; "Results Sales Analysis Dynamic"."Purch Order Quantity Outstand")
                {
                }
                column(PurchaseOrderSaleAmountResults; "Results Sales Analysis Dynamic"."Purch Order Sale Amt LCY Outst")
                {
                }
                column(KeyFigureSaleRateCostAmountResults; "Results Sales Analysis Dynamic"."Sale Rate Cost Amount")
                {
                }
                column(KeyFigureLUGResults; "Results Sales Analysis Dynamic".LUG)
                {
                }
                column(TotalSaleQuantityResults; "Results Sales Analysis Dynamic"."Total Sale Quantity")
                {
                }
                column(TotalSaleRealizedAmountGrossResults; "Results Sales Analysis Dynamic"."Total Sale Realized Amt Gross")
                {
                }
                column(TotalSaleGrossProfitResults; "Results Sales Analysis Dynamic"."Total Sale Gross Profit")
                {
                }
                column(TotalSaleMarginSalesResults; "Results Sales Analysis Dynamic"."Total Sale Margin Sales")
                {
                }
                column(TotalInventoryQuantityResults; "Results Sales Analysis Dynamic"."Total Closing Inv Quantity")
                {
                }
                column(TotalInventorySaleAmountResults; "Results Sales Analysis Dynamic"."Total Closing Inv Sale Amount")
                {
                }
                column(TotalPurchaseQuantityResults; "Results Sales Analysis Dynamic"."Total Purch Qty incl Transfer")
                {
                }
                column(TotalPurchaseOrderQuantityResults; "Results Sales Analysis Dynamic"."Total Purch Order Qty Out")
                {
                }
                column(TotalPurchaseOrderSaleAmountResults; "Results Sales Analysis Dynamic"."Total Purch Order Sale Amt Out")
                {
                }
                column(TotalKeyFigureSaleRateCostAmountResults; "Results Sales Analysis Dynamic"."Total Sale Rate Cost Amount")
                {
                }
                column(TotalKeyFigureLUGResults; "Results Sales Analysis Dynamic"."Total LUG")
                {
                }

                trigger OnPreDataItem()
                begin
                    Reset();
                    SetRange("Request ID", BETFNParamSalesAnalyDyn."Request ID");
                end;
            }

            trigger OnPreDataItem()
            begin
                Reset();
                SetRange("Request ID", BETFNParamSalesAnalyDyn."Request ID");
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
                    field(Details; Detail)
                    {
                        ApplicationArea = All;
                        Caption = 'Details';
                        ToolTip = 'Specifies the value of the Details field.';
                    }
                    field("Detail Filter"; DetailFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'Detail Filter';
                        ToolTip = 'Specifies the value of the Detail Filter field.';
                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            Text := GetLookupText(Enum::"BET FN Filter Types"::Detail);
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            CheckFilter(Enum::"BET FN Filter Types"::Detail);
                        end;
                    }
                }
                group("Filter")
                {
                    Caption = 'Filter';
                    field("Filter 1"; Filter1)
                    {
                        ApplicationArea = All;
                        Caption = 'Filter 1';
                        ToolTip = 'Specifies the value of the Filter 1 field.';
                    }
                    field("Filter Selection 1"; FilterSelection1)
                    {
                        ApplicationArea = All;
                        Caption = 'Filter Selection 1';
                        ToolTip = 'Specifies the value of the Filter Selection 1 field.';
                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            Text := GetLookupText(Enum::"BET FN Filter Types"::Filter1);
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            CheckFilter(Enum::"BET FN Filter Types"::Filter1);
                        end;
                    }
                    field("Filter 2"; Filter2)
                    {
                        ApplicationArea = All;
                        Caption = 'Filter 2';
                        ToolTip = 'Specifies the value of the Filter 2 field.';
                    }
                    field("Filter Selection 2"; FilterSelection2)
                    {
                        ApplicationArea = All;
                        Caption = 'Filter Selection 2';
                        ToolTip = 'Specifies the value of the Filter Selection 2 field.';
                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            Text := GetLookupText(Enum::"BET FN Filter Types"::Filter2);
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            CheckFilter(Enum::"BET FN Filter Types"::Filter2);
                        end;
                    }
                }
                group(Options)
                {
                    Caption = 'Options';
                    field(Top; TopVar)
                    {
                        ApplicationArea = All;
                        Caption = 'Top';
                        ToolTip = 'Specifies the value of the Top field.';
                    }
                    field("Sort Key"; SortKey)
                    {
                        ApplicationArea = All;
                        Caption = 'Sort Key';
                        ToolTip = 'Specifies the value of the Sort Key field.';
                    }
                    field("Sort Order"; SortOrder)
                    {
                        ApplicationArea = All;
                        Caption = 'Sort Order';
                        ToolTip = 'Specifies the value of the Sort Order field.';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnInit()
        begin
            Clear(BETFNOLAPMgt);
            BETFNOLAPMgt.SetInitDate(StartDate, EndDate);

            Detail := Detail::Article;
            TopVar := 10;
            SortOrder := SortOrder::Ascending;
            SortKey := SortKey::"Item No.";
        end;
    }

    labels
    {
        DescriptionLbl = 'Description';
        DetailLbl = 'Details';
        DetailFilterLbl = 'Detail Filter';
        EvaluationPeriodLbl = 'Evaluation Period';
        Filter1Lbl = 'Filter 1';
        FilterSelection1Lbl = 'Filter Selection 1';
        Filter2Lbl = 'Filter 2';
        FilterSelection2Lbl = 'Filter Selection 2';
        GrossEarningLbl = 'Gross Earn.';
        GrossValueLbl = 'Gross Val.';
        InventoryLbl = 'Inventory';
        InventoryTurnoverLbl = 'Invt. Turno.';
        KeyFigureLbl = 'Key Figures';
        MarginLbl = 'Margin';
        NoLbl = 'No.';
        OfLbl = 'of';
        OrderLbl = 'Order';
        PageLbl = 'Page';
        PurchaseLbl = 'Goods Rec.';
        QuantityLbl = 'Quantity';
        SalesLbl = 'Sales';
        SalesQuoteLbl = 'Sales Quote';
        SortOrderLbl = 'Sort Order';
        TextLbl = 'Text';
        TotalLbl = 'Total';
        VendorLbl = 'Vendor';
    }

    trigger OnPostReport()
    begin
        BETFNResultsSalesAnalyDyn.SetRange("Request ID", BETFNParamSalesAnalyDyn."Request ID");
        BETFNResultsSalesAnalyDyn.DeleteAll();
    end;

    trigger OnPreReport()
    var
        CompanyTxt: Label 'Company';
        ObjectIdTxt: Label '5407611';
        TopTxt: Label 'Top';
    begin
        ListID := 0;
        RequestID := 0;
        ReportName := StrSubstNo('%1 %2', TopTxt, TopVar);
        CompanyName := StrSubstNo('%1: %2', CompanyTxt, CompanyName());
        ServerName := StrSubstNo('%1', WorkDate());
        ObjectID := ObjectIdTxt;

        TopText := StrSubstNo('%1 %2', TopTxt, TopVar);

        //Setuptabelle auf Pflichtfelder prüfen
        BETFNOLAPSetup.Get();
        BETFNOLAPSetup.TestField("OLEDB User");
        BETFNOLAPSetup.TestField("OLEDB PW");
        BETFNOLAPSetup.TestField("Connection Timeout");
        BETFNOLAPSetup.TestField("Command Timeout");

        //Steuerzeichen zum Ersetzen der Hochkommas
        Apostrophe := 39;

        //neuen Datensatz in Parametertabelle anlegen
        BETFNParamSalesAnalyDyn.Reset();
        BETFNParamSalesAnalyDyn.ReadIsolation := BETFNParamSalesAnalyDyn.ReadIsolation::UpdLock;

        if BETFNParamSalesAnalyDyn.FindLast() then
            RequestID := BETFNParamSalesAnalyDyn."Request ID";

        RequestID := RequestID + 1;

        BETFNParamSalesAnalyDyn.Init();
        BETFNParamSalesAnalyDyn."Request ID" := RequestID;
        BETFNParamSalesAnalyDyn."List ID" := ListID;
        BETFNParamSalesAnalyDyn."Start Date" := StartDate;
        BETFNParamSalesAnalyDyn."End Date" := EndDate;
        BETFNParamSalesAnalyDyn.Top := TopVar;
        BETFNParamSalesAnalyDyn."Sort Order" := SortOrder;
        BETFNParamSalesAnalyDyn."Sort Key" := SortKey;
        BETFNParamSalesAnalyDyn.Detail := Detail::Article;
        BETFNParamSalesAnalyDyn."Detail Filter" := DelChr(DetailFilter, '=', Format(Apostrophe));
        BETFNParamSalesAnalyDyn."Filter 1" := Format(Filter1);
        BETFNParamSalesAnalyDyn."Filter Selection 1" := DelChr(FilterSelection1, '=', Format(Apostrophe));
        BETFNParamSalesAnalyDyn."Filter 2" := Format(Filter2);
        BETFNParamSalesAnalyDyn."Filter Selection 2" := DelChr(FilterSelection2, '=', Format(Apostrophe));
        BETFNParamSalesAnalyDyn.Insert();

        //Trigger ansteuern
        BETFNParamSalesAnalyDyn.Processed := true;
        BETFNParamSalesAnalyDyn.Modify();
    end;

    var
        BETFNOLAPSetup: Record "BET FN OLAP Setup";
        BETFNParamSalesAnalyDyn: Record "BET FN Param Sales Analy Dyn";
        BETFNResultsSalesAnalyDyn: Record "BET FN Results Sales Analy Dyn";
        BETFNOLAPMgt: Codeunit "BET FN OLAP Mgt";
        Apostrophe: Char;
        EndDate: Date;
        StartDate: Date;
        Detail: Enum "BET FN Sales Any Dyn Grouping";
        Filter1: Enum "BET FN Sales Any Dyn Grouping";
        Filter2: Enum "BET FN Sales Any Dyn Grouping";
        SortKey: Enum "BET FN Sales Any Dyn Sort Key";
        SortOrder: Enum "BET FN Sort Order";
        ListID: Integer;
        RequestID: Integer;
        TopVar: Integer;
        CompanyName: Text;
        ObjectID: Text;
        ReportName: Text;
        ServerName: Text;
        TopText: Text;
        DetailFilter: Text[250];
        FilterSelection1: Text[250];
        FilterSelection2: Text[250];

    local procedure CheckFilter(FilterType: Enum "BET FN Filter Types")
    begin
        Clear(BETFNOLAPMgt);

        case FilterType of
            FilterType::Detail:
                case Detail of
                    Detail::Article:
                        BETFNOLAPMgt.CheckItemFilter(DetailFilter);
                    Detail::Waregroup:
                        BETFNOLAPMgt.CheckItemCategoryFilter(DetailFilter);
                    Detail::"Main Waregroup":
                        BETFNOLAPMgt.CheckMainWaregroupFilter(DetailFilter);
                    Detail::Supplier:
                        BETFNOLAPMgt.CheckVendorFilter(DetailFilter);
                    Detail::"Storage Location":
                        BETFNOLAPMgt.CheckLocationFilter(DetailFilter);
                    Detail::Brand:
                        BETFNOLAPMgt.CheckBrandFilter(DetailFilter);
                    Detail::Debtor:
                        BETFNOLAPMgt.CheckCustomerFilter(DetailFilter);
                    Detail::Representative:
                        BETFNOLAPMgt.CheckAgentFilter(DetailFilter);
                end;
            FilterType::Filter1:
                case Filter1 of
                    Filter1::"(no)":
                        exit;
                    Filter1::Article:
                        BETFNOLAPMgt.CheckItemFilter(FilterSelection1);
                    Filter1::Waregroup:
                        BETFNOLAPMgt.CheckItemCategoryFilter(FilterSelection1);
                    Filter1::"Main Waregroup":
                        BETFNOLAPMgt.CheckMainWaregroupFilter(FilterSelection1);
                    Filter1::Supplier:
                        BETFNOLAPMgt.CheckVendorFilter(FilterSelection1);
                    Filter1::"Storage Location":
                        BETFNOLAPMgt.CheckLocationFilter(FilterSelection1);
                    Filter1::Brand:
                        BETFNOLAPMgt.CheckBrandFilter(FilterSelection1);
                    Filter1::Debtor:
                        BETFNOLAPMgt.CheckCustomerFilter(FilterSelection1);
                    Filter1::Representative:
                        BETFNOLAPMgt.CheckAgentFilter(FilterSelection1);
                end;
            FilterType::Filter2:
                case Filter2 of
                    Filter2::"(no)":
                        exit;
                    Filter2::Article:
                        BETFNOLAPMgt.CheckItemFilter(FilterSelection2);
                    Filter2::Waregroup:
                        BETFNOLAPMgt.CheckItemCategoryFilter(FilterSelection2);
                    Filter2::"Main Waregroup":
                        BETFNOLAPMgt.CheckMainWaregroupFilter(FilterSelection2);
                    Filter2::Supplier:
                        BETFNOLAPMgt.CheckVendorFilter(FilterSelection2);
                    Filter2::"Storage Location":
                        BETFNOLAPMgt.CheckLocationFilter(FilterSelection2);
                    Filter2::Brand:
                        BETFNOLAPMgt.CheckBrandFilter(FilterSelection2);
                    Filter2::Debtor:
                        BETFNOLAPMgt.CheckCustomerFilter(FilterSelection2);
                    Filter2::Representative:
                        BETFNOLAPMgt.CheckAgentFilter(FilterSelection2);
                end;
        end;
    end;

    local procedure GetLookupText(LookupFrom: Enum "BET FN Filter Types") LookupText: Text
    var
#pragma warning disable AL0432 // Agent will be moved to Commission module in future. Object in X_TOCHECK. No migration of this function yet.
        AgentList: Page "BET FN Agent List";

#pragma warning restore AL0432 // Agent will be moved to Commission module in future. Object in X_TOCHECK. No migration of this function yet.
        BrandsList: Page "BET FN Brands List";
        MainWaregroup: Page "BET FN Main Waregroup";
        CustomerList: Page "Customer List";
        ItemCategories: Page "Item Categories";
        ItemList: Page "Item List";
        LocationList: Page "Location List";
        VendorList: Page "Vendor List";
        LookupType: Enum "BET FN Sales Any Dyn Grouping";
    begin
        case LookupFrom of
            LookupFrom::Detail:
                LookupType := Detail;

            LookupFrom::Filter1:
                LookupType := Filter1;

            LookupFrom::Filter2:
                LookupType := Filter2;
        end;

        case LookupType of
            LookupType::Article:
                begin
                    ItemList.LookupMode(true);
                    if ItemList.RunModal() = Action::LookupOK then
                        LookupText := ItemList.GetSelectionFilter();
                end;

            LookupType::Waregroup:
                begin
                    ItemCategories.LookupMode(true);
                    if ItemCategories.RunModal() = Action::LookupOK then
                        LookupText := ItemCategories.GetSelectionFilter();
                end;

            LookupType::"Main Waregroup":
                begin
                    MainWaregroup.LookupMode(true);
                    if MainWaregroup.RunModal() = Action::LookupOK then
                        LookupText := MainWaregroup.GetSelectionFilter();
                end;

            LookupType::Supplier:
                begin
                    VendorList.LookupMode(true);
                    if VendorList.RunModal() = Action::LookupOK then
                        LookupText := VendorList.GetSelectionFilter();
                end;

            LookupType::"Storage Location":
                begin
                    LocationList.LookupMode(true);
                    if LocationList.RunModal() = Action::LookupOK then
                        LookupText := LocationList.GetSelectionFilter();
                end;

            LookupType::Brand:
                begin
                    BrandsList.LookupMode(true);
                    if BrandsList.RunModal() = Action::LookupOK then
                        LookupText := BrandsList.GetSelectionFilter();
                end;

            LookupType::Debtor:
                begin
                    CustomerList.LookupMode(true);
                    if CustomerList.RunModal() = Action::LookupOK then
                        LookupText := CustomerList.GetSelectionFilter();
                end;

            LookupType::Representative:
                begin
                    AgentList.LookupMode(true);
                    if AgentList.RunModal() = Action::LookupOK then
                        LookupText := AgentList.GetSelectionFilter_FN();
                end;
        end;
    end;
}

