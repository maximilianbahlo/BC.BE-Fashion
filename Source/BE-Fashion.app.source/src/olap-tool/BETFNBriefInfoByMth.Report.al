/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
report 5407609 "BET FN Brief Info By Mth"
{
    // FN CLI 15.10.15 ReportID wird in Textkonstante Text003_G angegeben!!!
    // FN CLI 18.01.15 RDLC-Layout angepasst
    // FN CLI 19.01.16 Umstellung auf SQL-Verbindung mit ODBC
    // FN CLI 20.01.16 Ausführungsmodus geändert

    ApplicationArea = All;
    UsageCategory = Lists;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/BriefInfobyMonth.rdlc';

    Caption = 'Brief Info by Months';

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
        dataitem("Param. Brief Info by Month"; "BET FN Param Brf Info By Mth")
        {
            DataItemTableView = SORTING("Request ID");
            column(RequestID_Parameter; "Param. Brief Info by Month"."Request ID")
            {
            }
            column(StartDate_Parameter; "Param. Brief Info by Month"."Start Date")
            {
            }
            column(EndDate_Parameter; "Param. Brief Info by Month"."End Date")
            {
            }
            column(ItemFilterText_Parameter; "Param. Brief Info by Month"."Item Filter Text")
            {
            }
            column(BrandFilterText_Parameter; "Param. Brief Info by Month"."Brand Filter Text")
            {
            }
            column(LocationFilterText_Parameter; "Param. Brief Info by Month"."Location Filter Text")
            {
            }
            column(SeasonFilterText_Parameter; "Param. Brief Info by Month"."Season Filter Text")
            {
            }
            column(ItemCategoryFilterText_Parameter; "Param. Brief Info by Month"."Item Category Filter Text")
            {
            }
            column(MainWaregroupFilterText_Parameter; "Param. Brief Info by Month"."Main Waregroup Filter Text")
            {
            }
            column(DivisionFilterText_Parameter; "Param. Brief Info by Month"."Division Filter Text")
            {
            }
            column(VendorFilterText_Parameter; "Param. Brief Info by Month"."Vendor Filter Text")
            {
            }
            dataitem("Results Brief Info by Month"; "BET FN Results Brf Info By Mth")
            {
                DataItemLink = "Request ID" = FIELD("Request ID");
                DataItemTableView = SORTING("Rec ID");
                column(RecID_Results; "Results Brief Info by Month"."Rec ID")
                {
                }
                column(RequestID_Results; "Results Brief Info by Month"."Request ID")
                {
                }
                column(StartDate_Results; "Results Brief Info by Month"."Start Date")
                {
                }
                column(EndDate_Results; "Results Brief Info by Month"."End Date")
                {
                }
                column(Sale_Quantity_Results; "Results Brief Info by Month"."Sale Quantity")
                {
                }
                column(Sale_CostAmount_Results; "Results Brief Info by Month"."Sale Cost Amount")
                {
                }
                column(Sale_RealizedAmountGross_Results; "Results Brief Info by Month"."Sale Realized Amount Gross")
                {
                }
                column(Sale_MarginSales_Results; "Results Brief Info by Month"."Sale Margin Sales")
                {
                }
                column(Sale_QuantityLP_Results; "Results Brief Info by Month"."Sale Quantity %LP")
                {
                }
                column(Sale_GrossAmountLP_Results; "Results Brief Info by Month"."Sale Gross Amount %LP")
                {
                }
                column(Purch_Quantity_Results; "Results Brief Info by Month"."Purch Quantity incl CrMemo")
                {
                }
                column(Purch_CostAmount_Results; "Results Brief Info by Month"."Purch Cost Amount incl CrMemo")
                {
                }
                column(Purch_SaleAmount_Results; "Results Brief Info by Month"."Purch Sale Amount incl CrMemo")
                {
                }
                column(Purch_MarginSales_Results; "Results Brief Info by Month"."Purch Margin Sales incl CrMemo")
                {
                }
                column(Purch_CostAmountLP_Results; "Results Brief Info by Month"."Purch Cost Amt %LP incl CrMemo")
                {
                }
                column(Inventory_Quantity_Results; "Results Brief Info by Month"."Closing Inventory Quantity")
                {
                }
                column(Inventory_CostAmount_Results; "Results Brief Info by Month"."Closing Inventory Cost Amount")
                {
                }
                column(Inventory_SaleAmount_Results; "Results Brief Info by Month"."Closing Inventory Sale Amount")
                {
                }
                column(Inventory_MarginSales_Results; "Results Brief Info by Month"."Inventory Margin Sales")
                {
                }
                column(Inventory_SaleAmountLP_Results; "Results Brief Info by Month"."Closing Inv Sale Amount %LP")
                {
                }
                column(Disc_AmountGross_Results; "Results Brief Info by Month"."Disc Amount Gross incl Deducer")
                {
                }
                column(Disc_DeducerAmount_Results; "Results Brief Info by Month"."Deducer Amount Expected Rate")
                {
                }
                column(Disc_SaleDiscAmountGrossRate_Results; "Results Brief Info by Month"."Sale Disc Amount Gross Rate")
                {
                }
                column(ProfitRatio_SaleGrossProfit_Results; "Results Brief Info by Month"."Sale Gross Profit")
                {
                }
                column(ProfitRatio_SaleGrossProfitLP_Results; "Results Brief Info by Month"."Sale Gross Profit %LP")
                {
                }
                column(ProfitRatio_SaleRateCostAmount_Results; "Results Brief Info by Month"."Sale Rate Cost Amount")
                {
                }
                column(ProfitRatio_LUG_Results; "Results Brief Info by Month".LUG)
                {
                }
                column(PY_StartDate_Results; "Results Brief Info by Month"."PY Start Date")
                {
                }
                column(PY_EndDate_Results; "Results Brief Info by Month"."PY End Date")
                {
                }
                column(PY_Sale_Quantity_Results; "Results Brief Info by Month"."PY Sale Quantity")
                {
                }
                column(PY_Sale_CostAmount_Results; "Results Brief Info by Month"."PY Sale Cost Amount")
                {
                }
                column(PY_Sale_RealizedAmountGross_Results; "Results Brief Info by Month"."PY Sale Realized Amount Gross")
                {
                }
                column(PY_Sale_MarginSales_Results; "Results Brief Info by Month"."PY Sale Margin Sales")
                {
                }
                column(PY_Purch_Quantity_Results; "Results Brief Info by Month"."PY Purch Quantity incl CrMemo")
                {
                }
                column(PY_Purch_CostAmount_Results; "Results Brief Info by Month"."PY Purch Cost Amt incl CrMemo")
                {
                }
                column(PY_Purch_SaleAmount_Results; "Results Brief Info by Month"."PY Purch Sale Amt incl CrMemo")
                {
                }
                column(PY_Purch_MarginSales_Results; "Results Brief Info by Month"."PY Purch Marg Sls incl CrMemo")
                {
                }
                column(PY_Inventory_Quantity_Results; "Results Brief Info by Month"."PY Closing Inventory Quantity")
                {
                }
                column(PY_Inventory_CostAmount_Results; "Results Brief Info by Month"."PY Closing Inventory Cost Amt")
                {
                }
                column(PY_Inventory_SaleAmount_Results; "Results Brief Info by Month"."PY Closing Inventory Sale Amt")
                {
                }
                column(PY_Inventory_MarginSales_Results; "Results Brief Info by Month"."PY Inventory Margin Sales")
                {
                }
                column(PY_Disc_AmountGross_Results; "Results Brief Info by Month"."PY Disc Amt Gross incl Deducer")
                {
                }
                column(PY_Disc_DeducerAmount_Results; "Results Brief Info by Month"."PY Deducer Amt Expected Rate")
                {
                }
                column(PY_Disc_SaleDiscAmountGrossRate_Results; "Results Brief Info by Month"."PY Sale Disc Amount Gross Rate")
                {
                }
                column(PY_ProfitRatio_SaleGrossProfit_Results; "Results Brief Info by Month"."PY Sale Gross Profit")
                {
                }
                column(PY_ProfitRatio_SaleRateCostAmount_Results; "Results Brief Info by Month"."PY Sale Rate Cost Amount")
                {
                }
                column(PY_ProfitRatio_LUG_Results; "Results Brief Info by Month"."PY LUG")
                {
                }

                trigger OnPreDataItem()
                begin
                    Reset();
                    SetRange("Request ID", ParamBriefInfoByMonth_GT."Request ID");
                end;
            }

            trigger OnPreDataItem()
            begin
                Reset();
                SetRange("Request ID", ParamBriefInfoByMonth_GT."Request ID");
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
                        ToolTip = 'From.';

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
                        ToolTip = 'To.';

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
                    field(Brand; BrandFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Brand';
                        ToolTip = 'Specifies the Brand.';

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
                        ToolTip = 'Specifies the Division.';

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
                    field(Item; ItemFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Item';
                        ToolTip = 'Specifies the Item.';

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
                    field("Item Category"; ItemCategoryFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Item Category';
                        ToolTip = 'Specifies the Item Category.';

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
                    field("Main Waregroup"; MainWaregroupFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Main Waregroup';
                        ToolTip = 'Specifies the Main Waregroup.';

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
                        ToolTip = 'Specifies the Season.';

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
                        ToolTip = 'Specifies the Vendor.';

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
        BrandFilterText_Lbl = 'Brand Filter';
        Cumulative_Lbl = 'cum.';
        DepreciationDiscount_Lbl = 'Depreciation/Disc.';
        DepreciationRateGrossVale_Lbl = 'Deprec. % Gross Value';
        DiscountRateGrossValue_Lbl = 'Disc. % Gross Value';
        DivisionFilterText_Lbl = 'Division Filter';
        EvaluationPeriod_Lbl = 'Evaluation Period';
        GoodsReceipt_Lbl = 'Goods Receipt';
        GrossEarning_Lbl = 'Gross Earning';
        GrossEarningRatePrevYear_Lbl = 'Gross Earn. % Prev. Year';
        GrossValue_Lbl = 'Gross Earn. Value';
        GrossValueRatePrevYear_Lbl = 'Gross Value % Prev. Year';
        Inventory_Lbl = 'Inventory';
        InventoryTurnover_Lbl = 'Invt. Turno.';
        ItemFilterText_Lbl = 'Item Filter';
        ItemCategoryFilterText_Lbl = 'Item Category Filter';
        LocationFilterText_Lbl = 'Location Filter';
        MainWaregroupFilterText_Lbl = 'Main Waregroup Filter';
        Margin_Lbl = 'Margin';
        Month_Lbl = 'Month';
        NetValue_Lbl = 'Net Value';
        NetValueRatePrevYear_Lbl = 'Net Value  % Prev. Year';
        Of_Lbl = 'of';
        Page_Lbl = 'Page';
        PrevYear_Lbl = 'Prev. Year';
        ProfitRatio_Lbl = 'Profit Ratio';
        Quantity_Lbl = 'Quantity';
        QuantityRatePrevYear_Lbl = 'Qty. % Prev. Year';
        SalesQuote_Lbl = 'Sales Quote';
        SeasonFilterText_Lbl = 'Season Filter';
        Turnover_Lbl = 'Turnover';
        Value_Lbl = 'Value';
        VendorFilterText_Lbl = 'Vendor Filter';
    }

    trigger OnPostReport()
    begin
        ResultsBriefInfoByMonth_GT.SetRange("Request ID", ParamBriefInfoByMonth_GT."Request ID");
        ResultsBriefInfoByMonth_GT.DeleteAll();
    end;

    trigger OnPreReport()
    var
        CompanyLbl: Label 'Company';
        ShortAnalysisMonthLbl: Label 'Short Analysis by Months';
        ObjectIdLbl: Label '5407609';
    begin
        RequestID_G := 0;
        ReportName_G := ShortAnalysisMonthLbl;
        CompanyName_G := StrSubstNo('%1: %2', CompanyLbl, CompanyName());
        ServerName_G := StrSubstNo('%1', WorkDate());
        ObjectID_G := ObjectIdLbl;

        //Setuptabelle auf Pflichtfelder prüfen
        OLAPSetup_GT.Get();
        OLAPSetup_GT.TestField("OLEDB User");
        OLAPSetup_GT.TestField("OLEDB PW");
        OLAPSetup_GT.TestField("Connection Timeout");
        OLAPSetup_GT.TestField("Command Timeout");

        //Steuerzeichen zum Ersetzen der Hochkommas
        Apostrophe_G := 39;

        //neuen Datensatz in Parametertabelle anlegen
        ParamBriefInfoByMonth_GT.Reset();
        ParamBriefInfoByMonth_GT.LockTable();
        if ParamBriefInfoByMonth_GT.FindLast() then
            RequestID_G := ParamBriefInfoByMonth_GT."Request ID";
        RequestID_G := RequestID_G + 1;

        ParamBriefInfoByMonth_GT.Init();
        ParamBriefInfoByMonth_GT."Request ID" := RequestID_G;
        ParamBriefInfoByMonth_GT."List ID" := 1;
        ParamBriefInfoByMonth_GT."Start Date" := StartDate_G;
        ParamBriefInfoByMonth_GT."End Date" := EndDate_G;
        ParamBriefInfoByMonth_GT."Brand Filter Text" := DelChr(BrandFilterText_G, '=', Format(Apostrophe_G));
        ParamBriefInfoByMonth_GT."Division Filter Text" := DelChr(DivisionFilterText_G, '=', Format(Apostrophe_G));
        ParamBriefInfoByMonth_GT."Item Filter Text" := DelChr(ItemFilterText_G, '=', Format(Apostrophe_G));
        ParamBriefInfoByMonth_GT."Item Category Filter Text" := DelChr(ItemCategoryFilterText_G, '=', Format(Apostrophe_G));
        ParamBriefInfoByMonth_GT."Location Filter Text" := DelChr(LocationFilterText_G, '=', Format(Apostrophe_G));
        ParamBriefInfoByMonth_GT."Main Waregroup Filter Text" := DelChr(MainWaregroupFilterText_G, '=', Format(Apostrophe_G));
        ParamBriefInfoByMonth_GT."Season Filter Text" := DelChr(SeasonFilterText_G, '=', Format(Apostrophe_G));
        ParamBriefInfoByMonth_GT."Vendor Filter Text" := DelChr(VendorFilterText_G, '=', Format(Apostrophe_G));
        ParamBriefInfoByMonth_GT.Insert();

        ////Ergebnistabelle anlegen
        OLAPManagement_GC.CreateAnalysisMonthResultTable(ResultsBriefInfoByMonth_GT, ParamBriefInfoByMonth_GT);

        //Trigger ansteuern
        ParamBriefInfoByMonth_GT.Processed := true;
        ParamBriefInfoByMonth_GT.Modify();
    end;

    var
        ResultsBriefInfoByMonth_GT: Record "BET FN Results Brf Info By Mth";
        ParamBriefInfoByMonth_GT: Record "BET FN Param Brf Info By Mth";
        OLAPSetup_GT: Record "BET FN OLAP Setup";
        OLAPManagement_GC: Codeunit "BET FN OLAP Mgt";
        Apostrophe_G: Char;
        EndDate_G: Date;
        StartDate_G: Date;
        ListID_G: Integer;
        RequestID_G: Integer;
        BrandFilterText_G: Text[1024];
        DivisionFilterText_G: Text[1024];
        ItemFilterText_G: Text[1024];
        ItemCategoryFilterText_G: Text[1024];
        LocationFilterText_G: Text[1024];
        MainWaregroupFilterText_G: Text[1024];
        SeasonFilterText_G: Text[1024];
        VendorFilterText_G: Text[1024];
        ReportName_G: Text;
        ServerName_G: Text;
        CompanyName_G: Text;
        ObjectID_G: Text;

    [Scope('OnPrem')]
    procedure SetListID(ListID_P: Integer)
    begin
        ListID_G := ListID_P;
    end;
}

