report 5079382 "Dyn. List Outstanding Orders"
{
    // BEDAV FD 29.04.16 FilterColour_G Text30 -> Text35
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/DynListOutstandingOrders.rdlc';

    Caption = 'Dyn. List Outstanding Orders';

    dataset
    {
        dataitem("Integer"; "Integer")
        {
            DataItemTableView = SORTING(Number);
            column(USERID; UserId())
            {
            }
            column(CompName_G; CompName_G)
            {
            }
            column(FORMAT_TODAY_0_4____________FORMAT_TIME_; Format(Today(), 0, 4) + ' / ' + Format(Time()))
            {
            }
            column(GesamtFiltertext_G; GesamtFiltertext_G)
            {
            }
            column(FORMAT_StartDate_G_; Format(StartDate_G))
            {
            }
            column(FORMAT_Periods_G_; Format(Periods_G))
            {
            }
            column(FORMAT_ToCalculate_G_; Format(ToCalculate_G))
            {
            }
            column(TextArray_G_1_1_; TextArray_G[1, 1])
            {
            }
            column(TextArray_G_1_2_; TextArray_G[1, 2])
            {
            }
            column(TextArray_G_1_4_; TextArray_G[1, 4])
            {
            }
            column(TextArray_G_1_3_; TextArray_G[1, 3])
            {
            }
            column(TextArray_G_1_6_; TextArray_G[1, 6])
            {
            }
            column(TextArray_G_1_5_; TextArray_G[1, 5])
            {
            }
            column(TextArray_G_1_8_; TextArray_G[1, 8])
            {
            }
            column(TextArray_G_1_7_; TextArray_G[1, 7])
            {
            }
            column(TextArray_G_1_9_; TextArray_G[1, 9])
            {
            }
            column(LevelText_G; LevelText_G)
            {
            }
            column(TextArray_G_3_1_; TextArray_G[3, 1])
            {
            }
            column(TextArray_G_3_2_; TextArray_G[3, 2])
            {
            }
            column(TextArray_G_3_4_; TextArray_G[3, 4])
            {
            }
            column(TextArray_G_3_3_; TextArray_G[3, 3])
            {
            }
            column(TextArray_G_3_6_; TextArray_G[3, 6])
            {
            }
            column(TextArray_G_3_5_; TextArray_G[3, 5])
            {
            }
            column(TextArray_G_3_7_; TextArray_G[3, 7])
            {
            }
            column(TextArray_G_3_8_; TextArray_G[3, 8])
            {
            }
            column(TextArray_G_3_9_; TextArray_G[3, 9])
            {
            }
            column(TextArray_G_3_8__Control1117300081; TextArray_G[3, 8])
            {
            }
            column(TextArray_G_3_7__Control1117300082; TextArray_G[3, 7])
            {
            }
            column(TextArray_G_3_6__Control1117300084; TextArray_G[3, 6])
            {
            }
            column(TextArray_G_3_5__Control1117300087; TextArray_G[3, 5])
            {
            }
            column(TextArray_G_3_4__Control1117300089; TextArray_G[3, 4])
            {
            }
            column(TextArray_G_3_3__Control1117300090; TextArray_G[3, 3])
            {
            }
            column(TextArray_G_3_2__Control1117300093; TextArray_G[3, 2])
            {
            }
            column(TextArray_G_3_1__Control1117300094; TextArray_G[3, 1])
            {
            }
            column(TextArray_G_3_9__Control1117300096; TextArray_G[3, 9])
            {
            }
            column(Gesamtsumme_; 'Gesamtsumme')
            {
            }
            column(Dynamic_List_Outstanding_OrdersCaption; Dynamic_List_Outstanding_OrdersCaptionLbl)
            {
            }
            column(Example_EvaluationCaption; Example_EvaluationCaptionLbl)
            {
            }
            column(BEDAV_Microsoft_Dynamics_NAV_FashionCaption; BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl)
            {
            }
            column(Outstanding_Orders_sorted_by_shipping_periodCaption; Outstanding_Orders_sorted_by_shipping_periodCaptionLbl)
            {
            }
            column(Location_Vendor_Inv__Posting_Group__Division__Main_Waregroup__Item_CategoryCaption; Location_Vendor_Inv__Posting_Group__Division__Main_Waregroup__Item_CategoryCaptionLbl)
            {
            }
            column(On_two_levels_values_can_be_listed_by_following_criteria_Caption; On_two_levels_values_can_be_listed_by_following_criteria_CaptionLbl)
            {
            }
            column(V6_periods__day__week__month__quarter__year__and_before_and_after_are_shownCaption; V6_periods__day__week__month__quarter__year__and_before_and_after_are_shownCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Dynamic_List_Outstanding_OrdersCaption_Control1117300156; Dynamic_List_Outstanding_OrdersCaption_Control1117300156Lbl)
            {
            }
            column(Starting_Date_Caption; Starting_Date_CaptionLbl)
            {
            }
            column(Period_TypeCaption; Period_TypeCaptionLbl)
            {
            }
            column(Shown_Caption; Shown_CaptionLbl)
            {
            }
            column(V99_999_999Caption; V99_999_999CaptionLbl)
            {
            }
            column(V99_99Caption; V99_99CaptionLbl)
            {
            }
            column(V999_999Caption; V999_999CaptionLbl)
            {
            }
            column(V99_999_999Caption_Control1117300135; V99_999_999Caption_Control1117300135Lbl)
            {
            }
            column(V99_999_999Caption_Control1117300136; V99_999_999Caption_Control1117300136Lbl)
            {
            }
            column(V99_99Caption_Control1117300137; V99_99Caption_Control1117300137Lbl)
            {
            }
            column(V999_999Caption_Control1117300138; V999_999Caption_Control1117300138Lbl)
            {
            }
            column(V99_999_999Caption_Control1117300139; V99_999_999Caption_Control1117300139Lbl)
            {
            }
            column(V99_999_999Caption_Control1117300140; V99_999_999Caption_Control1117300140Lbl)
            {
            }
            column(V99_99Caption_Control1117300141; V99_99Caption_Control1117300141Lbl)
            {
            }
            column(V999_9Caption; V999_9CaptionLbl)
            {
            }
            column(V99_999_999Caption_Control1117300143; V99_999_999Caption_Control1117300143Lbl)
            {
            }
            column(V999_999Caption_Control1117300144; V999_999Caption_Control1117300144Lbl)
            {
            }
            column(abcdefghijklmnopqrstuvwxyzCaption; abcdefghijklmnopqrstuvwxyzCaptionLbl)
            {
            }
            column(PeriodsCaption; PeriodsCaptionLbl)
            {
            }
            column(Grouping_LevelCaption; Grouping_LevelCaptionLbl)
            {
            }
            column(Reporting_LevelCaption; Reporting_LevelCaptionLbl)
            {
            }
            column(Integer_Number; Number)
            {
            }
            dataitem(Ganzzahl2; "Integer")
            {
                DataItemTableView = SORTING(Number);
                column(LevelText_G_Control1117300194; LevelText_G)
                {
                }
                column(TextArray_G_3_8__Control1117300040; TextArray_G[3, 8])
                {
                }
                column(TextArray_G_3_7__Control1117300041; TextArray_G[3, 7])
                {
                }
                column(TextArray_G_3_6__Control1117300043; TextArray_G[3, 6])
                {
                }
                column(TextArray_G_3_5__Control1117300047; TextArray_G[3, 5])
                {
                }
                column(TextArray_G_3_4__Control1117300049; TextArray_G[3, 4])
                {
                }
                column(TextArray_G_3_3__Control1117300050; TextArray_G[3, 3])
                {
                }
                column(TextArray_G_3_2__Control1117300052; TextArray_G[3, 2])
                {
                }
                column(TextArray_G_3_1__Control1117300054; TextArray_G[3, 1])
                {
                }
                column(TextArray_G_3_9__Control1117300077; TextArray_G[3, 9])
                {
                }
                column(Summe_; 'Summe')
                {
                }
                column(TextArray_G_3_8__Control1117300057; TextArray_G[3, 8])
                {
                }
                column(TextArray_G_3_7__Control1117300058; TextArray_G[3, 7])
                {
                }
                column(TextArray_G_3_6__Control1117300060; TextArray_G[3, 6])
                {
                }
                column(TextArray_G_3_5__Control1117300063; TextArray_G[3, 5])
                {
                }
                column(TextArray_G_3_4__Control1117300065; TextArray_G[3, 4])
                {
                }
                column(TextArray_G_3_3__Control1117300066; TextArray_G[3, 3])
                {
                }
                column(TextArray_G_3_2__Control1117300068; TextArray_G[3, 2])
                {
                }
                column(TextArray_G_3_1__Control1117300070; TextArray_G[3, 1])
                {
                }
                column(TextArray_G_3_9__Control1117300079; TextArray_G[3, 9])
                {
                }
                column(Ganzzahl2_Number; Number)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    Window_G.Update(2, Round(Number / Ges2_G * 10000, 1));
                    if not FirstRecord2_G then
                        case Dataitem_G of
                            Dataitem_G::Lagerort:
                                begin
                                    Location2_GT.Next();
                                    SetFilterLocation(Location2_GT.Code);
                                end;
                            Dataitem_G::Kreditor:
                                begin
                                    Vendor2_GT.Next();
                                    SetFilterVendor(Vendor2_GT."No.");
                                end;
                            Dataitem_G::Bereich:
                                begin
                                    InventoryPostingGroup2_GT.Next();
                                    SetFilterInvPostGroup(InventoryPostingGroup2_GT.Code);
                                end;
                            Dataitem_G::Abteilung:
                                begin
                                    Division2_GT.Next();
                                    SetFilterDivision(Division2_GT.Code);
                                end;
                            Dataitem_G::Hauptwarengruppe:
                                begin
                                    MainWaregroup2_GT.Next();
                                    SetFilterMainWaregroup(MainWaregroup2_GT.Code);
                                end;
                            Dataitem_G::Warengruppe:
                                begin
                                    ItemCategory2_GT.Next();
                                    SetFilterItemCat(ItemCategory2_GT.Code);
                                end;
                        end
                    else
                        FirstRecord2_G := false;
                    FillArray();
                end;

                trigger OnPostDataItem()
                begin
                    case Dataitem_G of
                        Dataitem_G::Lagerort:
                            FashStat_GT.SetRange(LocFT);
                        Dataitem_G::Kreditor:
                            FashStat_GT.SetRange(VendorFT);
                        Dataitem_G::Bereich:
                            FashStat_GT.SetRange(InvPostGrFT);
                        Dataitem_G::Abteilung:
                            FashStat_GT.SetRange(DivisFT);
                        Dataitem_G::Hauptwarengruppe:
                            FashStat_GT.SetRange(MainWGFT);
                        Dataitem_G::Warengruppe:
                            FashStat_GT.SetRange(ItemCatFT);
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    case Dataitem_G of
                        Dataitem_G::Lagerort:
                            with Location2_GT do begin
                                Reset();
                                SetRange(Location2_GT."Use As In-Transit", false);
                                if Filtertext_G <> '' then
                                    SetFilter(Code, Filtertext_G);
                                if Find('-') then
                                    Ganzzahl2.SetRange(Number, 1, Count())
                                else
                                    CurrReport.Break();
                                SetFilterLocation(Code);
                            end;
                        Dataitem_G::Kreditor:
                            with Vendor2_GT do begin
                                Reset();
                                if Filtertext_G <> '' then
                                    SetFilter("No.", Filtertext_G);
                                if Find('-') then
                                    Ganzzahl2.SetRange(Number, 1, Count())
                                else
                                    CurrReport.Break();
                                SetFilterVendor("No.");
                            end;
                        Dataitem_G::Bereich:
                            with InventoryPostingGroup2_GT do begin
                                Reset();
                                if Filtertext_G <> '' then
                                    SetFilter(Code, Filtertext_G);
                                if Find('-') then
                                    Ganzzahl2.SetRange(Number, 1, Count())
                                else
                                    CurrReport.Break();
                                SetFilterInvPostGroup(Code);
                            end;
                        Dataitem_G::Abteilung:
                            with Division2_GT do begin
                                Reset();
                                if Filtertext_G <> '' then
                                    SetFilter(Code, Filtertext_G);
                                if Find('-') then
                                    Ganzzahl2.SetRange(Number, 1, Count())
                                else
                                    CurrReport.Break();
                                SetFilterDivision(Code);
                            end;
                        Dataitem_G::Hauptwarengruppe:
                            with MainWaregroup2_GT do begin
                                Reset();
                                if Filtertext_G <> '' then
                                    SetFilter(Code, Filtertext_G);
                                if Find('-') then
                                    Ganzzahl2.SetRange(Number, 1, Count())
                                else
                                    CurrReport.Break();
                                SetFilterMainWaregroup(Code);
                            end;
                        Dataitem_G::Warengruppe:
                            with ItemCategory2_GT do begin
                                Reset();
                                if Filtertext_G <> '' then
                                    SetFilter(Code, Filtertext_G);
                                if Find('-') then
                                    Ganzzahl2.SetRange(Number, 1, Count())
                                else
                                    CurrReport.Break();
                                SetFilterItemCat(Code);
                            end;
                        Dataitem_G::" ":
                            CurrReport.Break();
                    end;
                    // -----------------------------------------------------
                    Ges2_G := GetRangeMax(Number);
                    FirstRecord2_G := true;

                    for j_G := 1 to 10 do
                        ;// CurrReport.CreateTotals(ValueArray_G[j_G]); use rdlc instead
                end;
            }

            trigger OnAfterGetRecord()
            begin
                Window_G.Update(1, Round(Number / Ges_G * 10000, 1));
                if not FirstRecord_G then
                    case PrintBy_G of
                        PrintBy_G::Lagerort:
                            begin
                                Location_GT.Next();
                                SetFilterLocation(Location_GT.Code);
                            end;
                        PrintBy_G::Kreditor:
                            begin
                                Vendor_GT.Next();
                                SetFilterVendor(Vendor_GT."No.");
                            end;
                        PrintBy_G::Bereich:
                            begin
                                Division_GT.Next();
                                SetFilterInvPostGroup(InventoryPostingGroup_GT.Code);
                            end;
                        PrintBy_G::Abteilung:
                            begin
                                Division_GT.Next();
                                SetFilterDivision(Division_GT.Code);
                            end;
                        PrintBy_G::Hauptwarengruppe:
                            begin
                                MainWaregroup_GT.Next();
                                SetFilterMainWaregroup(MainWaregroup_GT.Code);
                            end;
                        PrintBy_G::Warengruppe:
                            begin
                                ItemCategory_GT.Next();
                                SetFilterItemCat(ItemCategory_GT.Code);
                            end;
                    end
                else
                    FirstRecord_G := false;
                FillArray();
                for i_G := 1 to 10 do
                    ValueArraySum_G[i_G] := ValueArray_G[i_G]
            end;

            trigger OnPostDataItem()
            begin
                Window_G.Close();
            end;

            trigger OnPreDataItem()
            var
                SelectStartDateErr: Label 'Please select Start Date.';
                GroupLevelLbl: Label 'Group Level #3########\';
                ReportingLevelLbl: Label 'Reporting Level  #4#######\';
            begin
                CompanyInfo_GT.Get();
                CompName_G := CompanyInfo_GT.Name;
                Prec0_G := '<precision,0:0><sign><integer><decimals>';
                Prec1_G := '<precision,1:1><sign><integer><decimals>';
                Prec2_G := '<precision,2:2><sign><integer><decimals>';
                Clear(TextArray_G);
                Clear(ValueArray_G);
                Clear(ValueArraySum_G);
                if StartDate_G = 0D then
                    Error(SelectStartDateErr)
                else
                    CalculatePeriods();
                if not FashionReportingSetup_GT.Get(UserId()) then begin
                    FashionReportingSetup_GT.Init();
                    FashionReportingSetup_GT."User ID" := UserId();
                    FashionReportingSetup_GT.Insert();
                end;
                // -----------------------------------------------------
                FashionReportingSetup_GT."Filter Text (Order Stat.)" := Filtertext_G;
                FashionReportingSetup_GT."Filter Text2 (Order Stat.)" := Filtertext2_G;
                FashionReportingSetup_GT."Filter Location (Order Stat.)" := FilterLocation_G;
                FashionReportingSetup_GT."Filter Vendor (Order Stat.)" := FilterVendor_G;
                FashionReportingSetup_GT."Filter Inv.-Post.-Group (OS)" := FilterInventoryPostingGroup_G;
                FashionReportingSetup_GT."Filter Division (OS)" := FilterDivision_G;
                FashionReportingSetup_GT."Filter Main Waregroup (OS)" := FilterMainWaregroup_G;
                FashionReportingSetup_GT."Filter Waregroup (OS)" := FilterItemCat_G;
                FashionReportingSetup_GT."Filter Item (Order Stat.)" := FilterItem_G;
                FashionReportingSetup_GT."Filter Colour (Order Stat.)" := FilterColour_G;
                FashionReportingSetup_GT."Filter Size Run (Order Stat.)" := FilterSizeRun_G;
                FashionReportingSetup_GT."Filter Size (Order Stat.)" := FilterSize_G;
                FashionReportingSetup_GT."Filter Season (Order Stat.)" := FilterSeason_G;
                FashionReportingSetup_GT."Filter Price (Order Stat.)" := FilterPrice_G;
                FashionReportingSetup_GT."Filter Purchaser (Order Stat.)" := FilterPurchaser_G;
                FashionReportingSetup_GT."Start Date (Order Stat.)" := StartDate_G;
                FashionReportingSetup_GT."Print By (Order Stat.)" := PrintBy_G;
                FashionReportingSetup_GT."Dataitem  (Order Stat.)" := Dataitem_G;
                FashionReportingSetup_GT."Periods (Order Stat.)" := Periods_G;
                FashionReportingSetup_GT.Modify();
                Commit();
                // -----------------------------------------------------
                Window_G.Open(GroupLevelLbl +
                             '@1@@@@@@@@@@@@@@@@@@@@@@@@@@\' +
                             ReportingLevelLbl +
                             '@2@@@@@@@@@@@@@@@@@@@@@@@@@@');
                Window_G.Update(3, Format(PrintBy_G));
                Window_G.Update(4, Format(Dataitem_G));
                // -----------------------------------------------------
                FashStat_GT.Reset();
                FashStat_GT.SetFilter(ItemFT, FilterItem_G);
                FashStat_GT.SetFilter(ColourFT, FilterColour_G);
                FashStat_GT.SetFilter(SizeRunFT, FilterSizeRun_G);
                FashStat_GT.SetFilter(SizeFT, FilterSize_G);
                FashStat_GT.SetFilter(SeasonFT, FilterSeason_G);
                FashStat_GT.SetFilter(PriceFT, FilterPrice_G);
                FashStat_GT.SetFilter(PurchFT, FilterPurchaser_G);
                // -----------------------------------------------------
                case PrintBy_G of
                    PrintBy_G::Lagerort:
                        with Location_GT do begin
                            Reset();
                            if Filtertext2_G <> '' then
                                SetFilter(Code, Filtertext2_G);
                            if Find('-') then
                                Integer.SetRange(Number, 1, Count())
                            else
                                CurrReport.Break();
                            SetFilterLocation(Code);
                        end;
                    PrintBy_G::Kreditor:
                        with Vendor_GT do begin
                            Reset();
                            if Filtertext2_G <> '' then
                                SetFilter("No.", Filtertext2_G);
                            if Find('-') then
                                Integer.SetRange(Number, 1, Count())
                            else
                                CurrReport.Break();
                            SetFilterVendor("No.");
                        end;
                    PrintBy_G::Bereich:
                        with InventoryPostingGroup_GT do begin
                            Reset();
                            if Filtertext2_G <> '' then
                                SetFilter(Code, Filtertext2_G);
                            if Find('-') then
                                Integer.SetRange(Number, 1, Count())
                            else
                                CurrReport.Break();
                            SetFilterInvPostGroup(Code);
                        end;
                    PrintBy_G::Abteilung:
                        with Division_GT do begin
                            Reset();
                            if Filtertext2_G <> '' then
                                SetFilter(Code, Filtertext2_G);
                            if Find('-') then
                                Integer.SetRange(Number, 1, Count())
                            else
                                CurrReport.Break();
                            SetFilterDivision(Code);
                        end;
                    PrintBy_G::Hauptwarengruppe:
                        with MainWaregroup_GT do begin
                            Reset();
                            if Filtertext2_G <> '' then
                                SetFilter(Code, Filtertext2_G);
                            if Find('-') then
                                Integer.SetRange(Number, 1, Count())
                            else
                                CurrReport.Break();
                            SetFilterMainWaregroup(Code);
                        end;
                    PrintBy_G::Warengruppe:
                        with ItemCategory_GT do begin
                            Reset();
                            if Filtertext2_G <> '' then
                                SetFilter(Code, Filtertext2_G);
                            if Find('-') then
                                Integer.SetRange(Number, 1, Count())
                            else
                                CurrReport.Break();
                            SetFilterItemCat(Code);
                        end;
                    PrintBy_G::" ":
                        begin
                            Integer.SetRange(Number, 1, 1);
                            LevelText_G := 'Gesamt';
                        end;
                end;
                // -----------------------------------------------------
                Ges_G := GetRangeMax(Number);
                FirstRecord_G := true;

                if Filtertext_G <> '' then
                    GesamtFiltertext_G := Format(Dataitem_G) + ': ' + Filtertext_G;
                if Filtertext2_G <> '' then
                    GesamtFiltertext_G := GesamtFiltertext_G + '; ' + Format(PrintBy_G) + ': ' + Filtertext2_G;
                if FilterItem_G <> '' then
                    GesamtFiltertext_G := GesamtFiltertext_G + '; ' + 'Artikel: ' + FilterItem_G;
                if FilterColour_G <> '' then
                    GesamtFiltertext_G := GesamtFiltertext_G + '; ' + 'Farbe: ' + FilterColour_G;
                if FilterSizeRun_G <> '' then
                    GesamtFiltertext_G := GesamtFiltertext_G + '; ' + 'Größengang: ' + FilterSizeRun_G;
                if FilterSize_G <> '' then
                    GesamtFiltertext_G := GesamtFiltertext_G + '; ' + 'Größe: ' + FilterSize_G;
                if FilterSeason_G <> '' then
                    GesamtFiltertext_G := GesamtFiltertext_G + '; ' + 'Season: ' + FilterSeason_G;
                if FilterPrice_G <> '' then
                    GesamtFiltertext_G := GesamtFiltertext_G + '; ' + 'Preis: ' + FilterPrice_G;
                if FilterPurchaser_G <> '' then
                    GesamtFiltertext_G := GesamtFiltertext_G + '; ' + 'Einkäufer: ' + FilterPurchaser_G;
                GesamtFiltertext_G := DelChr(GesamtFiltertext_G, '<', '; ');
                for j_G := 1 to 10 do
                    // CurrReport.CreateTotals(ValueArraySum_G[j_G]);  use rdlc instead

                    Clear(PageVar1_G);
                Clear(PageVar2_G);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field("Print By"; PrintBy_G)
                    {
                        Caption = 'Group by';
                        OptionCaption = ' ,Location,Vendor,Inventory Posting Group,Division,Main Waregroup,Waregroup,Season,Month';

                        trigger OnValidate()
                        begin
                            if (Dataitem_G in [Dataitem_G::Bereich,
                                             Dataitem_G::Abteilung,
                                             Dataitem_G::Hauptwarengruppe,
                                             Dataitem_G::Warengruppe]) and
                               (PrintBy_G in [PrintBy_G::Bereich,
                                            PrintBy_G::Abteilung,
                                            PrintBy_G::Hauptwarengruppe,
                                            PrintBy_G::Warengruppe])
                            then
                                Error(CombinationNotAllowedErr);
                            if (Format(PrintBy_G) = Format(Dataitem_G)) and
                               (Format(Dataitem_G) <> ' ')
                            then
                                Error(CombinationNotAllowedErr);
                            Filtertext2_G := '';
                        end;
                    }
                    field("Data Item"; Dataitem_G)
                    {
                        Caption = 'Reporting Level';
                        OptionCaption = ' ,Location,Vendor,Inventory Posting Group,Division,Main Waregroup,Waregroup,Season,Month';

                        trigger OnValidate()
                        begin
                            if (Dataitem_G in [Dataitem_G::Bereich,
                                             Dataitem_G::Abteilung,
                                             Dataitem_G::Hauptwarengruppe,
                                             Dataitem_G::Warengruppe]) and
                               (PrintBy_G in [PrintBy_G::Bereich,
                                            PrintBy_G::Abteilung,
                                            PrintBy_G::Hauptwarengruppe,
                                            PrintBy_G::Warengruppe])
                              then
                                Error(CombinationNotAllowedErr);
                            if (Format(PrintBy_G) = Format(Dataitem_G)) and
                               (Format(Dataitem_G) <> ' ')
                            then
                                Error(CombinationNotAllowedErr);
                            if PrintBy_G = PrintBy_G::" " then
                                Dataitem_G := Dataitem_G::" ";

                            Filtertext_G := '';
                            DataitemGOnAfterValidate();
                        end;
                    }
                    field(Periods; Periods_G)
                    {
                        Caption = 'Period Type';

                        trigger OnValidate()
                        begin
                            PeriodsGOnAfterValidate();
                        end;
                    }
                    field("Start Date"; StartDate_G)
                    {
                        Caption = 'Starting Date';

                        trigger OnValidate()
                        begin
                            StartDateGOnAfterValidate();
                        end;
                    }
                    field("TextArray_G[1,1]"; TextArray_G[1, 1])
                    {
                        Editable = false;
                        ShowCaption = false;
                    }
                    field("TextArray_G[1,2]"; TextArray_G[1, 2])
                    {
                        Editable = false;
                        ShowCaption = false;
                    }
                    field("TextArray_G[1,3]"; TextArray_G[1, 3])
                    {
                        Editable = false;
                        ShowCaption = false;
                    }
                    field("Filter Season"; FilterSeason_G)
                    {
                        Caption = 'Filter Season';
                        TableRelation = Season;
                    }
                    field("PArt"; FilterItem_G)
                    {
                        Caption = 'Item Filter';
                        TableRelation = Item;
                    }
                    field(PCol; FilterColour_G)
                    {
                        Caption = 'Filter Colour';
                        TableRelation = Colour;
                    }
                    field("TextArray_G[1,4]"; TextArray_G[1, 4])
                    {
                        Editable = false;
                        ShowCaption = false;
                    }
                    field("TextArray_G[1,5]"; TextArray_G[1, 5])
                    {
                        Editable = false;
                        ShowCaption = false;
                    }
                    field(Filtertext2; Filtertext2_G)
                    {
                        Caption = 'Filter Groups by';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            case PrintBy_G of
                                PrintBy_G::Lagerort:
                                    begin
                                        Location_GT.Reset();
                                        if Page.RunModal(Page::"Location List", Location_GT) = Action::LookupOK then
                                            Filtertext2_G := Location_GT.Code;
                                    end;
                                PrintBy_G::Kreditor:
                                    begin
                                        Vendor_GT.Reset();
                                        if Page.RunModal(Page::"Vendor List", Vendor_GT) = Action::LookupOK then
                                            Filtertext2_G := Vendor_GT."No.";
                                    end;
                                PrintBy_G::Abteilung:
                                    begin
                                        Division_GT.Reset();
                                        if Page.RunModal(0, Division_GT) = Action::LookupOK then
                                            Filtertext2_G := Division_GT.Code;
                                    end;
                                PrintBy_G::Hauptwarengruppe:
                                    begin
                                        MainWaregroup_GT.Reset();
                                        if Page.RunModal(0, MainWaregroup_GT) = Action::LookupOK then
                                            Filtertext2_G := MainWaregroup_GT.Code;
                                    end;
                                PrintBy_G::Warengruppe:
                                    begin
                                        ItemCategory_GT.Reset();
                                        if Page.RunModal(Page::"Item Categories", ItemCategory_GT) = Action::LookupOK then
                                            Filtertext2_G := ItemCategory_GT.Code;
                                    end;
                            end;
                        end;
                    }
                    field(Filtertext; Filtertext_G)
                    {
                        Caption = 'Filter Analysis level';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            case Dataitem_G of
                                Dataitem_G::Lagerort:
                                    begin
                                        Location_GT.Reset();
                                        if Page.RunModal(Page::"Location List", Location_GT) = Action::LookupOK then
                                            Filtertext_G := Location_GT.Code;
                                    end;
                                Dataitem_G::Kreditor:
                                    begin
                                        Vendor_GT.Reset();
                                        if Page.RunModal(Page::"Vendor List", Vendor_GT) = Action::LookupOK then
                                            Filtertext_G := Vendor_GT."No.";
                                    end;
                                Dataitem_G::Abteilung:
                                    begin
                                        Division_GT.Reset();
                                        if Page.RunModal(0, Division_GT) = Action::LookupOK then
                                            Filtertext_G := Division_GT.Code;
                                    end;
                                Dataitem_G::Hauptwarengruppe:
                                    begin
                                        MainWaregroup_GT.Reset();
                                        if Page.RunModal(0, MainWaregroup_GT) = Action::LookupOK then
                                            Filtertext_G := MainWaregroup_GT.Code;
                                    end;
                                Dataitem_G::Warengruppe:
                                    begin
                                        ItemCategory_GT.Reset();
                                        if Page.RunModal(Page::"Item Categories", ItemCategory_GT) = Action::LookupOK then
                                            Filtertext_G := ItemCategory_GT.Code;
                                    end;
                            end;
                        end;
                    }
                    field("To Calculate"; ToCalculate_G)
                    {
                        Caption = 'Amounts / Quantities';
                        OptionCaption = 'Quantities,Amounts,Unit Price';
                    }
                    field("TextArray_G[1,6]"; TextArray_G[1, 6])
                    {
                        Editable = false;
                        ShowCaption = false;
                    }
                    field("TextArray_G[1,7]"; TextArray_G[1, 7])
                    {
                        Editable = false;
                        ShowCaption = false;
                    }
                    field("TextArray_G[1,8]"; TextArray_G[1, 8])
                    {
                        Editable = false;
                        ShowCaption = false;
                    }
                    field(PGG; FilterSizeRun_G)
                    {
                        Caption = 'Filter SizeRun';
                        TableRelation = "Size Runs Total";
                    }
                    field(PGr; FilterSize_G)
                    {
                        Caption = 'Filter Size';
                        TableRelation = "Sizes Total";
                    }
                    field(PEK; FilterPurchaser_G)
                    {
                        Caption = 'Filter Purchaser';
                        Enabled = false;
                        TableRelation = "Salesperson/Purchaser";
                        Visible = false;
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            if FashionReportingSetup_GT.Get(UserId()) then begin
                Filtertext_G := FashionReportingSetup_GT."Filter Text (Order Stat.)";
                Filtertext2_G := FashionReportingSetup_GT."Filter Text2 (Order Stat.)";
                FilterLocation_G := FashionReportingSetup_GT."Filter Location (Order Stat.)";
                FilterVendor_G := FashionReportingSetup_GT."Filter Vendor (Order Stat.)";
                FilterInventoryPostingGroup_G := FashionReportingSetup_GT."Filter Inv.-Post.-Group (OS)";
                FilterDivision_G := FashionReportingSetup_GT."Filter Division (OS)";
                FilterMainWaregroup_G := FashionReportingSetup_GT."Filter Main Waregroup (OS)";
                FilterItemCat_G := FashionReportingSetup_GT."Filter Waregroup (OS)";
                FilterItem_G := FashionReportingSetup_GT."Filter Item (Order Stat.)";
                FilterColour_G := FashionReportingSetup_GT."Filter Colour (Order Stat.)";
                FilterSizeRun_G := FashionReportingSetup_GT."Filter Size Run (Order Stat.)";
                FilterSize_G := FashionReportingSetup_GT."Filter Size (Order Stat.)";
                FilterSeason_G := FashionReportingSetup_GT."Filter Season (Order Stat.)";
                FilterPrice_G := FashionReportingSetup_GT."Filter Price (Order Stat.)";
                FilterPurchaser_G := FashionReportingSetup_GT."Filter Purchaser (Order Stat.)";
                StartDate_G := FashionReportingSetup_GT."Start Date (Order Stat.)";
                PrintBy_G := FashionReportingSetup_GT."Print By (Order Stat.)";
                Dataitem_G := FashionReportingSetup_GT."Dataitem  (Order Stat.)";
                Periods_G := FashionReportingSetup_GT."Periods (Order Stat.)";
            end;

            if StartDate_G <> 0D then begin
                CalculatePeriods();
                OnActivateForm();
            end;
        end;
    }

    labels
    {
    }

    var
        CompanyInfo_GT: Record "Company Information";
        Location_GT: Record Location;
        Vendor_GT: Record Vendor;
        InventoryPostingGroup_GT: Record "Inventory Posting Group";
        Division_GT: Record Division;
        MainWaregroup_GT: Record "Main Waregroup";
        ItemCategory_GT: Record "Item Category";
        Location2_GT: Record Location;
        Vendor2_GT: Record Vendor;
        InventoryPostingGroup2_GT: Record "Inventory Posting Group";
        Division2_GT: Record Division;
        MainWaregroup2_GT: Record "Main Waregroup";
        ItemCategory2_GT: Record "Item Category";
        FashStat_GT: Record "Fashion Statistic";
        FashionReportingSetup_GT: Record "Fashion Reporting Setup";
        Date_GT: Record Date;
        Filtertext_G: Text[30];
        Filtertext2_G: Text[30];
        FilterLocation_G: Text[30];
        FilterVendor_G: Text[30];
        FilterInventoryPostingGroup_G: Text[30];
        FilterDivision_G: Text[30];
        FilterMainWaregroup_G: Text[30];
        FilterItemCat_G: Text[30];
        FilterItem_G: Text[30];
        FilterColour_G: Text[35];
        FilterSizeRun_G: Text[30];
        FilterSize_G: Text[30];
        FilterSeason_G: Text[30];
        FilterPrice_G: Text[30];
        FilterPurchaser_G: Text[30];
        TextArray_G: array[3, 10] of Text[30];
        ValueArray_G: array[10] of Decimal;
        ValueArraySum_G: array[10] of Decimal;
        LevelText_G: Text[50];
        Prec0_G: Text[50];
        Prec1_G: Text[50];
        Prec2_G: Text[50];
        GesamtFiltertext_G: Text[250];
        StartDate_G: Date;
        Window_G: Dialog;
        Ges_G: Integer;
        Ges2_G: Integer;
        i_G: Integer;
        j_G: Integer;
        PrintBy_G: Option " ",Lagerort,Kreditor,Bereich,Abteilung,Hauptwarengruppe,Warengruppe;
        Dataitem_G: Option " ",Lagerort,Kreditor,Bereich,Abteilung,Hauptwarengruppe,Warengruppe;
        Periods_G: Option Tag,Woche,Monat,Quartal,Jahr;
        ToCalculate_G: Option Mengen,Werte,EKP;
        FirstRecord_G: Boolean;
        FirstRecord2_G: Boolean;
        CombinationNotAllowedErr: Label 'Combination not allowed.';
        CompName_G: Text[30];
        PageVar1_G: Integer;
        PageVar2_G: Integer;
        Dynamic_List_Outstanding_OrdersCaptionLbl: Label 'Dynamic List Outstanding Orders';
        Example_EvaluationCaptionLbl: Label 'Example Evaluation';
        BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl: Label 'BEDAV Microsoft Dynamics NAV Fashion';
        Outstanding_Orders_sorted_by_shipping_periodCaptionLbl: Label 'Outstanding Orders sorted by shipping-period';
        Location_Vendor_Inv__Posting_Group__Division__Main_Waregroup__Item_CategoryCaptionLbl: Label 'Location,Vendor,Inv. Posting Group, Division, Main Waregroup, Item Category';
        On_two_levels_values_can_be_listed_by_following_criteria_CaptionLbl: Label 'On two levels values can be listed by following criteria:';
        V6_periods__day__week__month__quarter__year__and_before_and_after_are_shownCaptionLbl: Label '6 periods (day, week, month, quarter, year) and before and after are shown';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Dynamic_List_Outstanding_OrdersCaption_Control1117300156Lbl: Label 'Dynamic List Outstanding Orders';
        Starting_Date_CaptionLbl: Label 'Starting Date:';
        Period_TypeCaptionLbl: Label 'Period Type';
        Shown_CaptionLbl: Label 'Shown:';
        V99_999_999CaptionLbl: Label '99.999.999';
        V99_99CaptionLbl: Label '99,99';
        V999_999CaptionLbl: Label '999.999';
        V99_999_999Caption_Control1117300135Lbl: Label '99.999.999';
        V99_999_999Caption_Control1117300136Lbl: Label '99.999.999';
        V99_99Caption_Control1117300137Lbl: Label '99,99';
        V999_999Caption_Control1117300138Lbl: Label '999.999';
        V99_999_999Caption_Control1117300139Lbl: Label '99.999.999';
        V99_999_999Caption_Control1117300140Lbl: Label '99.999.999';
        V99_99Caption_Control1117300141Lbl: Label '99,99';
        V999_9CaptionLbl: Label '999,9';
        V99_999_999Caption_Control1117300143Lbl: Label '99.999.999';
        V999_999Caption_Control1117300144Lbl: Label '999.999';
        abcdefghijklmnopqrstuvwxyzCaptionLbl: Label 'abcdefghijklmnopqrstuvwxyz';
        PeriodsCaptionLbl: Label 'Periods';
        Grouping_LevelCaptionLbl: Label 'Grouping Level';
        Reporting_LevelCaptionLbl: Label 'Reporting Level';

    [Scope('OnPrem')]
    procedure CalculatePeriods()
    var
        EarlierTxt: Label 'Earlier';
        LaterTxt: Label 'Later';
        TotalTxt: Label 'Total';
    begin
        if StartDate_G = 0D then
            exit;

        Date_GT.Reset();
        Date_GT.SetRange("Period Type", Periods_G);
        Date_GT.SetFilter("Period Start", '%1..', StartDate_G);
        TextArray_G[1, 1] := EarlierTxt;
        TextArray_G[2, 1] := '<' + Format(StartDate_G);
        TextArray_G[1, 8] := LaterTxt;
        TextArray_G[1, 9] := TotalTxt;
        TextArray_G[2, 9] := '';
        Date_GT.Find('-');
        for j_G := 1 to 6 do begin
            case Periods_G of
                Periods_G::Tag:
                    TextArray_G[1, j_G + 1] := CopyStr(Format(Date_GT."Period Start"), 1, 6);
                Periods_G::Woche:
                    TextArray_G[1, j_G + 1] := 'KW' + Date_GT."Period Name";
                Periods_G::Monat:
                    TextArray_G[1, j_G + 1] := Date_GT."Period Name";
                Periods_G::Quartal:
                    TextArray_G[1, j_G + 1] := Date_GT."Period Name" + '. Quartal';
                Periods_G::Jahr:
                    TextArray_G[1, j_G + 1] := Date_GT."Period Name";
            end;
            TextArray_G[2, j_G + 1] := Format(Date_GT."Period Start") + '..' + Format(Date_GT."Period End");
            Date_GT.Next();
        end;
        TextArray_G[2, 8] := '>' + Format(Date_GT."Period End");
    end;

    [Scope('OnPrem')]
    procedure FillArray()
    begin
        for i_G := 1 to 9 do begin
            FashStat_GT.SetFilter(DateFT, TextArray_G[2, i_G]);
            case ToCalculate_G of
                ToCalculate_G::Mengen:
                    begin
                        FashStat_GT.CalcFields("Outst. Qty. in Purch. Order");
                        ValueArray_G[i_G] := FashStat_GT."Outst. Qty. in Purch. Order";
                        TextArray_G[3, i_G] := Format(ValueArray_G[i_G], 0, Prec0_G);
                    end;
                ToCalculate_G::Werte:
                    begin
                        FashStat_GT.CalcFields("Outst. Amount Net Purch. Order");
                        ValueArray_G[i_G] := FashStat_GT."Outst. Amount Net Purch. Order";
                        TextArray_G[3, i_G] := Format(ValueArray_G[i_G], 0, Prec2_G);
                    end;
                ToCalculate_G::EKP:
                    begin
                        FashStat_GT.CalcFields("Outst. Qty. in Purch. Order", "Outst. Amount Net Purch. Order");
                        if FashStat_GT."Outst. Qty. in Purch. Order" <> 0 then
                            ValueArray_G[i_G] := FashStat_GT."Outst. Amount Net Purch. Order" / FashStat_GT."Outst. Qty. in Purch. Order"
                        else
                            ValueArray_G[i_G] := 0;
                        TextArray_G[3, i_G] := Format(ValueArray_G[i_G], 0, Prec0_G);
                    end;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure SetFilterLocation(Code_P: Code[10])
    var
        Location_LT: Record Location;
    begin
        FashStat_GT.SetRange(LocFT, Code_P);
        LevelText_G := 'Lagerort ' + Code_P;

        if Location_LT.Get(Code_P) then
            LevelText_G := Code_P + ' ' + CopyStr(Location_LT.Name, 1, 25);
    end;

    [Scope('OnPrem')]
    procedure SetFilterVendor(Code_P: Code[10])
    var
        Vendor_LT: Record Vendor;
    begin
        FashStat_GT.SetRange(VendorFT, Code_P);
        LevelText_G := 'Kreditor ' + Code_P;

        if Vendor_LT.Get(Code_P) then
            LevelText_G := Code_P + ' ' + Vendor_LT.Name;
    end;

    [Scope('OnPrem')]
    procedure SetFilterInvPostGroup(Code_P: Code[10])
    var
        InvPostGr_LT: Record "Inventory Posting Group";
    begin
        FashStat_GT.SetRange(FashStat_GT.InvPostGrFT, Code_P);
        LevelText_G := 'Bereich ' + Code_P;

        if InvPostGr_LT.Get(Code_P) then
            LevelText_G := Code_P + ' ' + InvPostGr_LT.Description;
    end;

    [Scope('OnPrem')]
    procedure SetFilterDivision(Code_P: Code[10])
    var
        Division_LT: Record Division;
    begin
        FashStat_GT.SetRange(DivisFT, Code_P);
        LevelText_G := 'Abteilung ' + Code_P;

        if Division_LT.Get(Code_P) then
            LevelText_G := 'Abt. ' + Code_P + ' ' + Division_LT.Description;
    end;

    [Scope('OnPrem')]
    procedure SetFilterMainWaregroup(Code_P: Code[10])
    var
        Mainwaregroup_LT: Record "Main Waregroup";
    begin
        FashStat_GT.SetRange(MainWGFT, Code_P);
        LevelText_G := 'HWG ' + Code_P;

        if Mainwaregroup_LT.Get(Code_P) then
            LevelText_G := 'H ' + Code_P + ' ' + Mainwaregroup_LT.Description;
    end;

    [Scope('OnPrem')]
    procedure SetFilterItemCat(Code_P: Code[10])
    var
        ItemCategory_LT: Record "Item Category";
    begin
        FashStat_GT.SetRange(ItemCatFT, Code_P);
        LevelText_G := 'WG ' + Code_P;

        if ItemCategory_LT.Get(Code_P) then
            LevelText_G := 'WG ' + Code_P + ' ' + ItemCategory_LT.Description;
    end;

    local procedure DataitemGOnAfterValidate()
    begin
        if Dataitem_G = Dataitem_G::" " then begin
            PrintBy_G := PrintBy_G::" ";
            Filtertext2_G := '';
        end;
    end;

    local procedure PeriodsGOnAfterValidate()
    begin
        if StartDate_G <> 0D then
            CalculatePeriods();
    end;

    local procedure StartDateGOnAfterValidate()
    begin
        if StartDate_G <> 0D then
            CalculatePeriods();
    end;

    local procedure OnActivateForm()
    begin
        if StartDate_G <> 0D then
            CalculatePeriods();
    end;
}

