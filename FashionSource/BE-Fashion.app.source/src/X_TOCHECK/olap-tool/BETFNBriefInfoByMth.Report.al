/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
report 5407609 "BET FN Brief Info By Mth"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';

    ApplicationArea = All;
    UsageCategory = None;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/BriefInfobyMonth.rdlc';

    Caption = 'Brief Info by Months';
    Extensible = true;
    Permissions = tabledata "BET FN OLAP Setup" = r,
        tabledata "BET FN Param Brf Info By Mth" = rmi,
        tabledata "BET FN Results Brf Info By Mth" = d;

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
        dataitem("Param. Brief Info by Month"; "BET FN Param Brf Info By Mth")
        {
            DataItemTableView = sorting("Request ID");
            column(RequestIDarameter; "Param. Brief Info by Month"."Request ID")
            {
            }
            column(StartDatearameter; "Param. Brief Info by Month"."Start Date")
            {
            }
            column(EndDatearameter; "Param. Brief Info by Month"."End Date")
            {
            }
            column(ItemFilterTextarameter; "Param. Brief Info by Month"."Item Filter Text")
            {
            }
            column(BrandFilterTextarameter; "Param. Brief Info by Month"."Brand Filter Text")
            {
            }
            column(LocationFilterTextarameter; "Param. Brief Info by Month"."Location Filter Text")
            {
            }
            column(SeasonFilterTextarameter; "Param. Brief Info by Month"."Season Filter Text")
            {
            }
            column(ItemCategoryFilterTextarameter; "Param. Brief Info by Month"."Item Category Filter Text")
            {
            }
            column(MainWaregroupFilterTextarameter; "Param. Brief Info by Month"."Main Waregroup Filter Text")
            {
            }
            column(DivisionFilterTextarameter; "Param. Brief Info by Month"."Division Filter Text")
            {
            }
            column(VendorFilterTextarameter; "Param. Brief Info by Month"."Vendor Filter Text")
            {
            }
            dataitem("Results Brief Info by Month"; "BET FN Results Brf Info By Mth")
            {
                DataItemLink = "Request ID" = field("Request ID");
                DataItemTableView = sorting("Rec ID");
                column(RecIDResults; "Results Brief Info by Month"."Rec ID")
                {
                }
                column(RequestIDResults; "Results Brief Info by Month"."Request ID")
                {
                }
                column(StartDateResults; "Results Brief Info by Month"."Start Date")
                {
                }
                column(EndDateResults; "Results Brief Info by Month"."End Date")
                {
                }
                column(SaleQuantityResults; "Results Brief Info by Month"."Sale Quantity")
                {
                }
                column(SaleCostAmountResults; "Results Brief Info by Month"."Sale Cost Amount")
                {
                }
                column(SaleRealizedAmountGrossResults; "Results Brief Info by Month"."Sale Realized Amount Gross")
                {
                }
                column(SaleMarginSalesResults; "Results Brief Info by Month"."Sale Margin Sales")
                {
                }
                column(SaleQuantityLPResults; "Results Brief Info by Month"."Sale Quantity %LP")
                {
                }
                column(SalerossAmountLPResults; "Results Brief Info by Month"."Sale Gross Amount %LP")
                {
                }
                column(PurchQuantityResults; "Results Brief Info by Month"."Purch Quantity incl CrMemo")
                {
                }
                column(PurchCostAmountResults; "Results Brief Info by Month"."Purch Cost Amount incl CrMemo")
                {
                }
                column(PurchSaleAmountResults; "Results Brief Info by Month"."Purch Sale Amount incl CrMemo")
                {
                }
                column(PurchMarginSalesResults; "Results Brief Info by Month"."Purch Margin Sales incl CrMemo")
                {
                }
                column(PurchCostAmountLPResults; "Results Brief Info by Month"."Purch Cost Amt %LP incl CrMemo")
                {
                }
                column(InventoryQuantityResults; "Results Brief Info by Month"."Closing Inventory Quantity")
                {
                }
                column(InventoryCostAmountResults; "Results Brief Info by Month"."Closing Inventory Cost Amount")
                {
                }
                column(InventorySaleAmountResults; "Results Brief Info by Month"."Closing Inventory Sale Amount")
                {
                }
                column(InventoryMarginSalesResults; "Results Brief Info by Month"."Inventory Margin Sales")
                {
                }
                column(InventorySaleAmountLPResults; "Results Brief Info by Month"."Closing Inv Sale Amount %LP")
                {
                }
                column(DiscAmountGrossResults; "Results Brief Info by Month"."Disc Amount Gross incl Deducer")
                {
                }
                column(DiscDeducerAmountResults; "Results Brief Info by Month"."Deducer Amount Expected Rate")
                {
                }
                column(DiscSaleDiscAmountGrossRateResults; "Results Brief Info by Month"."Sale Disc Amount Gross Rate")
                {
                }
                column(ProfitRatioSaleGrossProfitResults; "Results Brief Info by Month"."Sale Gross Profit")
                {
                }
                column(ProfitRatioSaleGrossProfitLPResults; "Results Brief Info by Month"."Sale Gross Profit %LP")
                {
                }
                column(ProfitRatioSaleRateCostAmountResults; "Results Brief Info by Month"."Sale Rate Cost Amount")
                {
                }
                column(ProfitRatioLUGResults; "Results Brief Info by Month".LUG)
                {
                }
                column(PYStartDateResults; "Results Brief Info by Month"."PY Start Date")
                {
                }
                column(PYEndDateResults; "Results Brief Info by Month"."PY End Date")
                {
                }
                column(PYSaleQuantityResults; "Results Brief Info by Month"."PY Sale Quantity")
                {
                }
                column(PYSaleCostAmountResults; "Results Brief Info by Month"."PY Sale Cost Amount")
                {
                }
                column(PYSaleRealizedAmountGrossResults; "Results Brief Info by Month"."PY Sale Realized Amount Gross")
                {
                }
                column(PYSaleMarginSalesResults; "Results Brief Info by Month"."PY Sale Margin Sales")
                {
                }
                column(PYurchQuantityResults; "Results Brief Info by Month"."PY Purch Quantity incl CrMemo")
                {
                }
                column(PYurchCostAmountResults; "Results Brief Info by Month"."PY Purch Cost Amt incl CrMemo")
                {
                }
                column(PYurchSaleAmountResults; "Results Brief Info by Month"."PY Purch Sale Amt incl CrMemo")
                {
                }
                column(PYurchMarginSalesResults; "Results Brief Info by Month"."PY Purch Marg Sls incl CrMemo")
                {
                }
                column(PYInventoryQuantityResults; "Results Brief Info by Month"."PY Closing Inventory Quantity")
                {
                }
                column(PYInventoryCostAmountResults; "Results Brief Info by Month"."PY Closing Inventory Cost Amt")
                {
                }
                column(PYInventorySaleAmountResults; "Results Brief Info by Month"."PY Closing Inventory Sale Amt")
                {
                }
                column(PYInventoryMarginSalesResults; "Results Brief Info by Month"."PY Inventory Margin Sales")
                {
                }
                column(PYDiscAmountGrossResults; "Results Brief Info by Month"."PY Disc Amt Gross incl Deducer")
                {
                }
                column(PYDiscDeducerAmountResults; "Results Brief Info by Month"."PY Deducer Amt Expected Rate")
                {
                }
                column(PYDiscSaleDiscAmountGrossRateResults; "Results Brief Info by Month"."PY Sale Disc Amount Gross Rate")
                {
                }
                column(PYrofitRatioSaleGrossProfitResults; "Results Brief Info by Month"."PY Sale Gross Profit")
                {
                }
                column(PYrofitRatioSaleRateCostAmountResults; "Results Brief Info by Month"."PY Sale Rate Cost Amount")
                {
                }
                column(PYrofitRatioLUGResults; "Results Brief Info by Month"."PY LUG")
                {
                }

                trigger OnPreDataItem()
                begin
                    Reset();
                    SetRange("Request ID", BETFNParamBrfInfoByMth."Request ID");
                end;
            }

            trigger OnPreDataItem()
            begin
                Reset();
                SetRange("Request ID", BETFNParamBrfInfoByMth."Request ID");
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
        BrandFilterTextLbl = 'Brand Filter';
        CumulativeLbl = 'cum.';
        DepreciationDiscountLbl = 'Depreciation/Disc.';
        DepreciationRateGrossValeLbl = 'Deprec. % Gross Value';
        DiscountRateGrossValueLbl = 'Disc. % Gross Value';
        DivisionFilterTextLbl = 'Division Filter';
        EvaluationPeriodLbl = 'Evaluation Period';
        GoodsReceiptLbl = 'Goods Receipt';
        GrossEarningLbl = 'Gross Earning';
        GrossEarningRatePrevYearLbl = 'Gross Earn. % Prev. Year';
        GrossValueLbl = 'Gross Earn. Value';
        GrossValueRatePrevYearLbl = 'Gross Value % Prev. Year';
        InventoryLbl = 'Inventory';
        InventoryTurnoverLbl = 'Invt. Turno.';
        ItemFilterTextLbl = 'Item Filter';
        ItemCategoryFilterTextLbl = 'Item Category Filter';
        LocationFilterTextLbl = 'Location Filter';
        MainWaregroupFilterTextLbl = 'Main Waregroup Filter';
        MarginLbl = 'Margin';
        MonthLbl = 'Month';
        NetValueLbl = 'Net Value';
        NetValueRatePrevYearLbl = 'Net Value  % Prev. Year';
        OfLbl = 'of';
        PageLbl = 'Page';
        PrevYearLbl = 'Prev. Year';
        ProfitRatioLbl = 'Profit Ratio';
        QuantityLbl = 'Quantity';
        QuantityRatePrevYearLbl = 'Qty. % Prev. Year';
        SalesQuoteLbl = 'Sales Quote';
        SeasonFilterTextLbl = 'Season Filter';
        TurnoverLbl = 'Turnover';
        ValueLbl = 'Value';
        VendorFilterTextLbl = 'Vendor Filter';
    }

    trigger OnPostReport()
    begin
        BETFNResultsBrfInfoByMth.SetRange("Request ID", BETFNParamBrfInfoByMth."Request ID");
        BETFNResultsBrfInfoByMth.DeleteAll();
    end;

    trigger OnPreReport()
    var
        CompanyLbl: Label 'Company';
        ShortAnalysisMonthLbl: Label 'Short Analysis by Months';
    begin
        RequestID := 0;
        ReportName := ShortAnalysisMonthLbl;
        CompanyName := StrSubstNo('%1: %2', CompanyLbl, CompanyName());
        ServerName := StrSubstNo('%1', WorkDate());
        ObjectID := Format(Report::"BET FN Brief Info By Mth");

        //Setuptabelle auf Pflichtfelder prüfen
        BETFNOLAPSetup.Get();
        BETFNOLAPSetup.TestField("OLEDB User");
        BETFNOLAPSetup.TestField("OLEDB PW");
        BETFNOLAPSetup.TestField("Connection Timeout");
        BETFNOLAPSetup.TestField("Command Timeout");

        //Steuerzeichen zum Ersetzen der Hochkommas
        Apostrophe := 39;

        //neuen Datensatz in Parametertabelle anlegen
        BETFNParamBrfInfoByMth.Reset();
        BETFNParamBrfInfoByMth.ReadIsolation := BETFNParamBrfInfoByMth.ReadIsolation::UpdLock;

        if BETFNParamBrfInfoByMth.FindLast() then
            RequestID := BETFNParamBrfInfoByMth."Request ID";

        RequestID := RequestID + 1;

        BETFNParamBrfInfoByMth.Init();
        BETFNParamBrfInfoByMth."Request ID" := RequestID;
        BETFNParamBrfInfoByMth."List ID" := 1;
        BETFNParamBrfInfoByMth."Start Date" := StartDate;
        BETFNParamBrfInfoByMth."End Date" := EndDate;
        BETFNParamBrfInfoByMth."Brand Filter Text" := DelChr(BrandFilterText, '=', Format(Apostrophe));
        BETFNParamBrfInfoByMth."Division Filter Text" := DelChr(DivisionFilterText, '=', Format(Apostrophe));
        BETFNParamBrfInfoByMth."Item Filter Text" := DelChr(ItemFilterText, '=', Format(Apostrophe));
        BETFNParamBrfInfoByMth."Item Category Filter Text" := DelChr(ItemCategoryFilterText, '=', Format(Apostrophe));
        BETFNParamBrfInfoByMth."Location Filter Text" := DelChr(LocationFilterText, '=', Format(Apostrophe));
        BETFNParamBrfInfoByMth."Main Waregroup Filter Text" := DelChr(MainWaregroupFilterText, '=', Format(Apostrophe));
        BETFNParamBrfInfoByMth."Season Filter Text" := DelChr(SeasonFilterText, '=', Format(Apostrophe));
        BETFNParamBrfInfoByMth."Vendor Filter Text" := DelChr(VendorFilterText, '=', Format(Apostrophe));
        BETFNParamBrfInfoByMth.Insert();

        ////Ergebnistabelle anlegen
        BETFNOLAPMgt.CreateAnalysisMonthResultTable(BETFNResultsBrfInfoByMth, BETFNParamBrfInfoByMth);

        //Trigger ansteuern
        BETFNParamBrfInfoByMth.Processed := true;
        BETFNParamBrfInfoByMth.Modify();
    end;

    var
        BETFNOLAPSetup: Record "BET FN OLAP Setup";
        BETFNParamBrfInfoByMth: Record "BET FN Param Brf Info By Mth";
        BETFNResultsBrfInfoByMth: Record "BET FN Results Brf Info By Mth";
        BETFNOLAPMgt: Codeunit "BET FN OLAP Mgt";
        Apostrophe: Char;
        EndDate: Date;
        StartDate: Date;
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

