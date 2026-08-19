/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
report 5407621 "BET FN Net Sales Daily Analy"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    // OLAP CLI 23.02.16 Objekt angelegt

    ApplicationArea = All;
    UsageCategory = None;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/NetSalesDailyAnalysis.rdlc';

    Caption = 'Net Sales Daily Analysis';
    Extensible = true;
    Permissions = tabledata "BET FN OLAP Setup" = r,
        tabledata "BET FN Parameter Net Sales Dly" = rmi,
        tabledata "Location" = r;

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
            column(KeyDateText; KeyDateText)
            {
            }
            column(KeyDateMonthText; KeyDateMonthText)
            {
            }
            column(KeyDateYearText; KeyDateYearText)
            {
            }
            column(EvaluationPeriodText; EvaluationPeriodText)
            {
            }
            column(InventoryDateText; InventoryDateText)
            {
            }
        }
        dataitem(Parameter; "BET FN Parameter Net Sales Dly")
        {
            DataItemTableView = sorting("Request ID");
            column(KeyDateParameter; Parameter."Key Date")
            {
            }
            column(ItemFilterTextParameter; Parameter."Item Filter Text")
            {
            }
            column(BrandFilterTextParameter; Parameter."Brand Filter Text")
            {
            }
            column(LocationFilterTextParameter; Parameter."Location Filter Text")
            {
            }
            column(SeasonFilterTextParameter; Parameter."Season Filter Text")
            {
            }
            column(ItemCategoryFilterTextParameter; Parameter."Item Category Filter Text")
            {
            }
            column(MainWaregroupFilterTextParameter; Parameter."Main Waregroup Filter Text")
            {
            }
            column(DivisionFilterTextParameter; Parameter."Division Filter Text")
            {
            }
            column(VendorFilterTextParameter; Parameter."Vendor Filter Text")
            {
            }
            dataitem(Results; "BET FN Results Net Sales Daily")
            {
                DataItemLink = "Request ID" = field("Request ID");
                DataItemTableView = sorting("Rec ID");
                column(RecIDResults; Results."Rec ID")
                {
                }
                column(RequestIDResults; Results."Request ID")
                {
                }
                column(LocationCodeResults; Results."Location Code")
                {
                }
                column(KeyDateResults; Results."Key Date")
                {
                }
                column(InventoryQuantityResults; Results."Inventory Quantity")
                {
                }
                column(InventoryCostAmountResults; Results."Inventory Cost Amount")
                {
                }
                column(KeyDateSalesQuantityCYResults; Results."Key Date Sales Quantity CY")
                {
                }
                column(KeyDateSalesQuantityPYResults; Results."Key Date Sales Quantity PY")
                {
                }
                column(KeyDateNetSalesAmountCYResults; Results."Key Date Net Sales Amount CY")
                {
                }
                column(KeyDateNetSalesAmountPYResults; Results."Key Date Net Sales Amount PY")
                {
                }
                column(KeyDateGrossProfitCYResults; Results."Key Date Gross Profit CY")
                {
                }
                column(KeyDateGrossProfitPYResults; Results."Key Date Gross Profit PY")
                {
                }
                column(MonthSalesQuantityCYResults; Results."Month Sales Quantity CY")
                {
                }
                column(MonthSalesQuantityPYResults; Results."Month Sales Quantity PY")
                {
                }
                column(MonthNetSalesAmountCYResults; Results."Month Net Sales Amount CY")
                {
                }
                column(MonthNetSalesAmountPYResults; Results."Month Net Sales Amount PY")
                {
                }
                column(MonthGrossProfitCYResults; Results."Month Gross Profit CY")
                {
                }
                column(MonthGrossProfitPYResults; Results."Month Gross Profit PY")
                {
                }
                column(YearSalesQuantityCYResults; Results."Year Sales Quantity CY")
                {
                }
                column(YearSalesQuantityPYResults; Results."Year Sales Quantity PY")
                {
                }
                column(YearNetSalesAmountCYResults; Results."Year Net Sales Amount CY")
                {
                }
                column(YearNetSalesAmountPYResults; Results."Year Net Sales Amount PY")
                {
                }
                column(YearGrossProfitCYResults; Results."Year Gross Profit CY")
                {
                }
                column(YearGrossProfitPYResults; Results."Year Gross Profit PY")
                {
                }
                column(LocationName; LocationName)
                {
                }
                column(KeyDateMarginCY; KeyDateMarginCY)
                {
                }
                column(MonthMarginCY; MonthMarginCY)
                {
                }
                column(YearMarginCY; YearMarginCY)
                {
                }
                column(KeyDateMarginPY; KeyDateMarginPY)
                {
                }
                column(MonthMarginPY; MonthMarginPY)
                {
                }
                column(YearMarginPY; YearMarginPY)
                {
                }
                column(TotalKeyDateMarginCY; TotalKeyDateMarginCY)
                {
                }
                column(TotalMonthMarginCY; TotalMonthMarginCY)
                {
                }
                column(TotalYearMarginCY; TotalYearMarginCY)
                {
                }
                column(TotalKeyDateMarginPY; TotalKeyDateMarginPY)
                {
                }
                column(TotalMonthMarginPY; TotalMonthMarginPY)
                {
                }
                column(TotalYearMarginPY; TotalYearMarginPY)
                {
                }

                trigger OnAfterGetRecord()
                var
                    Location: Record Location;
                begin
                    Counter := Counter + 1;

                    //Storage location
                    if Location.Get("Location Code") then
                        LocationName := Location.Name
                    else
                        LocationName := '';

                    //Span
                    KeyDateMarginCY := 0;
                    KeyDateMarginPY := 0;
                    MonthMarginCY := 0;
                    MonthMarginPY := 0;
                    YearMarginCY := 0;
                    YearMarginPY := 0;

                    if ("Key Date Net Sales Amount CY" <> 0) and ("Key Date Gross Profit CY" <> 0) then
                        KeyDateMarginCY := "Key Date Gross Profit CY" / "Key Date Net Sales Amount CY";

                    if ("Key Date Net Sales Amount PY" <> 0) and ("Key Date Gross Profit PY" <> 0) then
                        KeyDateMarginPY := "Key Date Gross Profit PY" / "Key Date Net Sales Amount PY";

                    if ("Month Net Sales Amount CY" <> 0) and ("Month Gross Profit CY" <> 0) then
                        MonthMarginCY := "Month Gross Profit CY" / "Month Net Sales Amount CY";

                    if ("Month Net Sales Amount PY" <> 0) and ("Month Gross Profit PY" <> 0) then
                        MonthMarginPY := "Month Gross Profit PY" / "Month Net Sales Amount PY";

                    if ("Year Net Sales Amount CY" <> 0) and ("Year Gross Profit CY" <> 0) then
                        YearMarginCY := "Year Gross Profit CY" / "Year Net Sales Amount CY";

                    if ("Year Net Sales Amount PY" <> 0) and ("Year Gross Profit PY" <> 0) then
                        YearMarginPY := "Year Gross Profit PY" / "Year Net Sales Amount PY";

                    KeyDateNetSalesAmountCY := KeyDateNetSalesAmountCY + "Key Date Net Sales Amount CY";
                    KeyDateNetSalesAmountPY := KeyDateNetSalesAmountPY + "Key Date Net Sales Amount PY";
                    MonthNetSalesAmountCY := MonthNetSalesAmountCY + "Month Net Sales Amount CY";
                    MonthNetSalesAmountPY := MonthNetSalesAmountPY + "Month Net Sales Amount PY";
                    YearNetSalesAmountCY := YearNetSalesAmountCY + "Year Net Sales Amount CY";
                    YearNetSalesAmountPY := YearNetSalesAmountPY + "Year Net Sales Amount PY";

                    KeyDateGrossProfitCY := KeyDateGrossProfitCY + "Key Date Gross Profit CY";
                    KeyDateGrossProfitPY := KeyDateGrossProfitPY + "Key Date Gross Profit PY";
                    MonthGrossProfitCY := MonthGrossProfitCY + "Month Gross Profit CY";
                    MonthGrossProfitPY := MonthGrossProfitPY + "Month Gross Profit PY";
                    YearGrossProfitCY := YearGrossProfitCY + "Year Gross Profit CY";
                    YearGrossProfitPY := YearGrossProfitPY + "Year Gross Profit PY";

                    //Total span
                    if Counter = NoOfLines then begin
                        if (KeyDateGrossProfitCY <> 0) and (KeyDateNetSalesAmountCY <> 0) then
                            TotalKeyDateMarginCY := KeyDateGrossProfitCY / KeyDateNetSalesAmountCY;

                        if (KeyDateGrossProfitPY <> 0) and (KeyDateNetSalesAmountPY <> 0) then
                            TotalKeyDateMarginPY := KeyDateGrossProfitPY / KeyDateNetSalesAmountPY;

                        if (MonthGrossProfitCY <> 0) and (MonthNetSalesAmountCY <> 0) then
                            TotalMonthMarginCY := MonthGrossProfitCY / MonthNetSalesAmountCY;

                        if (MonthGrossProfitPY <> 0) and (MonthNetSalesAmountPY <> 0) then
                            TotalMonthMarginPY := MonthGrossProfitPY / MonthNetSalesAmountPY;

                        if (YearGrossProfitCY <> 0) and (YearNetSalesAmountCY <> 0) then
                            TotalYearMarginCY := YearGrossProfitCY / YearNetSalesAmountCY;

                        if (YearGrossProfitPY <> 0) and (YearNetSalesAmountPY <> 0) then
                            TotalYearMarginPY := YearGrossProfitPY / YearNetSalesAmountPY;
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    Reset();
                    SetRange("Request ID", BETFNParameterNetSalesDly."Request ID");  //TEST -> Uncomment again
                    //SetRange("Request ID",1);

                    Counter := 0;
                    NoOfLines := Results.Count();
                end;
            }

            trigger OnPreDataItem()
            begin
                Reset();
                SetRange("Request ID", BETFNParameterNetSalesDly."Request ID");  //TEST -> Uncomment again
                //SetRange("Request ID",1);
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
                    field("Key Date"; KeyDate)
                    {
                        ApplicationArea = All;
                        Caption = 'Key Date';
                        NotBlank = true;
                        ToolTip = 'Specifies the value of the Key Date field.';
                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckStartDate(KeyDate);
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
    }

    labels
    {
        BrandFilterLbl = 'Brand Filter';
        CostAmountLbl = 'Cost Amt.';
        CurrentYearLbl = 'CY';
        CustomerFilterLbl = 'Customer Filter';
        DayLbl = 'Day';
        DivisionFilterLbl = 'Division Filter';
        EvaluationPeriodLbl = 'Evaluation Period';
        ForecastLbl = 'Forecast';
        GrossProfitLbl = 'GP';
        IDLbl = 'ID';
        InventoryLbl = 'Inventory';
        ItemCategoryFilterLbl = 'Item Category Filter';
        ItemFilterLbl = 'Item Filter';
        LocationLbl = 'Location';
        LocationFilterLbl = 'Location Filter';
        MainWaregroupFilterLbl = 'Main Waregroup Filter';
        MarginLbl = 'Margin';
        MonthLbl = 'Month';
        NetSalesLbl = 'Net Sales';
        OfLbl = 'of';
        OverallLbl = 'Overall';
        PageLbl = 'Page';
        PiecesLbl = 'Pieces';
        PlanLbl = 'Plan';
        PrevYearLbl = 'PY';
        QuantityLbl = 'Qty.';
        SalesLbl = 'Sales';
        SalesAmountLbl = 'Sales';
        SeasonFilterLbl = 'Season Filter';
        TEURLbl = 'TEUR';
        TotalLbl = 'Total';
        VendorFilterLbl = 'Vendor Filter';
        YearLbl = 'Year';
    }

    trigger OnPostReport()
    begin
        //TEST -> Uncomment again
        //ResultsNetSalesDaily.SetRange("Request ID",ParamNetSalesDaily."Request ID");
        //ResultsNetSalesDaily.DeleteAll();
        //TEST -> Uncomment again
    end;

    trigger OnPreReport()
    var
        BETFNOLAPMgtCodeunit: Codeunit "BET FN OLAP Mgt";
        InventoryDate: Date;
        StartDate: Date;
        ComapnyTxt: Label 'Company';
    begin
        ListID := 0;
        RequestID := 0;
        ReportName := CurrReport.ObjectId();
        ReportName := DelStr(ReportName, 1, 7);
        CompanyName := StrSubstNo('%1: %2', ComapnyTxt, CompanyName());
        ServerName := StrSubstNo('%1', WorkDate());

        //Proof setup table of required fields
        BETFNOLAPSetup.Get();
        BETFNOLAPSetup.TestField("OLEDB User");
        BETFNOLAPSetup.TestField("OLEDB PW");
        BETFNOLAPSetup.TestField("Connection Timeout");
        BETFNOLAPSetup.TestField("Command Timeout");

        //Control characters for replacement of inverted commas
        Apostrophe := 39;

        if KeyDate = 0D then
            KeyDate := WorkDate();

        //Date texts
        KeyDateText := GetDayText(KeyDate);
        KeyDateMonthText := GetMonthText(KeyDate);
        KeyDateYearText := GetYearText(KeyDate);

        StartDate := CalcDate('<CY-1Y+1D>', KeyDate);
        InventoryDate := CalcDate('<CM-1M+1D>', KeyDate);
        EvaluationPeriodText := StrSubstNo('%1 - %2', StartDate, KeyDate);
        InventoryDateText := Format(InventoryDate);

        //Creation of new record in parameter table
        BETFNParameterNetSalesDly.Reset();
        BETFNParameterNetSalesDly.ReadIsolation := BETFNParameterNetSalesDly.ReadIsolation::UpdLock;

        if BETFNParameterNetSalesDly.FindLast() then
            RequestID := BETFNParameterNetSalesDly."Request ID";

        RequestID := RequestID + 1;

        BETFNParameterNetSalesDly.Init();
        BETFNParameterNetSalesDly."Request ID" := RequestID;
        BETFNParameterNetSalesDly."List ID" := ListID;
        BETFNParameterNetSalesDly."Key Date" := KeyDate;
        BETFNParameterNetSalesDly."Brand Filter Text" := DelChr(BrandFilterText, '=', Format(Apostrophe));
        BETFNParameterNetSalesDly."Division Filter Text" := DelChr(DivisionFilterText, '=', Format(Apostrophe));
        BETFNParameterNetSalesDly."Item Filter Text" := DelChr(ItemFilterText, '=', Format(Apostrophe));
        BETFNParameterNetSalesDly."Item Category Filter Text" := DelChr(ItemCategoryFilterText, '=', Format(Apostrophe));
        BETFNParameterNetSalesDly."Location Filter Text" := DelChr(LocationFilterText, '=', Format(Apostrophe));
        BETFNParameterNetSalesDly."Main Waregroup Filter Text" := DelChr(MainWaregroupFilterText, '=', Format(Apostrophe));
        BETFNParameterNetSalesDly."Season Filter Text" := DelChr(SeasonFilterText, '=', Format(Apostrophe));
        BETFNParameterNetSalesDly."Vendor Filter Text" := DelChr(VendorFilterText, '=', Format(Apostrophe));
        BETFNParameterNetSalesDly.Insert();

        //Triggering trigger
        BETFNParameterNetSalesDly.Processed := true;
        BETFNParameterNetSalesDly.Modify();

        //TEST --> Comment out again!!!!!!!!!!!!!!!!!!!!!!!!!!
        BETFNOLAPMgtCodeunit.FillTable5407663WithRandomValues(RequestID);
        //TEST --> Comment out again!!!!!!!!!!!!!!!!!!!!!!!!!!
    end;

    var
        // ResultsNetSalesDaily: Record "Results Net Sales Daily";
        BETFNOLAPSetup: Record "BET FN OLAP Setup";
        BETFNParameterNetSalesDly: Record "BET FN Parameter Net Sales Dly";
        BETFNOLAPMgt: Codeunit "BET FN OLAP Mgt";
        Apostrophe: Char;
        KeyDate: Date;
        KeyDateGrossProfitCY: Decimal;
        KeyDateGrossProfitPY: Decimal;
        KeyDateMarginCY: Decimal;
        KeyDateMarginPY: Decimal;
        KeyDateNetSalesAmountCY: Decimal;
        KeyDateNetSalesAmountPY: Decimal;
        MonthGrossProfitCY: Decimal;
        MonthGrossProfitPY: Decimal;
        MonthMarginCY: Decimal;
        MonthMarginPY: Decimal;
        MonthNetSalesAmountCY: Decimal;
        MonthNetSalesAmountPY: Decimal;
        TotalKeyDateMarginCY: Decimal;
        TotalKeyDateMarginPY: Decimal;
        TotalMonthMarginCY: Decimal;
        TotalMonthMarginPY: Decimal;
        TotalYearMarginCY: Decimal;
        TotalYearMarginPY: Decimal;
        YearGrossProfitCY: Decimal;
        YearGrossProfitPY: Decimal;
        YearMarginCY: Decimal;
        YearMarginPY: Decimal;
        YearNetSalesAmountCY: Decimal;
        YearNetSalesAmountPY: Decimal;
        Counter: Integer;
        ListID: Integer;
        NoOfLines: Integer;
        RequestID: Integer;
        CompanyName: Text;
        EvaluationPeriodText: Text;
        InventoryDateText: Text;
        KeyDateMonthText: Text;
        KeyDateText: Text;
        KeyDateYearText: Text;
        LocationName: Text;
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

    local procedure GetDayText(KeyDateParam: Date) DayText: Text
    var
        PYDayDate: Date;
        CYWeekdayNo: Integer;
        CYWeekNo: Integer;
        CYYearNo: Integer;
        PYYearNo: Integer;
    begin
        //Determine current day of the week
        CYWeekdayNo := Date2DWY(KeyDateParam, 1);
        CYWeekNo := Date2DWY(KeyDateParam, 2);
        CYYearNo := Date2DWY(KeyDateParam, 3);

        //Determine prior year
        PYYearNo := CYYearNo - 1;

        //Date of record date  from prior year
        PYDayDate := DWY2Date(CYWeekdayNo, CYWeekNo, PYYearNo);

        //Text output
        DayText := StrSubstNo('%1 (%2)', KeyDate, PYDayDate);
    end;

    local procedure GetMonthText(KeyDateParam: Date) WeekText: Text
    var
        CYEndDate: Date;
        CYStartDate: Date;
        PYEndDate: Date;
        PYStartDate: Date;
        CYEndMonthDayNo: Integer;
        CYEndWeekDayNo: Integer;
        CYEndWeekNo: Integer;
        CYMonthNo: Integer;
        CYStartWeekDayNo: Integer;
        CYStartWeekNo: Integer;
        CYYearNo: Integer;
        PYYearNo: Integer;
    begin
        //Determine start date of current month
        CYMonthNo := Date2DMY(KeyDateParam, 2);
        CYYearNo := Date2DMY(KeyDateParam, 3);
        CYStartDate := DMY2Date(1, CYMonthNo, CYYearNo);

        //Determine end date of current month
        CYEndMonthDayNo := Date2DMY(KeyDateParam, 1);
        CYEndDate := DMY2Date(CYEndMonthDayNo, CYMonthNo, CYYearNo);

        //Determine the weekday and week of the start date in current year
        CYStartWeekDayNo := Date2DWY(CYStartDate, 1);
        CYStartWeekNo := Date2DWY(CYStartDate, 2);

        //Dtermine weekday and week of th end date in the current year
        CYEndWeekDayNo := Date2DWY(KeyDateParam, 1);
        CYEndWeekNo := Date2DWY(KeyDateParam, 2);

        //Determine start and end date of the prior  year month
        PYYearNo := CYYearNo - 1;
        PYStartDate := DWY2Date(CYStartWeekDayNo, CYStartWeekNo, PYYearNo);
        PYEndDate := DWY2Date(CYEndWeekDayNo, CYEndWeekNo, PYYearNo);

        //Text output
        WeekText := StrSubstNo('%1 - %2 (%3 - %4)', CYStartDate, CYEndDate, PYStartDate, PYEndDate);
    end;

    local procedure GetYearText(KeyDateParam: Date) YearText: Text
    var
        CYEndDate: Date;
        CYStartDate: Date;
        PYEndDate: Date;
        PYStartDate: Date;
        CYEndMonthDayNo: Integer;
        CYEndMonthNo: Integer;
        CYEndWeekDayNo: Integer;
        CYEndWeekNo: Integer;
        CYYearNo: Integer;
        PYYearNo: Integer;
    begin
        //Determine end date of the current month
        CYEndMonthDayNo := Date2DMY(KeyDateParam, 1);
        CYEndMonthNo := Date2DMY(KeyDateParam, 2);
        CYYearNo := Date2DMY(KeyDateParam, 3);
        CYEndDate := DMY2Date(CYEndMonthDayNo, CYEndMonthNo, CYYearNo);

        //Determine start date of the current month
        CYStartDate := DMY2Date(1, 1, CYYearNo);

        //Determine weekday and week of the end day in the current year
        CYEndWeekDayNo := Date2DWY(KeyDateParam, 1);
        CYEndWeekNo := Date2DWY(KeyDateParam, 2);

        //Determine start and end date of the prior year
        PYYearNo := CYYearNo - 1;
        PYStartDate := CalcDate('<CD-52W>', CYStartDate);
        PYEndDate := DWY2Date(CYEndWeekDayNo, CYEndWeekNo, PYYearNo);

        //Text output
        YearText := StrSubstNo('%1 - %2 (%3 - %4)', CYStartDate, CYEndDate, PYStartDate, PYEndDate);
    end;
}

