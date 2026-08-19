/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
report 5407618 "BET FN Daily Sales Comparison"
{
    ApplicationArea = All;
    UsageCategory = None;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/DailySalesComparison.rdlc';
    Caption = 'Daily Sales Comparison';
    Extensible = true;
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    Permissions = tabledata "BET FN OLAP Setup" = r,
        tabledata "BET FN Param Dly Sales Cmpsn" = rmi,
        tabledata "BET FN Results Dly Sales Cmpsn" = d,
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
        }
        dataitem(Parameter; "BET FN Param Dly Sales Cmpsn")
        {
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
            column(EvaluationPeriodTextParameter; EvaluationPeriodText)
            {
            }
            dataitem(Results; "BET FN Results Dly Sales Cmpsn")
            {
                column(RecIDResults; Results."Rec ID")
                {
                }
                column(RequestIDResults; Results."Request ID")
                {
                }
                column(LocationCodeResults; Results."Loc. Code")
                {
                }
                column(DateCYResults; Results."Date CY")
                {
                }
                column(NetSalesAmountCYResults; Results."Net Sales Amount CY")
                {
                }
                column(NetSalesAmountPYResults; Results."Net Sales Amount PY")
                {
                }
                column(SalesGrossProfitCYResults; Results."Sales Gross Profit CY")
                {
                }
                column(SalesGrossProfitPYResults; Results."Sales Gross Profit PY")
                {
                }
                column(DayTextResults; DayText)
                {
                }
                column(DayNoResults; DayNo)
                {
                }
                column(WeekNoResults; WeekNo)
                {
                }
                column(MonthNoResults; MonthNo)
                {
                }
                column(YearNoResults; YearNo)
                {
                }
                column(LocationNameResults; LocationName)
                {
                }

                trigger OnAfterGetRecord()
                var
                    Location: Record Location;
                    WeekDayNo: Integer;
                    FridayLbl: Label 'Fri';
                    MondayLbl: Label 'Mon';
                    SaturdayLbl: Label 'Sat';
                    SundayLbl: Label 'Sun';
                    ThursdayLbl: Label 'Thu';
                    TuesdayLbl: Label 'Tue';
                    WednesdayLbl: Label 'Wed';
                begin
                    //Date texts
                    DayNo := 0;
                    MonthNo := 0;
                    YearNo := 0;
                    WeekNo := 0;

                    DayNo := Date2DMY("Date CY", 1);
                    MonthNo := Date2DMY("Date CY", 2);
                    YearNo := Date2DMY("Date CY", 3);

                    WeekNo := Date2DWY("Date CY", 2);
                    WeekDayNo := Date2DWY("Date CY", 1);

                    case WeekDayNo of
                        1:
                            DayText := MondayLbl;
                        2:
                            DayText := TuesdayLbl;
                        3:
                            DayText := WednesdayLbl;
                        4:
                            DayText := ThursdayLbl;
                        5:
                            DayText := FridayLbl;
                        6:
                            DayText := SaturdayLbl;
                        7:
                            DayText := SundayLbl;
                    end;

                    if Location.Get("Loc. Code") then
                        LocationName := Location.Name
                    else
                        LocationName := '';
                end;

                trigger OnPreDataItem()
                begin
                    Reset();
                    //SetRange("Request ID",ParamDailySalesComparison."Request ID"); //TEST --> Uncomment again!!!!!!!!!!!!!!!!!!!!!!!!!!
                    SetRange("Request ID", 1); //TEST --> Comment out again!!!!!!!!!!!!!!!!!!!!!!!!!!
                end;
            }

            trigger OnPreDataItem()
            begin
                Reset();
                //SetRange("Request ID",ParamDailySalesComparison."Request ID"); //TEST --> Uncomment again!!!!!!!!!!!!!!!!!!!!!!!!!!
                SetRange("Request ID", 1); //TEST --> Comment out again!!!!!!!!!!!!!!!!!!!!!!!!!!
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
                        Caption = 'From';
                        NotBlank = true;
                        ToolTip = 'Specifies the value of the From field.';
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
        AccumulatedLbl = 'accumulated';
        BrandFilterLbl = 'Brand Filter';
        ChangeLbl = '+/-%';
        CompareLbl = 'Compare';
        CYLbl = 'CY';
        DaysLbl = 'Days';
        DivisionFilterLbl = 'Division Filter';
        EvaluationPeriodLbl = 'Evaluation Period';
        GrossProfitLbl = 'Gross Profit';
        ItemCategoryFilterLbl = 'Item Category Filter';
        ItemFilterLbl = 'Item Filter';
        LocationFilterLbl = 'Location Filter';
        MainWaregroupFilterLbl = 'Main Waregroup Filter';
        NetSalesLbl = 'Net Sales';
        OfLbl = 'of';
        OverallLbl = 'Overall';
        PageLbl = 'Page';
        PYLbl = 'PY';
        SeasonFilterLbl = 'Season Filter';
        SumLbl = 'Sum';
        VendorFilterLbl = 'Vendor Filter';
        WeekLbl = 'Week';
        AvgDailyNetSalesLbl = 'Avg. Net Sales Daily';
        RunMonthNetSalesLbl = 'Running Net Sales Month';
        YearNetSalesLbl = 'Net Sales Year';
    }

    trigger OnPostReport()
    begin
        BETFNResultsDlySalesCmpsn.SetRange("Request ID", BETFNParamDlySalesCmpsn."Request ID");
        BETFNResultsDlySalesCmpsn.DeleteAll();
    end;

    trigger OnPreReport()
    var
        BETFNOLAPMgtCodeunit: Codeunit "BET FN OLAP Mgt";
        StartDate: Date;
        CompanyLbl: Label 'Company';
    begin
        ListID := 0;
        RequestID := 0;
        ReportName := CurrReport.ObjectId();
        ReportName := DelStr(ReportName, 1, 7);
        CompanyName := StrSubstNo('%1: %2', CompanyLbl, CompanyName());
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

        StartDate := CalcDate('<CM-1M+1D>', KeyDate);
        EvaluationPeriodText := StrSubstNo('%1 - %2', StartDate, KeyDate);

        //New creation of record in parameter table 
        BETFNParamDlySalesCmpsn.Reset();
        BETFNParamDlySalesCmpsn.ReadIsolation := BETFNParamDlySalesCmpsn.ReadIsolation::UpdLock;

        if BETFNParamDlySalesCmpsn.FindLast() then
            RequestID := BETFNParamDlySalesCmpsn."Request ID";

        RequestID := RequestID + 1;

        BETFNParamDlySalesCmpsn.Init();
        BETFNParamDlySalesCmpsn."Request ID" := RequestID;
        BETFNParamDlySalesCmpsn."List ID" := ListID;
        BETFNParamDlySalesCmpsn."Key Date" := KeyDate;
        BETFNParamDlySalesCmpsn."Brand Filter Text" := DelChr(BrandFilterText, '=', Format(Apostrophe));
        BETFNParamDlySalesCmpsn."Division Filter Text" := DelChr(DivisionFilterText, '=', Format(Apostrophe));
        BETFNParamDlySalesCmpsn."Item Filter Text" := DelChr(ItemFilterText, '=', Format(Apostrophe));
        BETFNParamDlySalesCmpsn."Item Category Filter Text" := DelChr(ItemCategoryFilterText, '=', Format(Apostrophe));
        BETFNParamDlySalesCmpsn."Location Filter Text" := DelChr(LocationFilterText, '=', Format(Apostrophe));
        BETFNParamDlySalesCmpsn."Main Waregroup Filter Text" := DelChr(MainWaregroupFilterText, '=', Format(Apostrophe));
        BETFNParamDlySalesCmpsn."Season Filter Text" := DelChr(SeasonFilterText, '=', Format(Apostrophe));
        BETFNParamDlySalesCmpsn."Vendor Filter Text" := DelChr(VendorFilterText, '=', Format(Apostrophe));
        BETFNParamDlySalesCmpsn.Insert();

        //Triggering Trigger
        BETFNParamDlySalesCmpsn.Processed := true;
        BETFNParamDlySalesCmpsn.Modify();

        //TEST --> Comment out again!!!!!!!!!!!!!!!!!!!!!!!!!!
        BETFNOLAPMgtCodeunit.FillTable5407659WithRandomValues(RequestID);
        //TEST --> Comment out again!!!!!!!!!!!!!!!!!!!!!!!!!!
    end;

    var
        BETFNOLAPSetup: Record "BET FN OLAP Setup";
        BETFNParamDlySalesCmpsn: Record "BET FN Param Dly Sales Cmpsn";
        BETFNResultsDlySalesCmpsn: Record "BET FN Results Dly Sales Cmpsn";
        BETFNOLAPMgt: Codeunit "BET FN OLAP Mgt";
        Apostrophe: Char;
        KeyDate: Date;
        DayNo: Integer;
        ListID: Integer;
        MonthNo: Integer;
        RequestID: Integer;
        WeekNo: Integer;
        YearNo: Integer;
        CompanyName: Text;
        DayText: Text;
        EvaluationPeriodText: Text;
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
}