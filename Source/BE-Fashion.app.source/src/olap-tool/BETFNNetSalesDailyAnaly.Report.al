/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
report 5407621 "BET FN Net Sales Daily Analy "
{
    // Fashion CLI 23.02.16 Objekt angelegt

    ApplicationArea = All;
    UsageCategory = Lists;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/NetSalesDailyAnalysis.rdlc';

    Caption = 'Net Sales Daily Analysis';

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
            column(KeyDateText_G; KeyDateText_G)
            {
            }
            column(KeyDateMonthText_G; KeyDateMonthText_G)
            {
            }
            column(KeyDateYearText_G; KeyDateYearText_G)
            {
            }
            column(EvaluationPeriodText_G; EvaluationPeriodText_G)
            {
            }
            column(InventoryDateText_G; InventoryDateText_G)
            {
            }
        }
        dataitem(Parameter; "BET FN Parameter Net Sales Dly")
        {
            DataItemTableView = SORTING("Request ID");
            column(KeyDate_Parameter; Parameter."Key Date")
            {
            }
            column(ItemFilterText_Parameter; Parameter."Item Filter Text")
            {
            }
            column(BrandFilterText_Parameter; Parameter."Brand Filter Text")
            {
            }
            column(LocationFilterText_Parameter; Parameter."Location Filter Text")
            {
            }
            column(SeasonFilterText_Parameter; Parameter."Season Filter Text")
            {
            }
            column(ItemCategoryFilterText_Parameter; Parameter."Item Category Filter Text")
            {
            }
            column(MainWaregroupFilterText_Parameter; Parameter."Main Waregroup Filter Text")
            {
            }
            column(DivisionFilterText_Parameter; Parameter."Division Filter Text")
            {
            }
            column(VendorFilterText_Parameter; Parameter."Vendor Filter Text")
            {
            }
            dataitem(Results; "BET FN Results Net Sales Daily")
            {
                DataItemLink = "Request ID" = FIELD("Request ID");
                DataItemTableView = SORTING("Rec ID");
                column(RecID_Results; Results."Rec ID")
                {
                }
                column(RequestID_Results; Results."Request ID")
                {
                }
                column(LocationCode_Results; Results."Location Code")
                {
                }
                column(KeyDate_Results; Results."Key Date")
                {
                }
                column(InventoryQuantity_Results; Results."Inventory Quantity")
                {
                }
                column(InventoryCostAmount_Results; Results."Inventory Cost Amount")
                {
                }
                column(KeyDateSalesQuantityCY_Results; Results."Key Date Sales Quantity CY")
                {
                }
                column(KeyDateSalesQuantityPY_Results; Results."Key Date Sales Quantity PY")
                {
                }
                column(KeyDateNetSalesAmountCY_Results; Results."Key Date Net Sales Amount CY")
                {
                }
                column(KeyDateNetSalesAmountPY_Results; Results."Key Date Net Sales Amount PY")
                {
                }
                column(KeyDateGrossProfitCY_Results; Results."Key Date Gross Profit CY")
                {
                }
                column(KeyDateGrossProfitPY_Results; Results."Key Date Gross Profit PY")
                {
                }
                column(MonthSalesQuantityCY_Results; Results."Month Sales Quantity CY")
                {
                }
                column(MonthSalesQuantityPY_Results; Results."Month Sales Quantity PY")
                {
                }
                column(MonthNetSalesAmountCY_Results; Results."Month Net Sales Amount CY")
                {
                }
                column(MonthNetSalesAmountPY_Results; Results."Month Net Sales Amount PY")
                {
                }
                column(MonthGrossProfitCY_Results; Results."Month Gross Profit CY")
                {
                }
                column(MonthGrossProfitPY_Results; Results."Month Gross Profit PY")
                {
                }
                column(YearSalesQuantityCY_Results; Results."Year Sales Quantity CY")
                {
                }
                column(YearSalesQuantityPY_Results; Results."Year Sales Quantity PY")
                {
                }
                column(YearNetSalesAmountCY_Results; Results."Year Net Sales Amount CY")
                {
                }
                column(YearNetSalesAmountPY_Results; Results."Year Net Sales Amount PY")
                {
                }
                column(YearGrossProfitCY_Results; Results."Year Gross Profit CY")
                {
                }
                column(YearGrossProfitPY_Results; Results."Year Gross Profit PY")
                {
                }
                column(LocationName_G; LocationName_G)
                {
                }
                column(KeyDateMarginCY_G; KeyDateMarginCY_G)
                {
                }
                column(MonthMarginCY_G; MonthMarginCY_G)
                {
                }
                column(YearMarginCY_G; YearMarginCY_G)
                {
                }
                column(KeyDateMarginPY_G; KeyDateMarginPY_G)
                {
                }
                column(MonthMarginPY_G; MonthMarginPY_G)
                {
                }
                column(YearMarginPY_G; YearMarginPY_G)
                {
                }
                column(TotalKeyDateMarginCY_G; TotalKeyDateMarginCY_G)
                {
                }
                column(TotalMonthMarginCY_G; TotalMonthMarginCY_G)
                {
                }
                column(TotalYearMarginCY_G; TotalYearMarginCY_G)
                {
                }
                column(TotalKeyDateMarginPY_G; TotalKeyDateMarginPY_G)
                {
                }
                column(TotalMonthMarginPY_G; TotalMonthMarginPY_G)
                {
                }
                column(TotalYearMarginPY_G; TotalYearMarginPY_G)
                {
                }

                trigger OnAfterGetRecord()
                var
                    Location_LT: Record Location;
                begin
                    Counter_G := Counter_G + 1;

                    //Lagerort
                    if Location_LT.Get("Location Code") then
                        LocationName_G := Location_LT.Name
                    else
                        LocationName_G := '';

                    //Spanne
                    KeyDateMarginCY_G := 0;
                    KeyDateMarginPY_G := 0;
                    MonthMarginCY_G := 0;
                    MonthMarginPY_G := 0;
                    YearMarginCY_G := 0;
                    YearMarginPY_G := 0;

                    if ("Key Date Net Sales Amount CY" <> 0) and ("Key Date Gross Profit CY" <> 0) then
                        KeyDateMarginCY_G := "Key Date Gross Profit CY" / "Key Date Net Sales Amount CY";

                    if ("Key Date Net Sales Amount PY" <> 0) and ("Key Date Gross Profit PY" <> 0) then
                        KeyDateMarginPY_G := "Key Date Gross Profit PY" / "Key Date Net Sales Amount PY";

                    if ("Month Net Sales Amount CY" <> 0) and ("Month Gross Profit CY" <> 0) then
                        MonthMarginCY_G := "Month Gross Profit CY" / "Month Net Sales Amount CY";

                    if ("Month Net Sales Amount PY" <> 0) and ("Month Gross Profit PY" <> 0) then
                        MonthMarginPY_G := "Month Gross Profit PY" / "Month Net Sales Amount PY";

                    if ("Year Net Sales Amount CY" <> 0) and ("Year Gross Profit CY" <> 0) then
                        YearMarginCY_G := "Year Gross Profit CY" / "Year Net Sales Amount CY";

                    if ("Year Net Sales Amount PY" <> 0) and ("Year Gross Profit PY" <> 0) then
                        YearMarginPY_G := "Year Gross Profit PY" / "Year Net Sales Amount PY";

                    KeyDateNetSalesAmountCY_G := KeyDateNetSalesAmountCY_G + "Key Date Net Sales Amount CY";
                    KeyDateNetSalesAmountPY_G := KeyDateNetSalesAmountPY_G + "Key Date Net Sales Amount PY";
                    MonthNetSalesAmountCY_G := MonthNetSalesAmountCY_G + "Month Net Sales Amount CY";
                    MonthNetSalesAmountPY_G := MonthNetSalesAmountPY_G + "Month Net Sales Amount PY";
                    YearNetSalesAmountCY_G := YearNetSalesAmountCY_G + "Year Net Sales Amount CY";
                    YearNetSalesAmountPY_G := YearNetSalesAmountPY_G + "Year Net Sales Amount PY";

                    KeyDateGrossProfitCY_G := KeyDateGrossProfitCY_G + "Key Date Gross Profit CY";
                    KeyDateGrossProfitPY_G := KeyDateGrossProfitPY_G + "Key Date Gross Profit PY";
                    MonthGrossProfitCY_G := MonthGrossProfitCY_G + "Month Gross Profit CY";
                    MonthGrossProfitPY_G := MonthGrossProfitPY_G + "Month Gross Profit PY";
                    YearGrossProfitCY_G := YearGrossProfitCY_G + "Year Gross Profit CY";
                    YearGrossProfitPY_G := YearGrossProfitPY_G + "Year Gross Profit PY";

                    //Spanne gesamt
                    if Counter_G = NoOfLines_G then begin
                        if (KeyDateGrossProfitCY_G <> 0) and (KeyDateNetSalesAmountCY_G <> 0) then
                            TotalKeyDateMarginCY_G := KeyDateGrossProfitCY_G / KeyDateNetSalesAmountCY_G;

                        if (KeyDateGrossProfitPY_G <> 0) and (KeyDateNetSalesAmountPY_G <> 0) then
                            TotalKeyDateMarginPY_G := KeyDateGrossProfitPY_G / KeyDateNetSalesAmountPY_G;

                        if (MonthGrossProfitCY_G <> 0) and (MonthNetSalesAmountCY_G <> 0) then
                            TotalMonthMarginCY_G := MonthGrossProfitCY_G / MonthNetSalesAmountCY_G;

                        if (MonthGrossProfitPY_G <> 0) and (MonthNetSalesAmountPY_G <> 0) then
                            TotalMonthMarginPY_G := MonthGrossProfitPY_G / MonthNetSalesAmountPY_G;

                        if (YearGrossProfitCY_G <> 0) and (YearNetSalesAmountCY_G <> 0) then
                            TotalYearMarginCY_G := YearGrossProfitCY_G / YearNetSalesAmountCY_G;

                        if (YearGrossProfitPY_G <> 0) and (YearNetSalesAmountPY_G <> 0) then
                            TotalYearMarginPY_G := YearGrossProfitPY_G / YearNetSalesAmountPY_G;
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    Reset();
                    SetRange("Request ID", ParamNetSalesDaily_GT."Request ID");  //TEST -> wieder einkommentieren
                    //SETRANGE("Request ID",1);

                    Counter_G := 0;
                    NoOfLines_G := Results.Count();
                end;
            }

            trigger OnPreDataItem()
            begin
                Reset();
                SetRange("Request ID", ParamNetSalesDaily_GT."Request ID");  //TEST -> wieder einkommentieren
                //SETRANGE("Request ID",1);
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
                    field("Key Date"; KeyDate_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Key Date';
                        ToolTip = 'Specifies the Key Date.';
                        NotBlank = true;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckStartDate(KeyDate_G);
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
                        ToolTip = 'Specifies the Item.';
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
    }

    labels
    {
        BrandFilter_Lbl = 'Brand Filter';
        CostAmount_Lbl = 'Cost Amt.';
        CurrentYear_Lbl = 'CY';
        CustomerFilter_Lbl = 'Customer Filter';
        Day_Lbl = 'Day';
        DivisionFilter_Lbl = 'Division Filter';
        EvaluationPeriod_Lbl = 'Evaluation Period';
        Forecast_Lbl = 'Forecast';
        GrossProfit_Lbl = 'GP';
        ID_Lbl = 'ID';
        Inventory_Lbl = 'Inventory';
        ItemCategoryFilter_Lbl = 'Item Category Filter';
        ItemFilter_Lbl = 'Item Filter';
        Location_Lbl = 'Location';
        LocationFilter_Lbl = 'Location Filter';
        MainWaregroupFilter_Lbl = 'Main Waregroup Filter';
        Margin_Lbl = 'Margin';
        Month_Lbl = 'Month';
        NetSales_Lbl = 'Net Sales';
        Of_Lbl = 'of';
        Overall_Lbl = 'Overall';
        Page_Lbl = 'Page';
        Pieces_Lbl = 'Pieces';
        Plan_Lbl = 'Plan';
        PrevYear_Lbl = 'PY';
        Quantity_Lbl = 'Qty.';
        Sales_Lbl = 'Sales';
        SalesAmount_Lbl = 'Sales';
        SeasonFilter_Lbl = 'Season Filter';
        TEUR_Lbl = 'TEUR';
        Total_Lbl = 'Total';
        VendorFilter_Lbl = 'Vendor Filter';
        Year_Lbl = 'Year';
    }

    trigger OnPostReport()
    begin
        //TEST -> wieder einkommentieren
        //ResultsNetSalesDaily_GT.SetRange("Request ID",ParamNetSalesDaily_GT."Request ID");
        //ResultsNetSalesDaily_GT.DeleteAll();
        //TEST -> wieder einkommentieren
    end;

    trigger OnPreReport()
    var
        OLAPManagement_LC: Codeunit "BET FN OLAP Mgt";
        StartDate_L: Date;
        InventoryDate_L: Date;
        ComapnyTxt: Label 'Company';
    begin
        RequestID_G := 0;
        ReportName_G := CurrReport.ObjectId();
        ReportName_G := DelStr(ReportName_G, 1, 7);
        CompanyName_G := StrSubstNo('%1: %2', ComapnyTxt, CompanyName());
        ServerName_G := StrSubstNo('%1', WorkDate());

        //Setuptabelle auf Pflichtfelder prüfen
        OLAPSetup_GT.Get();
        OLAPSetup_GT.TestField("OLEDB User");
        OLAPSetup_GT.TestField("OLEDB PW");
        OLAPSetup_GT.TestField("Connection Timeout");
        OLAPSetup_GT.TestField("Command Timeout");

        //Steuerzeichen zum Ersetzen der Hochkommas
        Apostrophe_G := 39;

        if KeyDate_G = 0D then
            KeyDate_G := WorkDate();

        //Datumstexte
        KeyDateText_G := GetDayText(KeyDate_G);
        KeyDateMonthText_G := GetMonthText(KeyDate_G);
        KeyDateYearText_G := GetYearText(KeyDate_G);

        StartDate_L := CalcDate('<CY-1Y+1D>', KeyDate_G);
        InventoryDate_L := CalcDate('<CM-1M+1D>', KeyDate_G);
        EvaluationPeriodText_G := StrSubstNo('%1 - %2', StartDate_L, KeyDate_G);
        InventoryDateText_G := Format(InventoryDate_L);

        //neuen Datensatz in Parametertabelle anlegen
        ParamNetSalesDaily_GT.Reset();
        ParamNetSalesDaily_GT.LockTable();
        if ParamNetSalesDaily_GT.FindLast() then
            RequestID_G := ParamNetSalesDaily_GT."Request ID";
        RequestID_G := RequestID_G + 1;

        ParamNetSalesDaily_GT.Init();
        ParamNetSalesDaily_GT."Request ID" := RequestID_G;
        ParamNetSalesDaily_GT."List ID" := ListID_G;
        ParamNetSalesDaily_GT."Key Date" := KeyDate_G;
        ParamNetSalesDaily_GT."Brand Filter Text" := DelChr(BrandFilterText_G, '=', Format(Apostrophe_G));
        ParamNetSalesDaily_GT."Division Filter Text" := DelChr(DivisionFilterText_G, '=', Format(Apostrophe_G));
        ParamNetSalesDaily_GT."Item Filter Text" := DelChr(ItemFilterText_G, '=', Format(Apostrophe_G));
        ParamNetSalesDaily_GT."Item Category Filter Text" := DelChr(ItemCategoryFilterText_G, '=', Format(Apostrophe_G));
        ParamNetSalesDaily_GT."Location Filter Text" := DelChr(LocationFilterText_G, '=', Format(Apostrophe_G));
        ParamNetSalesDaily_GT."Main Waregroup Filter Text" := DelChr(MainWaregroupFilterText_G, '=', Format(Apostrophe_G));
        ParamNetSalesDaily_GT."Season Filter Text" := DelChr(SeasonFilterText_G, '=', Format(Apostrophe_G));
        ParamNetSalesDaily_GT."Vendor Filter Text" := DelChr(VendorFilterText_G, '=', Format(Apostrophe_G));
        ParamNetSalesDaily_GT.Insert();

        //Trigger ansteuern
        ParamNetSalesDaily_GT.Processed := true;
        ParamNetSalesDaily_GT.Modify();

        //TEST --> wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!
        OLAPManagement_LC.FillTable5407663WithRandomValues(RequestID_G);
        //TEST --> wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!
    end;

    var
        ParamNetSalesDaily_GT: Record "BET FN Parameter Net Sales Dly";
        // ResultsNetSalesDaily_GT: Record "Results Net Sales Daily";
        OLAPSetup_GT: Record "BET FN OLAP Setup";
        OLAPManagement_GC: Codeunit "BET FN OLAP Mgt";
        Apostrophe_G: Char;
        ListID_G: Integer;
        RequestID_G: Integer;
        BrandFilterText_G: Text;
        DivisionFilterText_G: Text;
        ItemFilterText_G: Text;
        ItemCategoryFilterText_G: Text;
        LocationFilterText_G: Text;
        MainWaregroupFilterText_G: Text;
        SeasonFilterText_G: Text;
        VendorFilterText_G: Text;
        ReportName_G: Text;
        ServerName_G: Text;
        CompanyName_G: Text;
        LocationName_G: Text;
        KeyDate_G: Date;
        KeyDateText_G: Text;
        KeyDateMonthText_G: Text;
        KeyDateYearText_G: Text;
        EvaluationPeriodText_G: Text;
        KeyDateMarginCY_G: Decimal;
        MonthMarginCY_G: Decimal;
        YearMarginCY_G: Decimal;
        KeyDateMarginPY_G: Decimal;
        MonthMarginPY_G: Decimal;
        YearMarginPY_G: Decimal;
        TotalKeyDateMarginCY_G: Decimal;
        TotalMonthMarginCY_G: Decimal;
        TotalYearMarginCY_G: Decimal;
        TotalKeyDateMarginPY_G: Decimal;
        TotalMonthMarginPY_G: Decimal;
        TotalYearMarginPY_G: Decimal;
        KeyDateNetSalesAmountCY_G: Decimal;
        KeyDateNetSalesAmountPY_G: Decimal;
        KeyDateGrossProfitCY_G: Decimal;
        KeyDateGrossProfitPY_G: Decimal;
        MonthNetSalesAmountCY_G: Decimal;
        MonthNetSalesAmountPY_G: Decimal;
        MonthGrossProfitCY_G: Decimal;
        MonthGrossProfitPY_G: Decimal;
        YearNetSalesAmountCY_G: Decimal;
        YearNetSalesAmountPY_G: Decimal;
        YearGrossProfitCY_G: Decimal;
        YearGrossProfitPY_G: Decimal;
        Counter_G: Integer;
        NoOfLines_G: Integer;
        InventoryDateText_G: Text;

    [Scope('OnPrem')]
    procedure SetListID(ListID_P: Integer)
    begin
        ListID_G := ListID_P;
    end;

    local procedure GetDayText(KeyDate_P: Date) DayText_R: Text
    var
        PYDayDate_L: Date;
        CYWeekdayNo_L: Integer;
        CYWeekNo_L: Integer;
        CYYearNo_L: Integer;
        PYYearNo_L: Integer;
    begin
        //aktuellen Wochentag bestimmen
        CYWeekdayNo_L := Date2DWY(KeyDate_P, 1);
        CYWeekNo_L := Date2DWY(KeyDate_P, 2);
        CYYearNo_L := Date2DWY(KeyDate_P, 3);

        //Vorjahr bestimmen
        PYYearNo_L := CYYearNo_L - 1;

        //Datum Stichtag Vorjahr
        PYDayDate_L := DWY2Date(CYWeekdayNo_L, CYWeekNo_L, PYYearNo_L);

        //Textausgabe
        DayText_R := StrSubstNo('%1 (%2)', KeyDate_P, PYDayDate_L);
    end;

    local procedure GetMonthText(KeyDate_P: Date) WeekText_R: Text
    var
        CYStartDate_L: Date;
        CYEndDate_L: Date;
        PYStartDate_L: Date;
        PYEndDate_L: Date;
        CYStartWeekDayNo_L: Integer;
        CYEndWeekDayNo_L: Integer;
        CYEndMonthDayNo_L: Integer;
        CYStartWeekNo_L: Integer;
        CYEndWeekNo_L: Integer;
        CYMonthNo_L: Integer;
        CYYearNo_L: Integer;
        PYYearNo_L: Integer;
    begin
        //Startdatum des aktuellen Monats bestimmen
        CYMonthNo_L := Date2DMY(KeyDate_P, 2);
        CYYearNo_L := Date2DMY(KeyDate_P, 3);
        CYStartDate_L := DMY2Date(1, CYMonthNo_L, CYYearNo_L);

        //Enddatum des aktuellen Monats bestimmen
        CYEndMonthDayNo_L := Date2DMY(KeyDate_P, 1);
        CYEndDate_L := DMY2Date(CYEndMonthDayNo_L, CYMonthNo_L, CYYearNo_L);

        //Wochentag und Woche des Startdatums im aktuellen Jahr bestimmen
        CYStartWeekDayNo_L := Date2DWY(CYStartDate_L, 1);
        CYStartWeekNo_L := Date2DWY(CYStartDate_L, 2);

        //Wochentag und Woche des Enddatums im aktuellen Jahr bestimmen
        CYEndWeekDayNo_L := Date2DWY(KeyDate_P, 1);
        CYEndWeekNo_L := Date2DWY(KeyDate_P, 2);

        //Start- und Enddatum Vorjahresmonat bestimmen
        PYYearNo_L := CYYearNo_L - 1;
        PYStartDate_L := DWY2Date(CYStartWeekDayNo_L, CYStartWeekNo_L, PYYearNo_L);
        PYEndDate_L := DWY2Date(CYEndWeekDayNo_L, CYEndWeekNo_L, PYYearNo_L);

        //Textausgabe
        WeekText_R := StrSubstNo('%1 - %2 (%3 - %4)', CYStartDate_L, CYEndDate_L, PYStartDate_L, PYEndDate_L);
    end;

    local procedure GetYearText(KeyDate_P: Date) YearText_R: Text
    var
        CYStartDate_L: Date;
        CYEndDate_L: Date;
        PYStartDate_L: Date;
        PYEndDate_L: Date;
        CYStartWeekDayNo_L: Integer;
        CYEndWeekDayNo_L: Integer;
        CYEndMonthDayNo_L: Integer;
        CYStartWeekNo_L: Integer;
        CYEndWeekNo_L: Integer;
        CYEndMonthNo_L: Integer;
        CYYearNo_L: Integer;
        PYYearNo_L: Integer;
    begin
        //Enddatum des aktuellen Monats bestimmen
        CYEndMonthDayNo_L := Date2DMY(KeyDate_P, 1);
        CYEndMonthNo_L := Date2DMY(KeyDate_P, 2);
        CYYearNo_L := Date2DMY(KeyDate_P, 3);
        CYEndDate_L := DMY2Date(CYEndMonthDayNo_L, CYEndMonthNo_L, CYYearNo_L);

        //Startdatum des aktuellen Jahres bestimmen
        CYStartDate_L := DMY2Date(1, 1, CYYearNo_L);

        //Wochentag und Woche des Startdatums im aktuellen Jahr bestimmen
        CYStartWeekDayNo_L := Date2DWY(CYStartDate_L, 1);
        CYStartWeekNo_L := Date2DWY(CYStartDate_L, 2);

        //Wochentag und Woche des Enddatums im aktuellen Jahr bestimmen
        CYEndWeekDayNo_L := Date2DWY(KeyDate_P, 1);
        CYEndWeekNo_L := Date2DWY(KeyDate_P, 2);

        //Start- und Enddatum Vorjahr bestimmen
        PYYearNo_L := CYYearNo_L - 1;
        PYStartDate_L := CalcDate('<CD-52W>', CYStartDate_L);
        PYEndDate_L := DWY2Date(CYEndWeekDayNo_L, CYEndWeekNo_L, PYYearNo_L);

        //Textausgabe
        YearText_R := StrSubstNo('%1 - %2 (%3 - %4)', CYStartDate_L, CYEndDate_L, PYStartDate_L, PYEndDate_L);
    end;
}

