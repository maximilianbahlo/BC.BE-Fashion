/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
report 5407613 "BET FN Short Term Profit"
{
    // FN CLI 18.01.16 Anpassung RDLC-Layout
    // FN CLI 19.01.16 Umstellung auf SQL-Verbindung mit ODBC
    // FN CLI 20.01.16 Ausführungsmodus geändert

    ApplicationArea = All;
    UsageCategory = Lists;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/ShortTermProfit.rdlc';

    Caption = 'Short Term Profit';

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
        dataitem("Param. Short Term Profit"; "BET FN Parameter Short Tm Pft")
        {
            DataItemTableView = SORTING("Request ID");
            MaxIteration = 1;
            column(Processed_Parameter; "Param. Short Term Profit".Processed)
            {
            }
            column(ItemFilterText_Parameter; "Param. Short Term Profit"."Item Filter Text")
            {
            }
            column(BrandFilterText_Parameter; "Param. Short Term Profit"."Brand Filter Text")
            {
            }
            column(LocationFilterText_Parameter; "Param. Short Term Profit"."Location Filter Text")
            {
            }
            column(SeasonFilterText_Parameter; "Param. Short Term Profit"."Season Filter Text")
            {
            }
            column(ItemCategoryFilterText_Parameter; "Param. Short Term Profit"."Item Category Filter Text")
            {
            }
            column(MainWaregroupFilterText_Parameter; "Param. Short Term Profit"."Main Waregroup Filter Text")
            {
            }
            column(DivisionFilterText_Parameter; "Param. Short Term Profit"."Division Filter Text")
            {
            }
            column(VendorFilterText_Parameter; "Param. Short Term Profit"."Vendor Filter Text")
            {
            }
            dataitem("Results Short Term Profit"; "BET FN Results Short Term Pft")
            {
                DataItemTableView = SORTING("Rec ID");
                column(RecID_Results; "Results Short Term Profit"."Rec ID")
                {
                }
                column(RequestID_Results; "Results Short Term Profit"."Request ID")
                {
                }
                column(StartDate_Results; "Results Short Term Profit"."Start Date")
                {
                }
                column(EndDate_Results; "Results Short Term Profit"."End Date")
                {
                }
                column(TurnoverPercentage_G; TurnoverPercentage_G)
                {
                }
                column(Sale_RealizedAmountGross_Results; "Results Short Term Profit"."Sale Realized Amount Gross")
                {
                }
                column(Sale_CostAmount_Results; "Results Short Term Profit"."Sale Cost Amount")
                {
                }
                column(Sale_DiscAmountGrossDeducer_Results; "Results Short Term Profit"."Disc Amount Gross incl Deducer")
                {
                }
                column(Sale_DiscAmountGross_Results; "Results Short Term Profit"."Sale Disc Amount Gross")
                {
                }
                column(Sale_MarginSales_Results; "Results Short Term Profit"."Sale Margin Sales")
                {
                }
                column(Sale_GrossProfit_Results; "Results Short Term Profit"."Sale Gross Profit")
                {
                }
                column(Purchase_CostAmount_Results; "Results Short Term Profit"."Purch Cost Amount incl CrMemo")
                {
                }
                column(Purchase_MarginSales_Results; "Results Short Term Profit"."Purch Margin Sales incl CrMemo")
                {
                }
                column(Inventory_CostAmount_Results; "Results Short Term Profit"."Closing Inventory Cost Amount")
                {
                }
                column(Inventory_MarginSales_Results; "Results Short Term Profit"."Inventory Margin Sales")
                {
                }
                column(Order_AmountLCY_Results; "Results Short Term Profit"."Purch Order Amt LCY Outstand")
                {
                }
                column(Order_MarginSales_Results; "Results Short Term Profit"."Purch Order Margin Sales")
                {
                }
                column(KeyFigure_LUG_Results; "Results Short Term Profit"."Sales LUG")
                {
                }
                column(KeyFigure_SaleAverageCrossPrice_Results; "Results Short Term Profit"."Sale Average Gross Price")
                {
                }
                column(KeyFigure_SaleRateCostAmount_Results; "Results Short Term Profit"."Sale Rate Cost Amount")
                {
                }
                column(YearDescription_Results; "Results Short Term Profit"."Year Description")
                {
                }
                column(MonthDescription_Results; "Results Short Term Profit"."Month Description")
                {
                }
                column(PY_StartDate_Results; "Results Short Term Profit"."PY Start Date")
                {
                }
                column(PY_EndDate_Results; "Results Short Term Profit"."PY End Date")
                {
                }
                column(PY_Sale_RealizedAmountGross_Results; "Results Short Term Profit"."PY Sale Realized Amount Gross")
                {
                }
                column(PY_Sale_CostAmount_Results; "Results Short Term Profit"."PY Sale Cost Amount")
                {
                }
                column(PY_Sale_DiscAmountGrossDeducer_Results; "Results Short Term Profit"."PY Disc Amt Gross incl Deducer")
                {
                }
                column(PY_Sale_DiscAmountGross_Results; "Results Short Term Profit"."PY Sale Disc Amount Gross")
                {
                }
                column(PY_Sale_MarginSales_Results; "Results Short Term Profit"."PY Sale Margin Sales")
                {
                }
                column(PY_Sale_GrossProfit_Results; "Results Short Term Profit"."PY Sale Gross Profit")
                {
                }
                column(PY_Purchase_CostAmount_Results; "Results Short Term Profit"."PY Purch Cost Amt incl CrMemo")
                {
                }
                column(PY_Purchase_MarginSales_Results; "Results Short Term Profit"."PY Purch Marg Sls incl CrMemo")
                {
                }
                column(PY_Inventory_CostAmount_Results; "Results Short Term Profit"."PY Closing Inventory Cost Amt")
                {
                }
                column(PY_Inventory_MarginSales_Results; "Results Short Term Profit"."PY Inventory Margin Sales")
                {
                }
                column(PY_KeyFigure_LUG_Results; "Results Short Term Profit"."PY Sales LUG")
                {
                }
                column(PY_KeyFigure_SaleAverageCrossPrice_Results; "Results Short Term Profit"."PY Sale Average Gross Price")
                {
                }
                column(PY_KeyFigure_SaleRateCostAmount_Results; "Results Short Term Profit"."PY Sale Rate Cost Amount")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    TurnoverPercentage_G := 0;
                    if ("Sale Realized Amount Gross" <> 0) and ("PY Sale Realized Amount Gross" <> 0) then
                        TurnoverPercentage_G := (100 / "PY Sale Realized Amount Gross" * "Sale Realized Amount Gross") - 100
                    else begin
                        if ("Sale Realized Amount Gross" = 0) then
                            TurnoverPercentage_G := -100;
                        if ("PY Sale Realized Amount Gross" = 0) then
                            TurnoverPercentage_G := 100;
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    Reset();
                    SetRange("Request ID", ParamShortTermProfit_GT."Request ID");
                end;
            }

            trigger OnPreDataItem()
            begin
                Reset();
                SetRange("Request ID", ParamShortTermProfit_GT."Request ID");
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
                        ToolTip = 'Specifies the Start Date.';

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
                        ToolTip = 'Specifies the End Date.';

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
                        ToolTip = 'Specifies the Item Filter.';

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
                    field(Location; LocationFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Location';
                        ToolTip = 'Specifies the Location.';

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
                }
            }
        }

        actions
        {
        }

        trigger OnInit()
        begin
            Clear(OLAPManagement_GC);
            OLAPManagement_GC.SetInitDate(StartDate_G, EndDate_G);
        end;
    }

    labels
    {
        Actual_Lbl = 'Actual';
        ActuelPerc_Lbl = 'Actual (in %)';
        Average_Lbl = 'Avg.';
        AverageSalesPrice_Lbl = 'Avg. Sales Price';
        BrandFilter_Lbl = 'Brand Filter';
        CostOfSales_Lbl = 'Cost of Sales';
        Cumulative_Lbl = 'Cumulative';
        CumulativePerc_Lbl = 'Cumul. (in %)';
        Depreciation_Lbl = 'Depreciation';
        Discount_Lbl = 'Discount';
        DivisionFilter_Lbl = 'Division Filter';
        EvaluationPeriod_Lbl = 'Evaluation Period';
        GoodsReceipt_Lbl = 'Goods Receipt';
        GrossEarning_Lbl = 'Gross Earning';
        Inventory_Lbl = 'Inventory';
        InventoryTurnover_Lbl = 'Invt. Turno.';
        ItemFilter_Lbl = 'Item Filter';
        ItemCategoryFilter_Lbl = 'Item Category Filter';
        KeyFigure_Lbl = 'Key Figure';
        LocationFilter_Lbl = 'Location Filter';
        MainWaregroupFilter_Lbl = 'Main Waregroup Filter';
        Margin_Lbl = 'Margin';
        Month_Lbl = 'Month';
        MonthPerc_Lbl = 'Month (in %)';
        NetValue_Lbl = 'Net Value';
        Of_Lbl = 'of';
        Order_Lbl = 'Order';
        Page_Lbl = 'Page';
        PrevYear_Lbl = 'Previous Year';
        PrevYearPerc_Lbl = 'Prev. Year (in %)';
        RealizedMargin_Lbl = 'real. Margin';
        Sales_Lbl = 'Sales';
        SalesQuote_Lbl = 'Sales Quote';
        SeasonFilter_Lbl = 'Season Filter';
        ToPrevYear_Lbl = 'to Prev. Year';
        Turnover_Lbl = 'Turnover';
        VendorFilter_Lbl = 'Vendor Filter';
    }

    trigger OnPostReport()
    begin
        ResultsShortTermProfit_GT.SetRange("Request ID", ParamShortTermProfit_GT."Request ID");
        ResultsShortTermProfit_GT.DeleteAll();
    end;

    trigger OnPreReport()
    var
        CompanyTxt: Label 'Company';
        KerTxt: Label 'KER';
        ObjectIdTxt: Label '5407613';
    begin
        RequestID_G := 0;
        ReportName_G := KerTxt;
        CompanyName_G := StrSubstNo('%1: %2', CompanyTxt, CompanyName());
        ServerName_G := StrSubstNo('%1', WorkDate());
        ObjectID_G := ObjectIdTxt;

        //Setuptabelle auf Pflichtfelder prüfen
        OLAPSetup_GT.Get();
        OLAPSetup_GT.TestField("OLEDB User");
        OLAPSetup_GT.TestField("OLEDB PW");
        OLAPSetup_GT.TestField("Connection Timeout");
        OLAPSetup_GT.TestField("Command Timeout");

        //Steuerzeichen zum Ersetzen der Hochkommas
        Apostrophe_G := 39;

        //neuen Datensatz in Parametertabelle anlegen
        ParamShortTermProfit_GT.Reset();
        ParamShortTermProfit_GT.LockTable();
        if ParamShortTermProfit_GT.FindLast() then
            RequestID_G := ParamShortTermProfit_GT."Request ID";
        RequestID_G := RequestID_G + 1;

        ParamShortTermProfit_GT.Init();
        ParamShortTermProfit_GT."Request ID" := RequestID_G;
        ParamShortTermProfit_GT."List ID" := ListID_G;
        ParamShortTermProfit_GT."Start Date" := StartDate_G;
        ParamShortTermProfit_GT."End Date" := EndDate_G;
        ParamShortTermProfit_GT."Brand Filter Text" := DelChr(BrandFilterText_G, '=', Format(Apostrophe_G));
        ParamShortTermProfit_GT."Division Filter Text" := DelChr(DivisionFilterText_G, '=', Format(Apostrophe_G));
        ParamShortTermProfit_GT."Item Filter Text" := DelChr(ItemFilterText_G, '=', Format(Apostrophe_G));
        ParamShortTermProfit_GT."Item Category Filter Text" := DelChr(ItemCategoryFilterText_G, '=', Format(Apostrophe_G));
        ParamShortTermProfit_GT."Location Filter Text" := DelChr(LocationFilterText_G, '=', Format(Apostrophe_G));
        ParamShortTermProfit_GT."Main Waregroup Filter Text" := DelChr(MainWaregroupFilterText_G, '=', Format(Apostrophe_G));
        ParamShortTermProfit_GT."Season Filter Text" := DelChr(SeasonFilterText_G, '=', Format(Apostrophe_G));
        ParamShortTermProfit_GT."Vendor Filter Text" := DelChr(VendorFilterText_G, '=', Format(Apostrophe_G));
        ParamShortTermProfit_GT.Insert();

        //Trigger ansteuern
        ParamShortTermProfit_GT.Processed := true;
        ParamShortTermProfit_GT.Modify();
    end;

    var
        OLAPSetup_GT: Record "BET FN OLAP Setup";
        ParamShortTermProfit_GT: Record "BET FN Parameter Short Tm Pft";
        ResultsShortTermProfit_GT: Record "BET FN Results Short Term Pft";
        OLAPManagement_GC: Codeunit "BET FN OLAP Mgt";
        Apostrophe_G: Char;
        EndDate_G: Date;
        StartDate_G: Date;
        ListID_G: Integer;
        ReportName_G: Text;
        ServerName_G: Text;
        CompanyName_G: Text;
        BrandFilterText_G: Text[1024];
        DivisionFilterText_G: Text[1024];
        ItemFilterText_G: Text[1024];
        ItemCategoryFilterText_G: Text[1024];
        LocationFilterText_G: Text[1024];
        MainWaregroupFilterText_G: Text[1024];
        SeasonFilterText_G: Text[1024];
        VendorFilterText_G: Text[1024];
        RequestID_G: Integer;
        ObjectID_G: Text;
        TurnoverPercentage_G: Decimal;

    [Scope('OnPrem')]
    procedure SetListID(ListID_P: Integer)
    begin
        ListID_G := ListID_P;
    end;
}

