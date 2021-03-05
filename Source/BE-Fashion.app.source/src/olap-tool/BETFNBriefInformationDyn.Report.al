/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
report 5407612 "BET FN Brief Information Dyn"
{
    // FN CLI 18.01.15 Anpassung RDLC-Layout
    // FN CLI 20.01.16 Umstellung auf SQL-Verbindung mit ODBC
    // FN CLI 26.01.16 Detailfilter geändert
    // FN CLI 27.01.16 Fkt. CheckDetailGroupingFilter eingefügt

    ApplicationArea = All;
    UsageCategory = Lists;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/BriefInfoDynamic.rdlc';

    Caption = 'Dynamic Brief Info';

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
        dataitem("Param. Brief Info Dynamic"; "BET FN Parameter Brf Info Dyn")
        {
            DataItemTableView = SORTING("Request ID");
            column(ShowQuota_G; ShowQuota_G)
            {
            }
            column(ShowPrevYear_G; ShowPrevYear_G)
            {
            }
            column(ShowQuotaPrevYear_G; ShowQuotaPrevYear_G)
            {
            }
            column(StartDate_Parameter; "Param. Brief Info Dynamic"."Start Date")
            {
            }
            column(EndDate_Parameter; "Param. Brief Info Dynamic"."End Date")
            {
            }
            column(ShowPreviousYear_Parameter; "Param. Brief Info Dynamic"."Show Previous Year")
            {
            }
            column(ShowQuota_Parameter; "Param. Brief Info Dynamic"."Show Quota")
            {
            }
            column(ShowQuotaPrevYear_Parameter; "Param. Brief Info Dynamic"."Show Quota Prev. Year")
            {
            }
            column(Detail_Parameter; Detail_G)
            {
                OptionCaption = '(nothing),Vendor,Location,Item Category,Main Waregroup,Brand,Season';
                OptionMembers = "(nothing)",Vendor,Location,"Item Category","Main Waregroup",Brand,Season;
            }
            column(DetailFilter_Parameter; "Param. Brief Info Dynamic"."Detail Filter")
            {
            }
            column(Filter1_Parameter; Filter1_G)
            {
                OptionCaption = '(nothing),Vendor,Location,Item Category,Main Waregroup,Brand,Season';
                OptionMembers = "(nothing)",Vendor,Location,"Item Category","Main Waregroup",Brand,Season;
            }
            column(FilterSelection1_Parameter; "Param. Brief Info Dynamic"."Filter Selection 1")
            {
            }
            column(Filter2_Parameter; Filter2_G)
            {
                OptionCaption = '(nothing),Vendor,Location,Item Category,Main Waregroup,Brand,Season';
                OptionMembers = "(nothing)",Vendor,Location,"Item Category","Main Waregroup",Brand,Season;
            }
            column(FilterSelection2_Parameter; "Param. Brief Info Dynamic"."Filter Selection 2")
            {
            }
            column(Grouping_Parameter; Grouping_G)
            {
                OptionCaption = '(nothing),Vendor,Location,Item Category,Main Waregroup,Brand,Season';
                OptionMembers = "(nothing)",Vendor,Location,"Item Category","Main Waregroup",Brand,Season;
            }
            column(GroupingFilter_Parameter; "Param. Brief Info Dynamic"."Grouping Filter")
            {
            }
            column(DetailID_Parameter; DetailID_G)
            {
            }
            column(GroupingID_Parameter; GroupingID_G)
            {
            }
            dataitem("Results Brief Info Dynamic"; "BET FN Results Brief Info Dyn")
            {
                DataItemLink = "Request ID" = FIELD("Request ID");
                DataItemTableView = SORTING("Rec ID");
                column(RecID_Results; "Results Brief Info Dynamic"."Rec ID")
                {
                }
                column(RequestID_Results; "Results Brief Info Dynamic"."Request ID")
                {
                }
                column(VendorNo_Results; "Results Brief Info Dynamic"."Vendor No.")
                {
                }
                column(LocationCode_Results; "Results Brief Info Dynamic"."Location Code")
                {
                }
                column(ItemCategory_Results; "Results Brief Info Dynamic"."Item Category")
                {
                }
                column(MainWaregroup_Results; "Results Brief Info Dynamic"."Main Waregroup")
                {
                }
                column(Brand_Results; "Results Brief Info Dynamic".Brand)
                {
                }
                column(Season_Results; "Results Brief Info Dynamic".Season)
                {
                }
                column(Group_Results; "Results Brief Info Dynamic".Group)
                {
                }
                column(Detail_Results; "Results Brief Info Dynamic".Detail)
                {
                }
                column(GroupText_Results; GroupText_G)
                {
                }
                column(DetailText_Results; DetailText_G)
                {
                }
                column(Sale_Quantity_Results; "Results Brief Info Dynamic"."Sale Quantity")
                {
                }
                column(Sale_CostAmount_Results; "Results Brief Info Dynamic"."Sale Cost Amount")
                {
                }
                column(Sale_RealizedAmountGross_Results; "Results Brief Info Dynamic"."Sale Realized Amount Gross")
                {
                }
                column(Sale_DiscAmountGrossRate_Results; "Results Brief Info Dynamic"."Sale Disc Amount Gross Rate")
                {
                }
                column(Sale_MarginSales_Results; "Results Brief Info Dynamic"."Sale Margin Sales")
                {
                }
                column(Sale_AverageCrossPrice_Results; "Results Brief Info Dynamic"."Sale Average Gross Price")
                {
                }
                column(Purchase_Quantity_Results; "Results Brief Info Dynamic"."Purch Quantity incl Transfer")
                {
                }
                column(Purchase_CostAmount_Results; "Results Brief Info Dynamic"."Purch Cost Amt incl Transfer")
                {
                }
                column(Purchase_SaleAmount_Results; "Results Brief Info Dynamic"."Purch Sale Amt incl Transfer")
                {
                }
                column(Purchase_MarginSales_Results; "Results Brief Info Dynamic"."Purch Margin Sales incl Transf")
                {
                }
                column(Inventory_Quantity_Results; "Results Brief Info Dynamic"."Closing Inventory Quantity")
                {
                }
                column(Inventory_CostAmount_Results; "Results Brief Info Dynamic"."Closing Inventory Cost Amount")
                {
                }
                column(Inventory_SaleAmount_Results; "Results Brief Info Dynamic"."Closing Inventory Sale Amount")
                {
                }
                column(Inventory_MarginSales_Results; "Results Brief Info Dynamic"."Inventory Margin Sales")
                {
                }
                column(PurchaseOrder_Quantity_Results; "Results Brief Info Dynamic"."Purch Order Quantity Outstand")
                {
                }
                column(PurchaseOrder_AmtLCY_Results; "Results Brief Info Dynamic"."Purch Order Amt LCY Outstand")
                {
                }
                column(PurchaseOrder_SaleAmtLCY_Results; "Results Brief Info Dynamic"."Purch Order Sale Amt LCY Outst")
                {
                }
                column(PurchaseOrder_MarginSales_Results; "Results Brief Info Dynamic"."Purch Order Margin Sales")
                {
                }
                column(KeyFigure_SaleGrossProfit_Results; "Results Brief Info Dynamic"."Sale Gross Profit")
                {
                }
                column(KeyFigure_SaleRateCostAmount_Results; "Results Brief Info Dynamic"."Sale Rate Cost Amount")
                {
                }
                column(KeyFigure_LUG_Results; "Results Brief Info Dynamic".LUG)
                {
                }
                column(PY_Sale_Quantity_Results; "Results Brief Info Dynamic"."PY Sale Quantity")
                {
                }
                column(PY_Sale_CostAmount_Results; "Results Brief Info Dynamic"."PY Sale Cost Amount")
                {
                }
                column(PY_Sale_RealizedAmountGross_Results; "Results Brief Info Dynamic"."PY Sale Realized Amount Gross")
                {
                }
                column(PY_Sale_DiscAmountGrossRate_Results; "Results Brief Info Dynamic"."PY Sale Disc Amount Gross Rate")
                {
                }
                column(PY_Sale_MarginSales_Results; "Results Brief Info Dynamic"."PY Sale Margin Sales")
                {
                }
                column(PY_Sale_AverageCrossPrice_Results; "Results Brief Info Dynamic"."PY Sale Average Gross Price")
                {
                }
                column(PY_Purchase_Quantity_Results; "Results Brief Info Dynamic"."PY Purch Quantity incl Trans")
                {
                }
                column(PY_Purchase_CostAmount_Results; "Results Brief Info Dynamic"."PY Purch Cost Amt incl Trans")
                {
                }
                column(PY_Purchase_SaleAmount_Results; "Results Brief Info Dynamic"."PY Purch Sale Amt incl Trans")
                {
                }
                column(PY_Purchase_MarginSales_Results; "Results Brief Info Dynamic"."PY Purch Marg Sales incl Trans")
                {
                }
                column(PY_Inventory_Quantity_Results; "Results Brief Info Dynamic"."PY Closing Inventory Quantity")
                {
                }
                column(PY_Inventory_CostAmount_Results; "Results Brief Info Dynamic"."PY Closing Inventory Cost Amt")
                {
                }
                column(PY_Inventory_SaleAmount_Results; "Results Brief Info Dynamic"."PY Closing Inventory Sale Amt")
                {
                }
                column(PY_Inventory_MarginSales_Results; "Results Brief Info Dynamic"."PY Inventory Margin Sales")
                {
                }
                column(PY_KeyFigure_SaleGrossProfit_Results; "Results Brief Info Dynamic"."PY Sale Gross Profit")
                {
                }
                column(PY_KeyFigure_SaleRateCostAmount_Results; "Results Brief Info Dynamic"."PY Sale Rate Cost Amount")
                {
                }
                column(PY_KeyFigure_LUG_Results; "Results Brief Info Dynamic"."PY LUG")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    GetDetailText();
                    GetGroupingText();
                end;

                trigger OnPreDataItem()
                begin
                    Reset();
                    SetRange("Request ID", ParamBriefInfoDynamic_GT."Request ID");
                end;
            }

            trigger OnPreDataItem()
            begin
                Reset();
                SetRange("Request ID", ParamBriefInfoDynamic_GT."Request ID");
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
                        NotBlank = true;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckEndDate(StartDate_G, EndDate_G);
                        end;
                    }
                    field(Details; Detail_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Details';
                        ToolTip = 'Specifies the Details.';
                        OptionCaption = ',Vendor,Location,Item Category,Main Waregroup,Brand,Season';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            CheckDetailGroupingFilter(); //FN CLI 27.01.16
                        end;

                        trigger OnValidate()
                        begin
                            CheckDetailGroupingFilter(); //FN CLI 27.01.16
                        end;
                    }
                    field("Detail Filter"; DetailFilter_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Detail Filter';
                        ToolTip = 'Specifies the Detail Filter.';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            Text := GetLookupText(0);
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            CheckFilter(0);
                        end;
                    }
                }
                group("Filter")
                {
                    Caption = 'Filter';
                    field("Filter 1"; Filter1_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Filter 1';
                        ToolTip = 'Specifies the Filter 1.';
                        OptionCaption = '(nothing),Vendor,Location,Item Category,Main Waregroup,Brand,Season';
                    }
                    field("Filter Selection 1"; FilterSelection1_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Filter Selection 1';
                        ToolTip = 'Specifies the Filter Selection 1.';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            Text := GetLookupText(1);
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            CheckFilter(1);
                        end;
                    }
                    field("Filter 2"; Filter2_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Filter 2';
                        ToolTip = 'Specifies the Filter 2.';
                        OptionCaption = '(nothing),Vendor,Location,Item Category,Main Waregroup,Brand,Season';
                    }
                    field("Filter Selection 2"; FilterSelection2_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Filter Selection 2';
                        ToolTip = 'Specifies the Filter Selection 2.';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            Text := GetLookupText(2);
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            CheckFilter(2);
                        end;
                    }
                    field(Grouping; Grouping_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Grouping';
                        ToolTip = 'Specifies the Grouping.';
                        OptionCaption = ',Vendor,Location,Item Category,Main Waregroup,Brand,Season';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            CheckDetailGroupingFilter(); //FN CLI 27.01.16
                        end;

                        trigger OnValidate()
                        begin
                            CheckDetailGroupingFilter(); //FN CLI 27.01.16
                        end;
                    }
                    field("Grouping Filter"; GroupingFilter_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Grouping Filter';
                        ToolTip = 'Specifies the Grouping Filter.';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            Text := GetLookupText(3);
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            CheckFilter(3);
                        end;
                    }
                }
                group(Options)
                {
                    Caption = 'Options';
                    field("Show Quota"; ShowQuota_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Quota in %';
                        ToolTip = 'Specifies whether to show Quota in %.';
                    }
                    field("Show Previous Year"; ShowPrevYear_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Prev. Year';
                        ToolTip = 'Specifies whether to show the previous year.';
                    }
                    field("Show Prev. Year Rate"; ShowQuotaPrevYear_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Prev. Year in %';
                        ToolTip = 'Specifies whether to show the previous year rate.';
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

            ShowPrevYear_G := false;
            ShowQuota_G := false;
            ShowQuotaPrevYear_G := false;
            Detail_G := 1;
            Grouping_G := 2;
        end;
    }

    labels
    {
        AvgSalesPrice_Lbl = 'Avg. Sales Price';
        Detail_Lbl = 'Details';
        Discount_Lbl = '% Disc.';
        EvaluationPeriod_Lbl = 'Evaluation Period';
        Filter1_Lbl = 'Filter 1';
        Filter2_Lbl = 'Filter 2';
        GrossEarning_Lbl = 'Gross Earn.';
        GrossValue_Lbl = 'Gross Val.';
        GroupedBy_Lbl = 'Grouped by';
        Inventory_Lbl = 'Inventory';
        InventoryTurnover_Lbl = 'Invt. Turno.';
        KeyFigure_Lbl = 'Key Figures';
        Margin_Lbl = 'Margin';
        NetValue_Lbl = 'Net Val.';
        Of_Lbl = 'of';
        Order_Lbl = 'Order';
        Page_Lbl = 'Page';
        PrevYear_Lbl = 'Previous Year';
        PrevYearRate_Lbl = '% Previous Year';
        Purchase_Lbl = 'Purchase';
        Quantity_Lbl = 'Quantity';
        Quota_Lbl = '% Quota';
        Sales_Lbl = 'Sales';
        SalesQuote_Lbl = 'Sales Quote';
        Total_Lbl = 'Total';
    }

    trigger OnPostReport()
    begin
        ResultsBriefInfoDynamic_GT.SetRange("Request ID", ParamBriefInfoDynamic_GT."Request ID");
        ResultsBriefInfoDynamic_GT.DeleteAll();
    end;

    trigger OnPreReport()
    var
        CompanyLbl: Label 'Company';
        ObjectIdLbl: Label '5407612';
    begin
        RequestID_G := 0;
        ReportName_G := ShortAnalysisLbl;
        if Grouping_G <> 0 then begin
            if Detail_G <> 0 then begin
                ReportName_G := StrSubstNo('%1 %2 %3 / %4', ShortAnalysisLbl, ByLbl, Grouping_G, Detail_G);
            end else begin
                ReportName_G := StrSubstNo('%1 %2 %3', ShortAnalysisLbl, ByLbl, Grouping_G)
            end;
        end else begin
            if Detail_G <> 0 then begin
                ReportName_G := StrSubstNo('%1 %2 %3', ShortAnalysisLbl, ByLbl, Detail_G);
            end else begin
                ReportName_G := ShortAnalysisLbl;
            end;
        end;

        CompanyName_G := StrSubstNo('%1: %2', CompanyLbl, CompanyName());
        ServerName_G := StrSubstNo('%1', WorkDate());
        ObjectID_G := ObjectIdLbl;

        DetailID_G := Detail_G;
        GroupingID_G := Grouping_G;

        //Setuptabelle auf Pflichtfelder prüfen
        OLAPSetup_GT.Get();
        OLAPSetup_GT.TestField("OLEDB User");
        OLAPSetup_GT.TestField("OLEDB PW");
        OLAPSetup_GT.TestField("Connection Timeout");
        OLAPSetup_GT.TestField("Command Timeout");

        //Steuerzeichen zum Ersetzen der Hochkommas
        Apostrophe_G := 39;

        //neuen Datensatz in Parametertabelle anlegen
        ParamBriefInfoDynamic_GT.Reset();
        ParamBriefInfoDynamic_GT.LockTable();
        if ParamBriefInfoDynamic_GT.FindLast() then
            RequestID_G := ParamBriefInfoDynamic_GT."Request ID";
        RequestID_G := RequestID_G + 1;

        ParamBriefInfoDynamic_GT.Init();
        ParamBriefInfoDynamic_GT."Request ID" := RequestID_G;
        ParamBriefInfoDynamic_GT."List ID" := ListID_G;
        ParamBriefInfoDynamic_GT."Start Date" := StartDate_G;
        ParamBriefInfoDynamic_GT."End Date" := EndDate_G;
        ParamBriefInfoDynamic_GT."Show Previous Year" := ShowPrevYear_G;
        ParamBriefInfoDynamic_GT."Show Quota" := ShowQuota_G;
        ParamBriefInfoDynamic_GT."Show Quota Prev. Year" := ShowQuotaPrevYear_G;
        ParamBriefInfoDynamic_GT.Detail := Format(Detail_G);
        ParamBriefInfoDynamic_GT."Detail Filter" := DelChr(DetailFilter_G, '=', Format(Apostrophe_G));
        ParamBriefInfoDynamic_GT."Filter 1" := Format(Filter1_G);
        ParamBriefInfoDynamic_GT."Filter Selection 1" := DelChr(FilterSelection1_G, '=', Format(Apostrophe_G));
        ParamBriefInfoDynamic_GT."Filter 2" := Format(Filter2_G);
        ParamBriefInfoDynamic_GT."Filter Selection 2" := DelChr(FilterSelection2_G, '=', Format(Apostrophe_G));
        ParamBriefInfoDynamic_GT.Grouping := Format(Grouping_G);
        ParamBriefInfoDynamic_GT."Grouping Filter" := DelChr(GroupingFilter_G, '=', Format(Apostrophe_G));
        ParamBriefInfoDynamic_GT.Insert();

        //Trigger ansteuern
        ParamBriefInfoDynamic_GT.Processed := true;
        ParamBriefInfoDynamic_GT.Modify();
    end;

    var
        OLAPSetup_GT: Record "BET FN OLAP Setup";
        ParamBriefInfoDynamic_GT: Record "BET FN Parameter Brf Info Dyn";
        ResultsBriefInfoDynamic_GT: Record "BET FN Results Brief Info Dyn";
        OLAPManagement_GC: Codeunit "BET FN OLAP Mgt";
        Apostrophe_G: Char;
        EndDate_G: Date;
        StartDate_G: Date;
        ListID_G: Integer;
        ReportName_G: Text;
        ServerName_G: Text;
        CompanyName_G: Text;
        Detail_G: Option "(keine)",Lieferant,Lagerort,Warengruppe,Hauptwarengruppe,Marke,Saison;
        DetailFilter_G: Text;
        Filter1_G: Option "(keine)",Lieferant,Lagerort,Warengruppe,Hauptwarengruppe,Marke,Saison;
        FilterSelection1_G: Text;
        Filter2_G: Option "(keine)",Lieferant,Lagerort,Warengruppe,Hauptwarengruppe,Marke,Saison;
        FilterSelection2_G: Text;
        ShortAnalysisLbl: Label 'Short Analysis';
        Grouping_G: Option "(keine)",Lieferant,Lagerort,Warengruppe,Hauptwarengruppe,Marke,Saison;
        GroupingFilter_G: Text;
        ShowPrevYear_G: Boolean;
        ShowQuota_G: Boolean;
        ShowQuotaPrevYear_G: Boolean;
        RequestID_G: Integer;
        ObjectID_G: Text;
        ByLbl: Label 'by';
        GroupText_G: Text;
        DetailText_G: Text;
        DetailID_G: Integer;
        GroupingID_G: Integer;

    [Scope('OnPrem')]
    procedure SetListID(ListID_P: Integer)
    begin
        ListID_G := ListID_P;
    end;

    local procedure CheckFilter(FilterType_P: Option Detail,Filter1,Filter2,Grouping)
    begin
        Clear(OLAPManagement_GC);

        case FilterType_P of
            FilterType_P::Detail:
                begin
                    case Detail_G of
                        1:
                            OLAPManagement_GC.CheckVendorFilter(DetailFilter_G);
                        2:
                            OLAPManagement_GC.CheckLocationFilter(DetailFilter_G);
                        3:
                            OLAPManagement_GC.CheckItemCategoryFilter(DetailFilter_G);
                        4:
                            OLAPManagement_GC.CheckMainWaregroupFilter(DetailFilter_G);
                        5:
                            OLAPManagement_GC.CheckBrandFilter(DetailFilter_G);
                        6:
                            OLAPManagement_GC.CheckSeasonFilter(DetailFilter_G);
                    end;
                end;
            FilterType_P::Filter1:
                begin
                    case Filter1_G of
                        1:
                            OLAPManagement_GC.CheckVendorFilter(FilterSelection1_G);
                        2:
                            OLAPManagement_GC.CheckLocationFilter(FilterSelection1_G);
                        3:
                            OLAPManagement_GC.CheckItemCategoryFilter(FilterSelection1_G);
                        4:
                            OLAPManagement_GC.CheckMainWaregroupFilter(FilterSelection1_G);
                        5:
                            OLAPManagement_GC.CheckBrandFilter(FilterSelection1_G);
                        6:
                            OLAPManagement_GC.CheckSeasonFilter(FilterSelection1_G);
                    end;
                end;
            FilterType_P::Filter2:
                begin
                    case Filter2_G of
                        1:
                            OLAPManagement_GC.CheckVendorFilter(FilterSelection2_G);
                        2:
                            OLAPManagement_GC.CheckLocationFilter(FilterSelection2_G);
                        3:
                            OLAPManagement_GC.CheckItemCategoryFilter(FilterSelection2_G);
                        4:
                            OLAPManagement_GC.CheckMainWaregroupFilter(FilterSelection2_G);
                        5:
                            OLAPManagement_GC.CheckBrandFilter(FilterSelection2_G);
                        6:
                            OLAPManagement_GC.CheckSeasonFilter(FilterSelection2_G);
                    end;
                end;
            FilterType_P::Grouping:
                begin
                    case Grouping_G of
                        1:
                            OLAPManagement_GC.CheckVendorFilter(GroupingFilter_G);
                        2:
                            OLAPManagement_GC.CheckLocationFilter(GroupingFilter_G);
                        3:
                            OLAPManagement_GC.CheckItemCategoryFilter(GroupingFilter_G);
                        4:
                            OLAPManagement_GC.CheckMainWaregroupFilter(GroupingFilter_G);
                        5:
                            OLAPManagement_GC.CheckBrandFilter(GroupingFilter_G);
                        6:
                            OLAPManagement_GC.CheckSeasonFilter(GroupingFilter_G);
                    end;
                end;
        end;
    end;

    local procedure GetLookupText(LookupFrom_P: Option Detail,Filter1,Filter2,Grouping) LookupText_R: Text
    var
        BrandsList_LP: Page "BET FN Brands List";
        ItemCategories_LP: Page "Item Categories";
        MainWaregroup_LP: Page "BET FN Main Waregroup";
        VendorList_LP: Page "Vendor List";
        LocationList_LP: Page "Location List";
        Season_LP: Page "BET FN Season";
        LookupType_L: Option "(keine)",Lieferant,Lagerort,Warengruppe,Hauptwarengruppe,Marke,Saison;
    begin
        case LookupFrom_P of
            LookupFrom_P::Detail:
                LookupType_L := Detail_G;

            LookupFrom_P::Filter1:
                LookupType_L := Filter1_G;

            LookupFrom_P::Filter2:
                LookupType_L := Filter2_G;

            LookupFrom_P::Grouping:
                LookupType_L := Grouping_G;
        end;

        case LookupType_L of
            LookupType_L::Lieferant:
                begin
                    VendorList_LP.LookupMode(true);
                    if VendorList_LP.RunModal() = Action::LookupOK then
                        LookupText_R := VendorList_LP.GetSelectionFilter();
                end;

            LookupType_L::Lagerort:
                begin
                    LocationList_LP.LookupMode(true);
                    if LocationList_LP.RunModal() = Action::LookupOK then
                        LookupText_R := LocationList_LP.GetSelectionFilter();
                end;

            LookupType_L::Warengruppe:
                begin
                    ItemCategories_LP.LookupMode(true);
                    if ItemCategories_LP.RunModal() = Action::LookupOK then
                        LookupText_R := ItemCategories_LP.GetSelectionFilter();
                end;

            LookupType_L::Hauptwarengruppe:
                begin
                    MainWaregroup_LP.LookupMode(true);
                    if MainWaregroup_LP.RunModal() = Action::LookupOK then
                        LookupText_R := MainWaregroup_LP.GetSelectionFilter();
                end;

            LookupType_L::Marke:
                begin
                    BrandsList_LP.LookupMode(true);
                    if BrandsList_LP.RunModal() = Action::LookupOK then
                        LookupText_R := BrandsList_LP.GetSelectionFilter();
                end;

            LookupType_L::Saison:
                begin
                    Season_LP.LookupMode(true);
                    if Season_LP.RunModal() = Action::LookupOK then
                        LookupText_R := Season_LP.GetSelectionFilter_FN();
                end;
        end;
    end;

    local procedure GetDetailText()
    var
        Vendor_LT: Record Vendor;
        Location_LT: Record Location;
        ItemCategory_LT: Record "Item Category";
        MainWaregroup_LT: Record "BET FN Main Waregroup";
        Brand_LT: Record "BET FN Brand";
        Season_LT: Record "BET FN Season";
    begin
        DetailText_G := '';
        case Detail_G of
            1:
                begin
                    Vendor_LT.Get("Results Brief Info Dynamic"."Vendor No.");
                    DetailText_G := DelStr(StrSubstNo('%1 %2', Vendor_LT."No.", Vendor_LT.Name), 30);
                end;

            2:
                begin
                    Location_LT.Get("Results Brief Info Dynamic"."Location Code");
                    DetailText_G := DelStr(StrSubstNo('%1 %2', Location_LT.Code, Location_LT.Name), 30);
                end;

            3:
                begin
                    ItemCategory_LT.Get("Results Brief Info Dynamic"."Item Category");
                    DetailText_G := DelStr(StrSubstNo('%1 %2', ItemCategory_LT.Code, ItemCategory_LT.Description), 30);
                end;

            4:
                begin
                    MainWaregroup_LT.Get("Results Brief Info Dynamic"."Main Waregroup");
                    DetailText_G := DelStr(StrSubstNo('%1 %2', MainWaregroup_LT.Code, MainWaregroup_LT.Description), 30);
                end;

            5:
                begin
                    Brand_LT.Get("Results Brief Info Dynamic".Brand);
                    DetailText_G := DelStr(StrSubstNo('%1 %2', Brand_LT.Code, Brand_LT.Description), 30);
                end;

            6:
                begin
                    Season_LT.Get("Results Brief Info Dynamic".Season);
                    DetailText_G := DelStr(StrSubstNo('%1 %2', Season_LT.Code, Season_LT.Description), 30);
                end;

            else begin
                DetailText_G := '';
            end;
        end;
    end;

    local procedure GetGroupingText()
    var
        Vendor_LT: Record Vendor;
        Location_LT: Record Location;
        ItemCategory_LT: Record "Item Category";
        MainWaregroup_LT: Record "BET FN Main Waregroup";
        Brand_LT: Record "BET FN Brand";
        Season_LT: Record "BET FN Season";
    begin
        GroupText_G := '';
        case Grouping_G of
            1:
                begin
                    Vendor_LT.Get("Results Brief Info Dynamic"."Vendor No.");
                    GroupText_G := DelStr(StrSubstNo('%1 %2', Vendor_LT."No.", Vendor_LT.Name), 30);
                end;

            2:
                begin
                    Location_LT.Get("Results Brief Info Dynamic"."Location Code");
                    GroupText_G := DelStr(StrSubstNo('%1 %2', Location_LT.Code, Location_LT.Name), 30);

                end;

            3:
                begin
                    ItemCategory_LT.Get("Results Brief Info Dynamic"."Item Category");
                    GroupText_G := DelStr(StrSubstNo('%1 %2', ItemCategory_LT.Code, ItemCategory_LT.Description), 30);
                end;

            4:
                begin
                    MainWaregroup_LT.Get("Results Brief Info Dynamic"."Main Waregroup");
                    GroupText_G := DelStr(StrSubstNo('%1 %2', MainWaregroup_LT.Code, MainWaregroup_LT.Description), 30);
                end;

            5:
                begin
                    Brand_LT.Get("Results Brief Info Dynamic".Brand);
                    GroupText_G := DelStr(StrSubstNo('%1 %2', Brand_LT.Code, Brand_LT.Description), 30);
                end;

            6:
                begin
                    Season_LT.Get("Results Brief Info Dynamic".Season);
                    GroupText_G := DelStr(StrSubstNo('%1 %2', Season_LT.Code, Season_LT.Description), 30);
                end;

            else begin
                GroupText_G := '';
            end;
        end;
    end;

    local procedure CheckDetailGroupingFilter()
    var
        SelectionErr: Label 'The selection for details and grouping can not be the same';
    begin
        if (Detail_G = Grouping_G) then
            Error(SelectionErr)
        else
            exit;
    end;
}

