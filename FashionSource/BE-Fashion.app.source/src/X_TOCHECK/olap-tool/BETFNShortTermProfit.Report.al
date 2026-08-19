/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
report 5407613 "BET FN Short Term Profit"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';

    ApplicationArea = All;
    UsageCategory = None;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/ShortTermProfit.rdlc';

    Caption = 'Short Term Profit';
    Extensible = true;
    Permissions = tabledata "BET FN OLAP Setup" = r,
        tabledata "BET FN Parameter Short Tm Pft" = rmi,
        tabledata "BET FN Results Short Term Pft" = d;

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
        dataitem("Param. Short Term Profit"; "BET FN Parameter Short Tm Pft")
        {
            DataItemTableView = sorting("Request ID");
            MaxIteration = 1;
            column(ProcessedParameter; "Param. Short Term Profit".Processed)
            {
            }
            column(ItemFilterTextParameter; "Param. Short Term Profit"."Item Filter Text")
            {
            }
            column(BrandFilterTextParameter; "Param. Short Term Profit"."Brand Filter Text")
            {
            }
            column(LocationFilterTextParameter; "Param. Short Term Profit"."Location Filter Text")
            {
            }
            column(SeasonFilterTextParameter; "Param. Short Term Profit"."Season Filter Text")
            {
            }
            column(ItemCategoryFilterTextParameter; "Param. Short Term Profit"."Item Category Filter Text")
            {
            }
            column(MainWaregroupFilterTextParameter; "Param. Short Term Profit"."Main Waregroup Filter Text")
            {
            }
            column(DivisionFilterTextParameter; "Param. Short Term Profit"."Division Filter Text")
            {
            }
            column(VendorFilterTextParameter; "Param. Short Term Profit"."Vendor Filter Text")
            {
            }
            dataitem("Results Short Term Profit"; "BET FN Results Short Term Pft")
            {
                DataItemTableView = sorting("Rec ID");
                column(RecIDResults; "Results Short Term Profit"."Rec ID")
                {
                }
                column(RequestIDResults; "Results Short Term Profit"."Request ID")
                {
                }
                column(StartDateResults; "Results Short Term Profit"."Start Date")
                {
                }
                column(EndDateResults; "Results Short Term Profit"."End Date")
                {
                }
                column(TurnoverPercentage; TurnoverPercentage)
                {
                }
                column(SaleRealizedAmountGrossResults; "Results Short Term Profit"."Sale Realized Amount Gross")
                {
                }
                column(SaleCostAmountResults; "Results Short Term Profit"."Sale Cost Amount")
                {
                }
                column(SaleDiscAmountGrossDeducerResults; "Results Short Term Profit"."Disc Amount Gross incl Deducer")
                {
                }
                column(SaleDiscAmountGrossResults; "Results Short Term Profit"."Sale Disc Amount Gross")
                {
                }
                column(SaleMarginSalesResults; "Results Short Term Profit"."Sale Margin Sales")
                {
                }
                column(SaleGrossProfitResults; "Results Short Term Profit"."Sale Gross Profit")
                {
                }
                column(PurchaseCostAmountResults; "Results Short Term Profit"."Purch Cost Amount incl CrMemo")
                {
                }
                column(PurchaseMarginSalesResults; "Results Short Term Profit"."Purch Margin Sales incl CrMemo")
                {
                }
                column(InventoryCostAmountResults; "Results Short Term Profit"."Closing Inventory Cost Amount")
                {
                }
                column(InventoryMarginSalesResults; "Results Short Term Profit"."Inventory Margin Sales")
                {
                }
                column(OrderAmountLCYResults; "Results Short Term Profit"."Purch Order Amt LCY Outstand")
                {
                }
                column(OrderMarginSalesResults; "Results Short Term Profit"."Purch Order Margin Sales")
                {
                }
                column(KeyFigureLUGResults; "Results Short Term Profit"."Sales LUG")
                {
                }
                column(KeyFigureSaleAverageCrossPriceResults; "Results Short Term Profit"."Sale Average Gross Price")
                {
                }
                column(KeyFigureSaleRateCostAmountResults; "Results Short Term Profit"."Sale Rate Cost Amount")
                {
                }
                column(YearDescriptionResults; "Results Short Term Profit"."Year Description")
                {
                }
                column(MonthDescriptionResults; "Results Short Term Profit"."Month Description")
                {
                }
                column(PYStartDateResults; "Results Short Term Profit"."PY Start Date")
                {
                }
                column(PYEndDateResults; "Results Short Term Profit"."PY End Date")
                {
                }
                column(PYSaleRealizedAmountGrossResults; "Results Short Term Profit"."PY Sale Realized Amount Gross")
                {
                }
                column(PYSaleCostAmountResults; "Results Short Term Profit"."PY Sale Cost Amount")
                {
                }
                column(PYSaleDiscAmountGrossDeducerResults; "Results Short Term Profit"."PY Disc Amt Gross incl Deducer")
                {
                }
                column(PYSaleDiscAmountGrossResults; "Results Short Term Profit"."PY Sale Disc Amount Gross")
                {
                }
                column(PYSaleMarginSalesResults; "Results Short Term Profit"."PY Sale Margin Sales")
                {
                }
                column(PYSaleGrossProfitResults; "Results Short Term Profit"."PY Sale Gross Profit")
                {
                }
                column(PYPurchaseCostAmountResults; "Results Short Term Profit"."PY Purch Cost Amt incl CrMemo")
                {
                }
                column(PYPurchaseMarginSalesResults; "Results Short Term Profit"."PY Purch Marg Sls incl CrMemo")
                {
                }
                column(PYInventoryCostAmountResults; "Results Short Term Profit"."PY Closing Inventory Cost Amt")
                {
                }
                column(PYInventoryMarginSalesResults; "Results Short Term Profit"."PY Inventory Margin Sales")
                {
                }
                column(PYKeyFigureLUGResults; "Results Short Term Profit"."PY Sales LUG")
                {
                }
                column(PYKeyFigureSaleAverageCrossPriceResults; "Results Short Term Profit"."PY Sale Average Gross Price")
                {
                }
                column(PYKeyFigureSaleRateCostAmountResults; "Results Short Term Profit"."PY Sale Rate Cost Amount")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    TurnoverPercentage := 0;
                    if ("Sale Realized Amount Gross" <> 0) and ("PY Sale Realized Amount Gross" <> 0) then
                        TurnoverPercentage := (100 / "PY Sale Realized Amount Gross" * "Sale Realized Amount Gross") - 100
                    else begin
                        if ("Sale Realized Amount Gross" = 0) then
                            TurnoverPercentage := -100;
                        if ("PY Sale Realized Amount Gross" = 0) then
                            TurnoverPercentage := 100;
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    Reset();
                    SetRange("Request ID", BETFNParameterShortTmPft."Request ID");
                end;
            }

            trigger OnPreDataItem()
            begin
                Reset();
                SetRange("Request ID", BETFNParameterShortTmPft."Request ID");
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
                    field(Brand; BrandFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Brand';
                        ToolTip = 'Specifies the value of the Brand field.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            BrandsList: Page "BET FN Brands List";
                        begin
                            BrandsList.LookupMode(true);
                            if BrandsList.RunModal() = Action::LookupOK then begin
                                Text := BrandsList.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckBrandFilter(BrandFilterText);
                        end;
                    }
                    field(Season; SeasonFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Season';
                        ToolTip = 'Specifies the value of the Season field.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Season: Page "BET FN Season";
                        begin
                            Season.LookupMode(true);
                            if Season.RunModal() = Action::LookupOK then begin
                                Text := Season.GetSelectionFilter_FN();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckSeasonFilter(SeasonFilterText);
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
                    field("Main Waregroup"; MainWaregroupFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Main Waregroup';
                        ToolTip = 'Specifies the value of the Main Waregroup field.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            MainWaregroup: Page "BET FN Main Waregroup";
                        begin
                            MainWaregroup.LookupMode(true);
                            if MainWaregroup.RunModal() = Action::LookupOK then begin
                                Text := MainWaregroup.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckMainWaregroupFilter(MainWaregroupFilterText);
                        end;
                    }
                    field(Division; DivisionFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Division';
                        ToolTip = 'Specifies the value of the Division field.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Division: Page "BET FN Division";
                        begin
                            Division.LookupMode(true);
                            if Division.RunModal() = Action::LookupOK then begin
                                Text := Division.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckDivisionFilter(DivisionFilterText);
                        end;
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
        end;
    }

    labels
    {
        ActualLbl = 'Actual';
        ActuelPercLbl = 'Actual (in %)';
        AverageLbl = 'Avg.';
        AverageSalesPriceLbl = 'Avg. Sales Price';
        BrandFilterLbl = 'Brand Filter';
        CostOfSalesLbl = 'Cost of Sales';
        CumulativeLbl = 'Cumulative';
        CumulativePercLbl = 'Cumul. (in %)';
        DepreciationLbl = 'Depreciation';
        DiscountLbl = 'Discount';
        DivisionFilterLbl = 'Division Filter';
        EvaluationPeriodLbl = 'Evaluation Period';
        GoodsReceiptLbl = 'Goods Receipt';
        GrossEarningLbl = 'Gross Earning';
        InventoryLbl = 'Inventory';
        InventoryTurnoverLbl = 'Invt. Turno.';
        ItemFilterLbl = 'Item Filter';
        ItemCategoryFilterLbl = 'Item Category Filter';
        KeyFigureLbl = 'Key Figure';
        LocationFilterLbl = 'Location Filter';
        MainWaregroupFilterLbl = 'Main Waregroup Filter';
        MarginLbl = 'Margin';
        MonthLbl = 'Month';
        MonthPercLbl = 'Month (in %)';
        NetValueLbl = 'Net Value';
        OfLbl = 'of';
        OrderLbl = 'Order';
        PageLbl = 'Page';
        PrevYearLbl = 'Previous Year';
        PrevYearPercLbl = 'Prev. Year (in %)';
        RealizedMarginLbl = 'real. Margin';
        SalesLbl = 'Sales';
        SalesQuoteLbl = 'Sales Quote';
        SeasonFilterLbl = 'Season Filter';
        ToPrevYearLbl = 'to Prev. Year';
        TurnoverLbl = 'Turnover';
        VendorFilterLbl = 'Vendor Filter';
    }

    trigger OnPostReport()
    begin
        BETFNResultsShortTermPft.SetRange("Request ID", BETFNParameterShortTmPft."Request ID");
        BETFNResultsShortTermPft.DeleteAll();
    end;

    trigger OnPreReport()
    var
        CompanyTxt: Label 'Company';
        KerTxt: Label 'KER';
    begin
        ListID := 0;
        RequestID := 0;
        ReportName := KerTxt;
        CompanyName := StrSubstNo('%1: %2', CompanyTxt, CompanyName());
        ServerName := StrSubstNo('%1', WorkDate());
        ObjectID := Format(Report::"BET FN Short Term Profit");

        //Setuptabelle auf Pflichtfelder prüfen
        OLAPSetup.Get();
        OLAPSetup.TestField("OLEDB User");
        OLAPSetup.TestField("OLEDB PW");
        OLAPSetup.TestField("Connection Timeout");
        OLAPSetup.TestField("Command Timeout");

        //Steuerzeichen zum Ersetzen der Hochkommas
        Apostrophe := 39;

        //neuen Datensatz in Parametertabelle anlegen
        BETFNParameterShortTmPft.Reset();
        BETFNParameterShortTmPft.ReadIsolation := BETFNParameterShortTmPft.ReadIsolation::UpdLock;

        if BETFNParameterShortTmPft.FindLast() then
            RequestID := BETFNParameterShortTmPft."Request ID";

        RequestID := RequestID + 1;

        BETFNParameterShortTmPft.Init();
        BETFNParameterShortTmPft."Request ID" := RequestID;
        BETFNParameterShortTmPft."List ID" := ListID;
        BETFNParameterShortTmPft."Start Date" := StartDate;
        BETFNParameterShortTmPft."End Date" := EndDate;
        BETFNParameterShortTmPft."Brand Filter Text" := DelChr(BrandFilterText, '=', Format(Apostrophe));
        BETFNParameterShortTmPft."Division Filter Text" := DelChr(DivisionFilterText, '=', Format(Apostrophe));
        BETFNParameterShortTmPft."Item Filter Text" := DelChr(ItemFilterText, '=', Format(Apostrophe));
        BETFNParameterShortTmPft."Item Category Filter Text" := DelChr(ItemCategoryFilterText, '=', Format(Apostrophe));
        BETFNParameterShortTmPft."Location Filter Text" := DelChr(LocationFilterText, '=', Format(Apostrophe));
        BETFNParameterShortTmPft."Main Waregroup Filter Text" := DelChr(MainWaregroupFilterText, '=', Format(Apostrophe));
        BETFNParameterShortTmPft."Season Filter Text" := DelChr(SeasonFilterText, '=', Format(Apostrophe));
        BETFNParameterShortTmPft."Vendor Filter Text" := DelChr(VendorFilterText, '=', Format(Apostrophe));
        BETFNParameterShortTmPft.Insert();

        //Trigger ansteuern
        BETFNParameterShortTmPft.Processed := true;
        BETFNParameterShortTmPft.Modify();
    end;

    var
        OLAPSetup: Record "BET FN OLAP Setup";
        BETFNParameterShortTmPft: Record "BET FN Parameter Short Tm Pft";
        BETFNResultsShortTermPft: Record "BET FN Results Short Term Pft";
        BETFNOLAPMgt: Codeunit "BET FN OLAP Mgt";
        Apostrophe: Char;
        EndDate: Date;
        StartDate: Date;
        TurnoverPercentage: Decimal;
        ListID: Integer;
        RequestID: Integer;
        CompanyName: Text;
        ObjectID: Text;
        ReportName: Text;
        ServerName: Text;
        BrandFilterText: Text[250];
        DivisionFilterText: Text[250];
        ItemCategoryFilterText: Text[250];
        ItemFilterText: Text[250];
        LocationFilterText: Text[250];
        MainWaregroupFilterText: Text[250];
        SeasonFilterText: Text[250];
        VendorFilterText: Text[250];
}

