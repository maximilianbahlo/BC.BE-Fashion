/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
report 5407618 "BET FN Daily Sales Comparison"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/DailySalesComparison.rdlc';
    Caption = 'Daily Sales Comparison';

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
        }
        dataitem(Parameter; "BET FN Param Dly Sales Cmpsn")
        {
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
            column(EvaluationPeriodText_Parameter; EvaluationPeriodText_G)
            {
            }
            dataitem(Results; "BET FN Results Dly Sales Cmpsn")
            {
                column(RecID_Results; Results."Rec ID")
                {
                }
                column(RequestID_Results; Results."Request ID")
                {
                }
                column(LocationCode_Results; Results."Location Code")
                {
                }
                column(DateCY_Results; Results."Date CY")
                {
                }
                column(NetSalesAmountCY_Results; Results."Net Sales Amount CY")
                {
                }
                column(NetSalesAmountPY_Results; Results."Net Sales Amount PY")
                {
                }
                column(SalesGrossProfitCY_Results; Results."Sales Gross Profit CY")
                {
                }
                column(SalesGrossProfitPY_Results; Results."Sales Gross Profit PY")
                {
                }
                column(DayText_Results; DayText_G)
                {
                }
                column(DayNo_Results; DayNo_G)
                {
                }
                column(WeekNo_Results; WeekNo_G)
                {
                }
                column(MonthNo_Results; MonthNo_G)
                {
                }
                column(YearNo_Results; YearNo_G)
                {
                }
                column(LocationName_Results; LocationName_G)
                {
                }

                trigger OnAfterGetRecord()
                var
                    Location_LT: Record Location;
                    WeekDayNo_L: Integer;
                    MondayLbl: Label 'Mon';
                    TuesdayLbl: Label 'Tue';
                    WednesdayLbl: Label 'Wed';
                    ThursdayLbl: Label 'Thu';
                    FridayLbl: Label 'Fri';
                    SaturdayLbl: Label 'Sat';
                    SundayLbl: Label 'Sun';
                begin
                    //Datumstexte
                    DayNo_G := 0;
                    MonthNo_G := 0;
                    YearNo_G := 0;
                    WeekNo_G := 0;

                    DayNo_G := Date2DMY("Date CY", 1);
                    MonthNo_G := Date2DMY("Date CY", 2);
                    YearNo_G := Date2DMY("Date CY", 3);

                    WeekNo_G := Date2DWY("Date CY", 2);
                    WeekDayNo_L := Date2DWY("Date CY", 1);

                    case WeekDayNo_L of
                        1:
                            DayText_G := MondayLbl;
                        2:
                            DayText_G := TuesdayLbl;
                        3:
                            DayText_G := WednesdayLbl;
                        4:
                            DayText_G := ThursdayLbl;
                        5:
                            DayText_G := FridayLbl;
                        6:
                            DayText_G := SaturdayLbl;
                        7:
                            DayText_G := SundayLbl;
                    end;

                    if Location_LT.Get("Location Code") then
                        LocationName_G := Location_LT.Name
                    else
                        LocationName_G := '';
                end;

                trigger OnPreDataItem()
                begin
                    Reset();
                    //SETRANGE("Request ID",ParamDailySalesComparison_GT."Request ID"); //TEST --> wieder einkommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!
                    SetRange("Request ID", 1); //TEST --> wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!
                end;
            }

            trigger OnPreDataItem()
            begin
                Reset();
                //SETRANGE("Request ID",ParamDailySalesComparison_GT."Request ID"); //TEST --> wieder einkommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!
                SetRange("Request ID", 1); //TEST --> wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!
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
                        Caption = 'From';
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
                    field(Item; ItemFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Item';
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
        Accumulated_Lbl = 'accumulated';
        BrandFilter_Lbl = 'Brand Filter';
        Change_Lbl = '+/-%';
        Compare_Lbl = 'Compare';
        CY_Lbl = 'CY';
        Days_Lbl = 'Days';
        DivisionFilter_Lbl = 'Division Filter';
        EvaluationPeriod_Lbl = 'Evaluation Period';
        GrossProfit_Lbl = 'Gross Profit';
        ItemCategoryFilter_Lbl = 'Item Category Filter';
        ItemFilter_Lbl = 'Item Filter';
        LocationFilter_Lbl = 'Location Filter';
        MainWaregroupFilter_Lbl = 'Main Waregroup Filter';
        NetSales_Lbl = 'Net Sales';
        Of_Lbl = 'of';
        Overall_Lbl = 'Overall';
        Page_Lbl = 'Page';
        PY_Lbl = 'PY';
        SeasonFilter_Lbl = 'Season Filter';
        Sum_Lbl = 'Sum';
        VendorFilter_Lbl = 'Vendor Filter';
        Week_Lbl = 'Week';
        AvgDailyNetSales_Lbl = 'Avg. Net Sales Daily';
        RunMonthNetSales_Lbl = 'Running Net Sales Month';
        YearNetSales_Lbl = 'Net Sales Year';
    }

    trigger OnPostReport()
    begin
        ResultsDailySalesComparison_GT.SetRange("Request ID", ParamDailySalesComparison_GT."Request ID");
        ResultsDailySalesComparison_GT.DeleteAll();
    end;

    trigger OnPreReport()
    var
        OLAPManagement_LC: Codeunit "BET FN OLAP Mgt";
        StartDate_L: Date;
        CompanyLbl: Label 'Company';
    begin
        RequestID_G := 0;
        ReportName_G := CurrReport.ObjectId();
        ReportName_G := DelStr(ReportName_G, 1, 7);
        CompanyName_G := StrSubstNo('%1: %2', CompanyLbl, CompanyName());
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

        StartDate_L := CalcDate('<CM-1M+1D>', KeyDate_G);
        EvaluationPeriodText_G := StrSubstNo('%1 - %2', StartDate_L, KeyDate_G);

        //neuen Datensatz in Parametertabelle anlegen
        ParamDailySalesComparison_GT.Reset();
        ParamDailySalesComparison_GT.LockTable();
        if ParamDailySalesComparison_GT.FindLast() then
            RequestID_G := ParamDailySalesComparison_GT."Request ID";
        RequestID_G := RequestID_G + 1;

        ParamDailySalesComparison_GT.Init();
        ParamDailySalesComparison_GT."Request ID" := RequestID_G;
        ParamDailySalesComparison_GT."List ID" := ListID_G;
        ParamDailySalesComparison_GT."Key Date" := KeyDate_G;
        ParamDailySalesComparison_GT."Brand Filter Text" := DelChr(BrandFilterText_G, '=', Format(Apostrophe_G));
        ParamDailySalesComparison_GT."Division Filter Text" := DelChr(DivisionFilterText_G, '=', Format(Apostrophe_G));
        ParamDailySalesComparison_GT."Item Filter Text" := DelChr(ItemFilterText_G, '=', Format(Apostrophe_G));
        ParamDailySalesComparison_GT."Item Category Filter Text" := DelChr(ItemCategoryFilterText_G, '=', Format(Apostrophe_G));
        ParamDailySalesComparison_GT."Location Filter Text" := DelChr(LocationFilterText_G, '=', Format(Apostrophe_G));
        ParamDailySalesComparison_GT."Main Waregroup Filter Text" := DelChr(MainWaregroupFilterText_G, '=', Format(Apostrophe_G));
        ParamDailySalesComparison_GT."Season Filter Text" := DelChr(SeasonFilterText_G, '=', Format(Apostrophe_G));
        ParamDailySalesComparison_GT."Vendor Filter Text" := DelChr(VendorFilterText_G, '=', Format(Apostrophe_G));
        ParamDailySalesComparison_GT.Insert();

        //Trigger ansteuern
        ParamDailySalesComparison_GT.Processed := true;
        ParamDailySalesComparison_GT.Modify();

        //TEST --> wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!
        OLAPManagement_LC.FillTable5407659WithRandomValues(RequestID_G);
        //TEST --> wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!
    end;

    var
        ParamDailySalesComparison_GT: Record "BET FN Param Dly Sales Cmpsn";
        ResultsDailySalesComparison_GT: Record "BET FN Results Dly Sales Cmpsn";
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
        KeyDate_G: Date;
        DayText_G: Text;
        DayNo_G: Integer;
        WeekNo_G: Integer;
        MonthNo_G: Integer;
        YearNo_G: Integer;
        LocationName_G: Text;
        EvaluationPeriodText_G: Text;

    [Scope('OnPrem')]
    procedure SetListID(ListID_P: Integer)
    begin
        ListID_G := ListID_P;
    end;
}

