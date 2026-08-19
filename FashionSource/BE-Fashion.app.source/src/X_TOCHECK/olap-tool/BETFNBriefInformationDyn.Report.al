/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
report 5407612 "BET FN Brief InFormation Dyn"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';

    ApplicationArea = All;
    UsageCategory = None;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/BriefInfoDynamic.rdlc';

    Caption = 'Dynamic Brief Info';
    Extensible = true;
    Permissions = tabledata "BET FN Brand" = r,
        tabledata "BET FN Main Waregroup" = r,
        tabledata "BET FN OLAP Setup" = r,
        tabledata "BET FN Parameter Brf Info Dyn" = rmi,
        tabledata "BET FN Results Brief Info Dyn" = d,
        tabledata "BET FN Season" = r,
        tabledata "Item Category" = r,
        tabledata "Location" = r,
        tabledata "Vendor" = r;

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
        dataitem("Param. Brief Info Dynamic"; "BET FN Parameter Brf Info Dyn")
        {
            DataItemTableView = sorting("Request ID");
            column(ShowQuota; ShowQuota)
            {
            }
            column(ShowPrevYear; ShowPrevYear)
            {
            }
            column(ShowQuotaPrevYear; ShowQuotaPrevYear)
            {
            }
            column(StartDateParameter; "Param. Brief Info Dynamic"."Start Date")
            {
            }
            column(EndDateParameter; "Param. Brief Info Dynamic"."End Date")
            {
            }
            column(ShowPreviousYearParameter; "Param. Brief Info Dynamic"."Show Previous Year")
            {
            }
            column(ShowQuotaParameter; "Param. Brief Info Dynamic"."Show Quota")
            {
            }
            column(ShowQuotaPrevYearParameter; "Param. Brief Info Dynamic"."Show Quota Prev. Year")
            {
            }
            column(DetailParameter; Detail)
            {
            }
            column(DetailFilterParameter; "Param. Brief Info Dynamic"."Detail Filter")
            {
            }
            column(Filter1Parameter; Filter1)
            {
            }
            column(FilterSelection1Parameter; "Param. Brief Info Dynamic"."Filter Selection 1")
            {
            }
            column(Filter2Parameter; Filter2)
            {
            }
            column(FilterSelection2Parameter; "Param. Brief Info Dynamic"."Filter Selection 2")
            {
            }
            column(GroupingParameter; Grouping)
            {
            }
            column(GroupingFilterParameter; "Param. Brief Info Dynamic"."Grouping Filter")
            {
            }
            column(DetailIDParameter; DetailID)
            {
            }
            column(GroupingIDParameter; GroupingID)
            {
            }
            dataitem("Results Brief Info Dynamic"; "BET FN Results Brief Info Dyn")
            {
                DataItemLink = "Request ID" = field("Request ID");
                DataItemTableView = sorting("Rec ID");
                column(RecIDResults; "Results Brief Info Dynamic"."Rec ID")
                {
                }
                column(RequestIDResults; "Results Brief Info Dynamic"."Request ID")
                {
                }
                column(VendorNoResults; "Results Brief Info Dynamic"."Vendor No.")
                {
                }
                column(LocationCodeResults; "Results Brief Info Dynamic"."Location Code")
                {
                }
                column(ItemCategoryResults; "Results Brief Info Dynamic"."Item Category")
                {
                }
                column(MainWaregroupResults; "Results Brief Info Dynamic"."Main Waregroup")
                {
                }
                column(BrandResults; "Results Brief Info Dynamic".Brand)
                {
                }
                column(SeasonResults; "Results Brief Info Dynamic".Season)
                {
                }
                column(GroupResults; "Results Brief Info Dynamic".Group)
                {
                }
                column(DetailResults; "Results Brief Info Dynamic".Detail)
                {
                }
                column(GroupTextResults; GroupText)
                {
                }
                column(DetailTextResults; DetailText)
                {
                }
                column(SaleQuantityResults; "Results Brief Info Dynamic"."Sale Quantity")
                {
                }
                column(SaleCostAmountResults; "Results Brief Info Dynamic"."Sale Cost Amount")
                {
                }
                column(SaleRealizedAmountGrossResults; "Results Brief Info Dynamic"."Sale Realized Amount Gross")
                {
                }
                column(SaleDiscAmountGrossRateResults; "Results Brief Info Dynamic"."Sale Disc Amount Gross Rate")
                {
                }
                column(SaleMarginSalesResults; "Results Brief Info Dynamic"."Sale Margin Sales")
                {
                }
                column(SaleAverageCrossPriceResults; "Results Brief Info Dynamic"."Sale Average Gross Price")
                {
                }
                column(PurchaseQuantityResults; "Results Brief Info Dynamic"."Purch Quantity incl Transfer")
                {
                }
                column(PurchaseCostAmountResults; "Results Brief Info Dynamic"."Purch Cost Amt incl Transfer")
                {
                }
                column(PurchaseSaleAmountResults; "Results Brief Info Dynamic"."Purch Sale Amt incl Transfer")
                {
                }
                column(PurchaseMarginSalesResults; "Results Brief Info Dynamic"."Purch Margin Sales incl Transf")
                {
                }
                column(InventoryQuantityResults; "Results Brief Info Dynamic"."Closing Inventory Quantity")
                {
                }
                column(InventoryCostAmountResults; "Results Brief Info Dynamic"."Closing Inventory Cost Amount")
                {
                }
                column(InventorySaleAmountResults; "Results Brief Info Dynamic"."Closing Inventory Sale Amount")
                {
                }
                column(InventoryMarginSalesResults; "Results Brief Info Dynamic"."Inventory Margin Sales")
                {
                }
                column(PurchaseOrderQuantityResults; "Results Brief Info Dynamic"."Purch Order Quantity Outstand")
                {
                }
                column(PurchaseOrderAmtLCYResults; "Results Brief Info Dynamic"."Purch Order Amt LCY Outstand")
                {
                }
                column(PurchaseOrderSaleAmtLCYResults; "Results Brief Info Dynamic"."Purch Order Sale Amt LCY Outst")
                {
                }
                column(PurchaseOrderMarginSalesResults; "Results Brief Info Dynamic"."Purch Order Margin Sales")
                {
                }
                column(KeyFigureSaleGrossProfitResults; "Results Brief Info Dynamic"."Sale Gross Profit")
                {
                }
                column(KeyFigureSaleRateCostAmountResults; "Results Brief Info Dynamic"."Sale Rate Cost Amount")
                {
                }
                column(KeyFigureLUGResults; "Results Brief Info Dynamic".LUG)
                {
                }
                column(PYSaleQuantityResults; "Results Brief Info Dynamic"."PY Sale Quantity")
                {
                }
                column(PYSaleCostAmountResults; "Results Brief Info Dynamic"."PY Sale Cost Amount")
                {
                }
                column(PYSaleRealizedAmountGrossResults; "Results Brief Info Dynamic"."PY Sale Realized Amount Gross")
                {
                }
                column(PYSaleDiscAmountGrossRateResults; "Results Brief Info Dynamic"."PY Sale Disc Amount Gross Rate")
                {
                }
                column(PYSaleMarginSalesResults; "Results Brief Info Dynamic"."PY Sale Margin Sales")
                {
                }
                column(PYSaleAverageCrossPriceResults; "Results Brief Info Dynamic"."PY Sale Average Gross Price")
                {
                }
                column(PYPurchaseQuantityResults; "Results Brief Info Dynamic"."PY Purch Quantity incl Trans")
                {
                }
                column(PYPurchaseCostAmountResults; "Results Brief Info Dynamic"."PY Purch Cost Amt incl Trans")
                {
                }
                column(PYPurchaseSaleAmountResults; "Results Brief Info Dynamic"."PY Purch Sale Amt incl Trans")
                {
                }
                column(PYPurchaseMarginSalesResults; "Results Brief Info Dynamic"."PY Purch Marg Sales incl Trans")
                {
                }
                column(PYInventoryQuantityResults; "Results Brief Info Dynamic"."PY Closing Inventory Quantity")
                {
                }
                column(PYInventoryCostAmountResults; "Results Brief Info Dynamic"."PY Closing Inventory Cost Amt")
                {
                }
                column(PYInventorySaleAmountResults; "Results Brief Info Dynamic"."PY Closing Inventory Sale Amt")
                {
                }
                column(PYInventoryMarginSalesResults; "Results Brief Info Dynamic"."PY Inventory Margin Sales")
                {
                }
                column(PYKeyFigureSaleGrossProfitResults; "Results Brief Info Dynamic"."PY Sale Gross Profit")
                {
                }
                column(PYKeyFigureSaleRateCostAmountResults; "Results Brief Info Dynamic"."PY Sale Rate Cost Amount")
                {
                }
                column(PYKeyFigureLUGResults; "Results Brief Info Dynamic"."PY LUG")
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
                    SetRange("Request ID", BETFNParameterBrfInfoDyn."Request ID");
                end;
            }

            trigger OnPreDataItem()
            begin
                Reset();
                SetRange("Request ID", BETFNParameterBrfInfoDyn."Request ID");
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
                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            CheckDetailGroupingFilter();
                        end;

                        trigger OnValidate()
                        begin
                            CheckDetailGroupingFilter();
                        end;
                    }
                    field("Detail Filter"; DetailFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'Detail Filter';
                        ToolTip = 'Specifies the value of the Detail Filter field.';
                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            Text := GetLookupText(Enum::"BET FN Brief Inf Dyn Filt Typ"::Detail);
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            CheckFilter(Enum::"BET FN Brief Inf Dyn Filt Typ"::Detail);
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
                            Text := GetLookupText(Enum::"BET FN Brief Inf Dyn Filt Typ"::Filter1);
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            CheckFilter(Enum::"BET FN Brief Inf Dyn Filt Typ"::Filter1);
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
                            Text := GetLookupText(Enum::"BET FN Brief Inf Dyn Filt Typ"::Filter2);
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            CheckFilter(Enum::"BET FN Brief Inf Dyn Filt Typ"::Filter2);
                        end;
                    }
                    field(Grouping; GroupingOptions)
                    {
                        ApplicationArea = All;
                        Caption = 'Grouping';
                        ToolTip = 'Specifies the value of the Grouping field.';
                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            CheckDetailGroupingFilter();
                        end;

                        trigger OnValidate()
                        begin
                            CheckDetailGroupingFilter();
                        end;
                    }
                    field("Grouping Filter"; GroupingFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'Grouping Filter';
                        ToolTip = 'Specifies the value of the Grouping Filter field.';
                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            Text := GetLookupText(Enum::"BET FN Brief Inf Dyn Filt Typ"::Grouping);
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            CheckFilter(Enum::"BET FN Brief Inf Dyn Filt Typ"::Grouping);
                        end;
                    }
                }
                group(Options)
                {
                    Caption = 'Options';
                    field("Show Quota"; ShowQuota)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Quota in %';
                        ToolTip = 'Specifies the value of the Show Quota in % field.';
                    }
                    field("Show Previous Year"; ShowPrevYear)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Prev. Year';
                        ToolTip = 'Specifies the value of the Show Prev. Year field.';
                    }
                    field("Show Prev. Year Rate"; ShowQuotaPrevYear)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Prev. Year in %';
                        ToolTip = 'Specifies the value of the Show Prev. Year in % field.';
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

            ShowPrevYear := false;
            ShowQuota := false;
            ShowQuotaPrevYear := false;
            Detail := Detail::Vendor;
            GroupingOptions := GroupingOptions::Location;
        end;
    }

    labels
    {
        AvgSalesPriceLbl = 'Avg. Sales Price';
        DetailLbl = 'Details';
        DiscountLbl = '% Disc.';
        EvaluationPeriodLbl = 'Evaluation Period';
        Filter1Lbl = 'Filter 1';
        Filter2Lbl = 'Filter 2';
        GrossEarningLbl = 'Gross Earn.';
        GrossValueLbl = 'Gross Val.';
        GroupedByLbl = 'Grouped by';
        InventoryLbl = 'Inventory';
        InventoryTurnoverLbl = 'Invt. Turno.';
        KeyFigureLbl = 'Key Figures';
        MarginLbl = 'Margin';
        NetValueLbl = 'Net Val.';
        OfLbl = 'of';
        OrderLbl = 'Order';
        PageLbl = 'Page';
        PrevYearLbl = 'Previous Year';
        PrevYearRateLbl = '% Previous Year';
        PurchaseLbl = 'Purchase';
        QuantityLbl = 'Quantity';
        QuotaLbl = '% Quota';
        SalesLbl = 'Sales';
        SalesQuoteLbl = 'Sales Quote';
        TotalLbl = 'Total';
    }

    trigger OnPostReport()
    begin
        BETFNResultsBriefInfoDyn.SetRange("Request ID", BETFNParameterBrfInfoDyn."Request ID");
        BETFNResultsBriefInfoDyn.DeleteAll();
    end;

    trigger OnPreReport()
    var
        CompanyLbl: Label 'Company';
        ObjectIdLbl: Label '5407612';
    begin
        ListID := 0;
        RequestID := 0;
        ReportName := ShortAnalysisLbl;
        if GroupingOptions <> GroupingOptions::"(no)" then
            if Detail <> Detail::"(no)" then
                ReportName := StrSubstNo('%1 %2 %3 / %4', ShortAnalysisLbl, ByLbl, GroupingOptions, Detail)
            else
                ReportName := StrSubstNo('%1 %2 %3', ShortAnalysisLbl, ByLbl, GroupingOptions)
        else
            if Detail <> Detail::"(no)" then
                ReportName := StrSubstNo('%1 %2 %3', ShortAnalysisLbl, ByLbl, Detail)
            else
                ReportName := ShortAnalysisLbl;

        CompanyName := StrSubstNo('%1: %2', CompanyLbl, CompanyName());
        ServerName := StrSubstNo('%1', WorkDate());
        ObjectID := ObjectIdLbl;

        DetailID := Detail::"(no)".AsInteger();
        GroupingID := GroupingOptions::"(no)".AsInteger();

        //Setuptabelle auf Pflichtfelder prüfen
        BETFNOLAPSetup.Get();
        BETFNOLAPSetup.TestField("OLEDB User");
        BETFNOLAPSetup.TestField("OLEDB PW");
        BETFNOLAPSetup.TestField("Connection Timeout");
        BETFNOLAPSetup.TestField("Command Timeout");

        //Steuerzeichen zum Ersetzen der Hochkommas
        Apostrophe := 39;

        //neuen Datensatz in Parametertabelle anlegen
        BETFNParameterBrfInfoDyn.Reset();
        BETFNParameterBrfInfoDyn.ReadIsolation := BETFNParameterBrfInfoDyn.ReadIsolation::UpdLock;

        if BETFNParameterBrfInfoDyn.FindLast() then
            RequestID := BETFNParameterBrfInfoDyn."Request ID";

        RequestID := RequestID + 1;

        BETFNParameterBrfInfoDyn.Init();
        BETFNParameterBrfInfoDyn."Request ID" := RequestID;
        BETFNParameterBrfInfoDyn."List ID" := ListID;
        BETFNParameterBrfInfoDyn."Start Date" := StartDate;
        BETFNParameterBrfInfoDyn."End Date" := EndDate;
        BETFNParameterBrfInfoDyn."Show Previous Year" := ShowPrevYear;
        BETFNParameterBrfInfoDyn."Show Quota" := ShowQuota;
        BETFNParameterBrfInfoDyn."Show Quota Prev. Year" := ShowQuotaPrevYear;
        BETFNParameterBrfInfoDyn.Detail := Detail;
        BETFNParameterBrfInfoDyn."Detail Filter" := DelChr(DetailFilter, '=', Format(Apostrophe));
        BETFNParameterBrfInfoDyn."Filter 1" := Format(Filter1);
        BETFNParameterBrfInfoDyn."Filter Selection 1" := DelChr(FilterSelection1, '=', Format(Apostrophe));
        BETFNParameterBrfInfoDyn."Filter 2" := Format(Filter2);
        BETFNParameterBrfInfoDyn."Filter Selection 2" := DelChr(FilterSelection2, '=', Format(Apostrophe));
        BETFNParameterBrfInfoDyn.Grouping := GroupingOptions;
        BETFNParameterBrfInfoDyn."Grouping Filter" := DelChr(GroupingFilter, '=', Format(Apostrophe));
        BETFNParameterBrfInfoDyn.Insert();

        //Trigger ansteuern
        BETFNParameterBrfInfoDyn.Processed := true;
        BETFNParameterBrfInfoDyn.Modify();
    end;

    var
        BETFNOLAPSetup: Record "BET FN OLAP Setup";
        BETFNParameterBrfInfoDyn: Record "BET FN Parameter Brf Info Dyn";
        BETFNResultsBriefInfoDyn: Record "BET FN Results Brief Info Dyn";
        BETFNOLAPMgt: Codeunit "BET FN OLAP Mgt";
        ShowPrevYear: Boolean;
        ShowQuota: Boolean;
        ShowQuotaPrevYear: Boolean;
        Apostrophe: Char;
        EndDate: Date;
        StartDate: Date;
        Detail: Enum "BET FN Brief Inf Dyn Param";
        Filter1: Enum "BET FN Brief Inf Dyn Param";
        Filter2: Enum "BET FN Brief Inf Dyn Param";
        GroupingOptions: Enum "BET FN Brief Inf Dyn Param";
        DetailID: Integer;
        GroupingID: Integer;
        ListID: Integer;
        RequestID: Integer;
        ByLbl: Label 'by';
        ShortAnalysisLbl: Label 'Short Analysis';
        CompanyName: Text;
        DetailText: Text;
        GroupText: Text;
        ObjectID: Text;
        ReportName: Text;
        ServerName: Text;
        DetailFilter: Text[250];
        FilterSelection1: Text[250];
        FilterSelection2: Text[250];
        GroupingFilter: Text[250];

    local procedure CheckFilter(FilterTypeP: Enum "BET FN Brief Inf Dyn Filt Typ")
    begin
        Clear(BETFNOLAPMgt);

        case FilterTypeP of
            FilterTypeP::Detail:
                case Detail of
                    Detail::Vendor:
                        BETFNOLAPMgt.CheckVendorFilter(DetailFilter);
                    Detail::Location:
                        BETFNOLAPMgt.CheckLocationFilter(DetailFilter);
                    Detail::Waregroup:
                        BETFNOLAPMgt.CheckItemCategoryFilter(DetailFilter);
                    Detail::"Main Waregroup":
                        BETFNOLAPMgt.CheckMainWaregroupFilter(DetailFilter);
                    Detail::Brand:
                        BETFNOLAPMgt.CheckBrandFilter(DetailFilter);
                    Detail::Season:
                        BETFNOLAPMgt.CheckSeasonFilter(DetailFilter);
                end;
            FilterTypeP::Filter1:
                case Filter1 of
                    Filter1::Vendor:
                        BETFNOLAPMgt.CheckVendorFilter(FilterSelection1);
                    Filter1::Location:
                        BETFNOLAPMgt.CheckLocationFilter(FilterSelection1);
                    Filter1::Waregroup:
                        BETFNOLAPMgt.CheckItemCategoryFilter(FilterSelection1);
                    Filter1::"Main Waregroup":
                        BETFNOLAPMgt.CheckMainWaregroupFilter(FilterSelection1);
                    Filter1::Brand:
                        BETFNOLAPMgt.CheckBrandFilter(FilterSelection1);
                    Filter1::Season:
                        BETFNOLAPMgt.CheckSeasonFilter(FilterSelection1);
                end;
            FilterTypeP::Filter2:
                case Filter2 of
                    Filter2::Vendor:
                        BETFNOLAPMgt.CheckVendorFilter(FilterSelection2);
                    Filter2::Location:
                        BETFNOLAPMgt.CheckLocationFilter(FilterSelection2);
                    Filter2::Waregroup:
                        BETFNOLAPMgt.CheckItemCategoryFilter(FilterSelection2);
                    Filter2::"Main Waregroup":
                        BETFNOLAPMgt.CheckMainWaregroupFilter(FilterSelection2);
                    Filter2::Brand:
                        BETFNOLAPMgt.CheckBrandFilter(FilterSelection2);
                    Filter2::Season:
                        BETFNOLAPMgt.CheckSeasonFilter(FilterSelection2);
                end;
            FilterTypeP::Grouping:
                case GroupingOptions of
                    GroupingOptions::Vendor:
                        BETFNOLAPMgt.CheckVendorFilter(GroupingFilter);
                    GroupingOptions::Location:
                        BETFNOLAPMgt.CheckLocationFilter(GroupingFilter);
                    GroupingOptions::Waregroup:
                        BETFNOLAPMgt.CheckItemCategoryFilter(GroupingFilter);
                    GroupingOptions::"Main Waregroup":
                        BETFNOLAPMgt.CheckMainWaregroupFilter(GroupingFilter);
                    GroupingOptions::Brand:
                        BETFNOLAPMgt.CheckBrandFilter(GroupingFilter);
                    GroupingOptions::Season:
                        BETFNOLAPMgt.CheckSeasonFilter(GroupingFilter);
                end;
        end;
    end;

    local procedure GetLookupText(LookupFromP: Enum "BET FN Brief Inf Dyn Filt Typ") LookupTextR: Text
    var
        BrandsListLP: Page "BET FN Brands List";
        MainWaregroupLP: Page "BET FN Main Waregroup";
        SeasonLP: Page "BET FN Season";
        ItemCategoriesLP: Page "Item Categories";
        LocationListLP: Page "Location List";
        VendorListLP: Page "Vendor List";
        LookupTypeL: Enum "BET FN Brief Inf Dyn Param";
    begin
        case LookupFromP of
            LookupFromP::Detail:
                LookupTypeL := Detail;

            LookupFromP::Filter1:
                LookupTypeL := Filter1;

            LookupFromP::Filter2:
                LookupTypeL := Filter2;

            LookupFromP::Grouping:
                LookupTypeL := GroupingOptions;
        end;

        case LookupTypeL of
            LookupTypeL::Vendor:
                begin
                    VendorListLP.LookupMode(true);
                    if VendorListLP.RunModal() = Action::LookupOK then
                        LookupTextR := VendorListLP.GetSelectionFilter();
                end;

            LookupTypeL::Location:
                begin
                    LocationListLP.LookupMode(true);
                    if LocationListLP.RunModal() = Action::LookupOK then
                        LookupTextR := LocationListLP.GetSelectionFilter();
                end;

            LookupTypeL::Waregroup:
                begin
                    ItemCategoriesLP.LookupMode(true);
                    if ItemCategoriesLP.RunModal() = Action::LookupOK then
                        LookupTextR := ItemCategoriesLP.GetSelectionFilter();
                end;

            LookupTypeL::"Main Waregroup":
                begin
                    MainWaregroupLP.LookupMode(true);
                    if MainWaregroupLP.RunModal() = Action::LookupOK then
                        LookupTextR := MainWaregroupLP.GetSelectionFilter();
                end;

            LookupTypeL::Brand:
                begin
                    BrandsListLP.LookupMode(true);
                    if BrandsListLP.RunModal() = Action::LookupOK then
                        LookupTextR := BrandsListLP.GetSelectionFilter();
                end;

            LookupTypeL::Season:
                begin
                    SeasonLP.LookupMode(true);
                    if SeasonLP.RunModal() = Action::LookupOK then
                        LookupTextR := SeasonLP.GetSelectionFilter_FN();
                end;
        end;
    end;

    local procedure GetDetailText()
    var
        BrandLT: Record "BET FN Brand";
        MainWaregroupLT: Record "BET FN Main Waregroup";
        SeasonLT: Record "BET FN Season";
        ItemCategoryLT: Record "Item Category";
        LocationLT: Record Location;
        VendorLT: Record Vendor;
    begin
        DetailText := '';
        case Detail of
            Detail::Vendor:
                begin
                    VendorLT.Get("Results Brief Info Dynamic"."Vendor No.");
                    DetailText := DelStr(StrSubstNo('%1 %2', VendorLT."No.", VendorLT.Name), 30);
                end;

            Detail::Location:
                begin
                    LocationLT.Get("Results Brief Info Dynamic"."Location Code");
                    DetailText := DelStr(StrSubstNo('%1 %2', LocationLT.Code, LocationLT.Name), 30);
                end;

            Detail::Waregroup:
                begin
                    ItemCategoryLT.Get("Results Brief Info Dynamic"."Item Category");
                    DetailText := DelStr(StrSubstNo('%1 %2', ItemCategoryLT.Code, ItemCategoryLT.Description), 30);
                end;

            Detail::"Main Waregroup":
                begin
                    MainWaregroupLT.Get("Results Brief Info Dynamic"."Main Waregroup");
                    DetailText := DelStr(StrSubstNo('%1 %2', MainWaregroupLT.Code, MainWaregroupLT.Description), 30);
                end;

            Detail::Brand:
                begin
                    BrandLT.Get("Results Brief Info Dynamic".Brand);
                    DetailText := DelStr(StrSubstNo('%1 %2', BrandLT.Code, BrandLT.Description), 30);
                end;

            Detail::Season:
                begin
                    SeasonLT.Get("Results Brief Info Dynamic".Season);
                    DetailText := DelStr(StrSubstNo('%1 %2', SeasonLT.Code, SeasonLT.Description), 30);
                end;

            else
                DetailText := '';
        end;
    end;

    local procedure GetGroupingText()
    var
        BrandLT: Record "BET FN Brand";
        MainWaregroupLT: Record "BET FN Main Waregroup";
        SeasonLT: Record "BET FN Season";
        ItemCategoryLT: Record "Item Category";
        LocationLT: Record Location;
        VendorLT: Record Vendor;
    begin
        GroupText := '';
        case GroupingOptions of
            GroupingOptions::Vendor:
                begin
                    VendorLT.Get("Results Brief Info Dynamic"."Vendor No.");
                    GroupText := DelStr(StrSubstNo('%1 %2', VendorLT."No.", VendorLT.Name), 30);
                end;

            GroupingOptions::Location:
                begin
                    LocationLT.Get("Results Brief Info Dynamic"."Location Code");
                    GroupText := DelStr(StrSubstNo('%1 %2', LocationLT.Code, LocationLT.Name), 30);

                end;

            GroupingOptions::Waregroup:
                begin
                    ItemCategoryLT.Get("Results Brief Info Dynamic"."Item Category");
                    GroupText := DelStr(StrSubstNo('%1 %2', ItemCategoryLT.Code, ItemCategoryLT.Description), 30);
                end;

            GroupingOptions::"Main Waregroup":
                begin
                    MainWaregroupLT.Get("Results Brief Info Dynamic"."Main Waregroup");
                    GroupText := DelStr(StrSubstNo('%1 %2', MainWaregroupLT.Code, MainWaregroupLT.Description), 30);
                end;

            GroupingOptions::Brand:
                begin
                    BrandLT.Get("Results Brief Info Dynamic".Brand);
                    GroupText := DelStr(StrSubstNo('%1 %2', BrandLT.Code, BrandLT.Description), 30);
                end;

            GroupingOptions::Season:
                begin
                    SeasonLT.Get("Results Brief Info Dynamic".Season);
                    GroupText := DelStr(StrSubstNo('%1 %2', SeasonLT.Code, SeasonLT.Description), 30);
                end;

            else
                GroupText := '';
        end;
    end;

    local procedure CheckDetailGroupingFilter()
    var
        SelectionErr: Label 'The selection for details and grouping can not be the same';
    begin
        if (Detail = GroupingOptions) then
            Error(SelectionErr)
        else
            exit;
    end;
}

