report 5079381 "Sizes Statistic"
{
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/SizesStatistic.rdlc';
    Caption = 'Sizes Statistic';

    dataset
    {
        dataitem("Size Runs Total"; "Size Runs Total")
        {
            DataItemTableView = SORTING(Code) ORDER(Ascending);
            column(USERID; UserId())
            {
            }
            column("für______FilterDisplaytext_G"; 'für  ' + FilterDisplaytext_G)
            {
            }
            column(FORMAT_TODAY_0_4____________FORMAT_TIME_; Format(Today(), 0, 4) + ' / ' + Format(Time()))
            {
            }
            column(CompName_G; CompName_G)
            {
            }
            column(FORMAT_FromDate_G____________FORMAT_ToDate_G_; Format(FromDate_G) + ' - ' + Format(ToDate_G))
            {
            }
            column(FORMAT_Dataitem_G_; Format(Dataitem_G))
            {
            }
            column(FORMAT_LocationFilter_G_; Format(LocationFilter_G))
            {
            }
            column(FORMAT_SeasonFilter_G_; Format(SeasonFilter_G))
            {
            }
            column(Displaytext_G; Displaytext_G)
            {
            }
            column(Size_G_1_; Size_G[1])
            {
            }
            column(Size_G_2_; Size_G[2])
            {
            }
            column(Size_G_3_; Size_G[3])
            {
            }
            column(Size_G_4_; Size_G[4])
            {
            }
            column(Size_G_5_; Size_G[5])
            {
            }
            column(Size_G_6_; Size_G[6])
            {
            }
            column(Size_G_7_; Size_G[7])
            {
            }
            column(Size_G_8_; Size_G[8])
            {
            }
            column(Size_G_9_; Size_G[9])
            {
            }
            column(Size_G_10_; Size_G[10])
            {
            }
            column(Size_G_11_; Size_G[11])
            {
            }
            column(Size_G_12_; Size_G[12])
            {
            }
            column(Size_G_13_; Size_G[13])
            {
            }
            column(Size_G_14_; Size_G[14])
            {
            }
            column(Size_G_15_; Size_G[15])
            {
            }
            column(Size_G_16_; Size_G[16])
            {
            }
            column(Size_G_17_; Size_G[17])
            {
            }
            column(Size_G_18_; Size_G[18])
            {
            }
            column(Size_G_19_; Size_G[19])
            {
            }
            column(Size_G_20_; Size_G[20])
            {
            }
            column(SizeSale_G_1_; SizeSale_G[1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeSale_G_2_; SizeSale_G[2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeSale_G_3_; SizeSale_G[3])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeSale_G_4_; SizeSale_G[4])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeSale_G_5_; SizeSale_G[5])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeSale_G_6_; SizeSale_G[6])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeSale_G_7_; SizeSale_G[7])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeSale_G_8_; SizeSale_G[8])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeSale_G_9_; SizeSale_G[9])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeSale_G_10_; SizeSale_G[10])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeSale_G_11_; SizeSale_G[11])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeSale_G_12_; SizeSale_G[12])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeSale_G_13_; SizeSale_G[13])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeSale_G_14_; SizeSale_G[14])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeSale_G_15_; SizeSale_G[15])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeSale_G_16_; SizeSale_G[16])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeSale_G_17_; SizeSale_G[17])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeSale_G_18_; SizeSale_G[18])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeSale_G_19_; SizeSale_G[19])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeSale_G_20_; SizeSale_G[20])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SRSale_G; SRSale_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeSalePercent_G_1_; SizeSalePercent_G[1])
            {
            }
            column(SizeSalePercent_G_2_; SizeSalePercent_G[2])
            {
            }
            column(SizeSalePercent_G_3_; SizeSalePercent_G[3])
            {
            }
            column(SizeSalePercent_G_4_; SizeSalePercent_G[4])
            {
            }
            column(SizeSalePercent_G_5_; SizeSalePercent_G[5])
            {
            }
            column(SizeSalePercent_G_6_; SizeSalePercent_G[6])
            {
            }
            column(SizeSalePercent_G_7_; SizeSalePercent_G[7])
            {
            }
            column(SizeSalePercent_G_8_; SizeSalePercent_G[8])
            {
            }
            column(SizeSalePercent_G_9_; SizeSalePercent_G[9])
            {
            }
            column(SizeSalePercent_G_10_; SizeSalePercent_G[10])
            {
            }
            column(SizeSalePercent_G_11_; SizeSalePercent_G[11])
            {
            }
            column(SizeSalePercent_G_12_; SizeSalePercent_G[12])
            {
            }
            column(SizeSalePercent_G_13_; SizeSalePercent_G[13])
            {
            }
            column(SizeSalePercent_G_14_; SizeSalePercent_G[14])
            {
            }
            column(SizeSalePercent_G_15_; SizeSalePercent_G[15])
            {
            }
            column(SizeSalePercent_G_16_; SizeSalePercent_G[16])
            {
            }
            column(SizeSalePercent_G_17_; SizeSalePercent_G[17])
            {
            }
            column(SizeSalePercent_G_18_; SizeSalePercent_G[18])
            {
            }
            column(SizeSalePercent_G_19_; SizeSalePercent_G[19])
            {
            }
            column(SizeSalePercent_G_20_; SizeSalePercent_G[20])
            {
            }
            column(SizeInventory_G_1_; SizeInventory_G[1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeInventory_G_2_; SizeInventory_G[2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeInventory_G_3_; SizeInventory_G[3])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeInventory_G_4_; SizeInventory_G[4])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeInventory_G_5_; SizeInventory_G[5])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeInventory_G_6_; SizeInventory_G[6])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeInventory_G_7_; SizeInventory_G[7])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeInventory_G_8_; SizeInventory_G[8])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeInventory_G_9_; SizeInventory_G[9])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeInventory_G_10_; SizeInventory_G[10])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeInventory_G_11_; SizeInventory_G[11])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeInventory_G_12_; SizeInventory_G[12])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeInventory_G_13_; SizeInventory_G[13])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeInventory_G_14_; SizeInventory_G[14])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeInventory_G_15_; SizeInventory_G[15])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeInventory_G_16_; SizeInventory_G[16])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeInventory_G_17_; SizeInventory_G[17])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeInventory_G_18_; SizeInventory_G[18])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeInventory_G_19_; SizeInventory_G[19])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeInventory_G_20_; SizeInventory_G[20])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SRInventory_G; SRInventory_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeInvPercent_G_1_; SizeInvPercent_G[1])
            {
            }
            column(SizeInvPercent_G_2_; SizeInvPercent_G[2])
            {
            }
            column(SizeInvPercent_G_3_; SizeInvPercent_G[3])
            {
            }
            column(SizeInvPercent_G_4_; SizeInvPercent_G[4])
            {
            }
            column(SizeInvPercent_G_5_; SizeInvPercent_G[5])
            {
            }
            column(SizeInvPercent_G_6_; SizeInvPercent_G[6])
            {
            }
            column(SizeInvPercent_G_7_; SizeInvPercent_G[7])
            {
            }
            column(SizeInvPercent_G_8_; SizeInvPercent_G[8])
            {
            }
            column(SizeInvPercent_G_9_; SizeInvPercent_G[9])
            {
            }
            column(SizeInvPercent_G_10_; SizeInvPercent_G[10])
            {
            }
            column(SizeInvPercent_G_11_; SizeInvPercent_G[11])
            {
            }
            column(SizeInvPercent_G_12_; SizeInvPercent_G[12])
            {
            }
            column(SizeInvPercent_G_13_; SizeInvPercent_G[13])
            {
            }
            column(SizeInvPercent_G_14_; SizeInvPercent_G[14])
            {
            }
            column(SizeInvPercent_G_15_; SizeInvPercent_G[15])
            {
            }
            column(SizeInvPercent_G_16_; SizeInvPercent_G[16])
            {
            }
            column(SizeInvPercent_G_17_; SizeInvPercent_G[17])
            {
            }
            column(SizeInvPercent_G_18_; SizeInvPercent_G[18])
            {
            }
            column(SizeInvPercent_G_19_; SizeInvPercent_G[19])
            {
            }
            column(SizeInvPercent_G_20_; SizeInvPercent_G[20])
            {
            }
            column(SizeOrder_G_1_; SizeOrder_G[1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeOrder_G_2_; SizeOrder_G[2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeOrder_G_3_; SizeOrder_G[3])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeOrder_G_4_; SizeOrder_G[4])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeOrder_G_5_; SizeOrder_G[5])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeOrder_G_6_; SizeOrder_G[6])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeOrder_G_7_; SizeOrder_G[7])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeOrder_G_8_; SizeOrder_G[8])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeOrder_G_9_; SizeOrder_G[9])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeOrder_G_10_; SizeOrder_G[10])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeOrder_G_11_; SizeOrder_G[11])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeOrder_G_12_; SizeOrder_G[12])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeOrder_G_13_; SizeOrder_G[13])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeOrder_G_14_; SizeOrder_G[14])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeOrder_G_15_; SizeOrder_G[15])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeOrder_G_16_; SizeOrder_G[16])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeOrder_G_17_; SizeOrder_G[17])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeOrder_G_18_; SizeOrder_G[18])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeOrder_G_19_; SizeOrder_G[19])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeOrder_G_20_; SizeOrder_G[20])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SROrder_G; SROrder_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(SizeOrderPercent_G_1_; SizeOrderPercent_G[1])
            {
            }
            column(SizeOrderPercent_G_2_; SizeOrderPercent_G[2])
            {
            }
            column(SizeOrderPercent_G_3_; SizeOrderPercent_G[3])
            {
            }
            column(SizeOrderPercent_G_4_; SizeOrderPercent_G[4])
            {
            }
            column(SizeOrderPercent_G_5_; SizeOrderPercent_G[5])
            {
            }
            column(SizeOrderPercent_G_6_; SizeOrderPercent_G[6])
            {
            }
            column(SizeOrderPercent_G_7_; SizeOrderPercent_G[7])
            {
            }
            column(SizeOrderPercent_G_8_; SizeOrderPercent_G[8])
            {
            }
            column(SizeOrderPercent_G_9_; SizeOrderPercent_G[9])
            {
            }
            column(SizeOrderPercent_G_10_; SizeOrderPercent_G[10])
            {
            }
            column(SizeOrderPercent_G_11_; SizeOrderPercent_G[11])
            {
            }
            column(SizeOrderPercent_G_12_; SizeOrderPercent_G[12])
            {
            }
            column(SizeOrderPercent_G_13_; SizeOrderPercent_G[13])
            {
            }
            column(SizeOrderPercent_G_14_; SizeOrderPercent_G[14])
            {
            }
            column(SizeOrderPercent_G_15_; SizeOrderPercent_G[15])
            {
            }
            column(SizeOrderPercent_G_16_; SizeOrderPercent_G[16])
            {
            }
            column(SizeOrderPercent_G_17_; SizeOrderPercent_G[17])
            {
            }
            column(SizeOrderPercent_G_18_; SizeOrderPercent_G[18])
            {
            }
            column(SizeOrderPercent_G_19_; SizeOrderPercent_G[19])
            {
            }
            column(SizeOrderPercent_G_20_; SizeOrderPercent_G[20])
            {
            }
            column(V100_0__; '100,0%')
            {
            }
            column(V100_0___Control1000000004; '100,0%')
            {
            }
            column(V100_0___Control1000000005; '100,0%')
            {
            }
            column(Sizes_StatisticCaption; Sizes_StatisticCaptionLbl)
            {
            }
            column(sorted_by_parts_of_size_gruoupsCaption; sorted_by_parts_of_size_gruoupsCaptionLbl)
            {
            }
            column(Evaluation_of_Sales__Inventory_and_OrdersCaption; Evaluation_of_Sales__Inventory_and_OrdersCaptionLbl)
            {
            }
            column(Example_EvaluationCaption; Example_EvaluationCaptionLbl)
            {
            }
            column(BEDAV_Microsoft_Dynamics_NAV_FashionCaption; BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Sizes_StatisticCaption_Control1000000110; Sizes_StatisticCaption_Control1000000110Lbl)
            {
            }
            column(Period_from___to_Caption; Period_from___to_CaptionLbl)
            {
            }
            column(Rep__Level__Caption; Rep__Level__CaptionLbl)
            {
            }
            column(Location_Filter__Caption; Location_Filter__CaptionLbl)
            {
            }
            column(Season_Filter_Caption; Season_Filter_CaptionLbl)
            {
            }
            column(SizeCaption; SizeCaptionLbl)
            {
            }
            column(TotalCaption; TotalCaptionLbl)
            {
            }
            column(SalesCaption; SalesCaptionLbl)
            {
            }
            column(OrderCaption; OrderCaptionLbl)
            {
            }
            column(from_SRCaption; from_SRCaptionLbl)
            {
            }
            column(InventoryCaption; InventoryCaptionLbl)
            {
            }
            column(from_SRCaption_Control1117300033; from_SRCaption_Control1117300033Lbl)
            {
            }
            column(from_SRCaption_Control1117300034; from_SRCaption_Control1117300034Lbl)
            {
            }
            column(Size_Runs_Total_Code; Code)
            {
            }

            trigger OnAfterGetRecord()
            begin
                Displaytext_G := Code + ' ' + Description;
                Lfd_G := Lfd_G + 1;
                Window_G.Update(1, Displaytext_G);
                Window_G.Update(2, Round(Lfd_G / Ges_G * 10000, 1));

                Clear(SizeSalePercent_G);
                Clear(SizeInvPercent_G);
                Clear(SizeOrderPercent_G);

                CalcFields("No. of Sizes");           // wird weiter unten noch mal gebraucht
                if "No. of Sizes" = 0 then
                    CurrReport.Skip();

                FashionStat_GT.Reset();
                FashionStat_GT.SetFilter(DateFT, Format(FromDate_G) + '..' + Format(ToDate_G));
                if LocationFilter_G <> '' then
                    FashionStat_GT.SetFilter(LocFT, LocationFilter_G);
                if SeasonFilter_G <> '' then
                    FashionStat_GT.SetFilter(SeasonFT, SeasonFilter_G);

                case Dataitem_G of
                    Dataitem_G::Gesamtunternehmen:
                        ;
                    Dataitem_G::Bereich:
                        FashionStat_GT.SetFilter(InvPostGrFT, Filtertext_G);
                    Dataitem_G::Abteilung:
                        FashionStat_GT.SetFilter(DivisFT, Filtertext_G);
                    Dataitem_G::Hauptwarengruppen:
                        FashionStat_GT.SetFilter(MainWGFT, Filtertext_G);
                    Dataitem_G::Warengruppe:
                        FashionStat_GT.SetFilter(ItemCatFT, Filtertext_G);
                    Dataitem_G::Artikel:
                        FashionStat_GT.SetFilter(FashionStat_GT.ItemFT, Filtertext_G);
                end;
                FashionStat_GT.SetFilter(SizeRunFT, Format(Code));

                FashionStat_GT.CalcFields("Sale Quantity", "Inventory Quantity", "Outst. Qty. in Purch. Order");
                SRSale_G := FashionStat_GT."Sale Quantity";
                SRInventory_G := FashionStat_GT."Inventory Quantity";
                SROrder_G := FashionStat_GT."Outst. Qty. in Purch. Order";

                if (SRSale_G = 0) and (SRInventory_G = 0) and (SROrder_G = 0) then
                    CurrReport.Skip();

                Clear(Size_G);
                Clear(SizeSale_G);
                Clear(SizeInventory_G);
                Clear(SizeOrder_G);
                i_G := 0;

                Sizes_GT.Reset();
                Sizes_GT.SetCurrentKey("Size Run", Sequence);
                Sizes_GT.Ascending(true);
                Sizes_GT.SetRange("Size Run", Code);
                if Sizes_GT.Find('-') then
                    repeat
                        i_G += 1;
                        Size_G[i_G] := Sizes_GT.Size;
                    until Sizes_GT.Next() = 0;

                for i_G := 1 to "No. of Sizes" do begin
                    FashionStat_GT.SetFilter(SizeFT, Format(Size_G[i_G]));
                    FashionStat_GT.CalcFields("Sale Quantity", "Inventory Quantity", "Outst. Qty. in Purch. Order");
                    SizeSale_G[i_G] := FashionStat_GT."Sale Quantity";
                    SizeInventory_G[i_G] := FashionStat_GT."Inventory Quantity";
                    SizeOrder_G[i_G] := FashionStat_GT."Outst. Qty. in Purch. Order";

                    if (SRSale_G <> 0) and (SizeSale_G[i_G] <> 0) then
                        SizeSalePercent_G[i_G] := Format(100 * SizeSale_G[i_G] / SRSale_G, -9, '<Precision,1:1><Standard Format,0>') + '%';
                    if (SRInventory_G <> 0) and (SizeInventory_G[i_G] <> 0) then
                        SizeInvPercent_G[i_G] := Format(100 * SizeInventory_G[i_G] / SRInventory_G, -9, '<Precision,1:1><Standard Format,0>') + '%';
                    if (SROrder_G <> 0) and (SizeOrder_G[i_G] <> 0) then
                        SizeOrderPercent_G[i_G] := Format(100 * SizeOrder_G[i_G] / SROrder_G, -9, '<Precision,1:1><Standard Format,0>') + '%';
                end;
            end;

            trigger OnPreDataItem()
            var
                CalculateLbl: Label 'Calculate  #1############\@2@@@@@@@@@@@@@@@@@@@@@@';
            begin
                CompanyInfo_GT.Get();
                CompName_G := CompanyInfo_GT.Name;
                if not FashionRepSetup_GT.Get(UserId()) then begin
                    FashionRepSetup_GT.Init();
                    FashionRepSetup_GT."User ID" := UserId();
                    FashionRepSetup_GT.Insert();
                end;

                FashionRepSetup_GT."From Date  (Size Stat.)" := FromDate_G;
                FashionRepSetup_GT."To Date  (Size Stat.)" := ToDate_G;
                FashionRepSetup_GT."Dataitem (Size Stat.)" := Dataitem_G;
                FashionRepSetup_GT."Filter Text (Size Stat.)" := Filtertext_G;
                FashionRepSetup_GT."Location Filter (Age Stat.)" := LocationFilter_G;
                FashionRepSetup_GT."Season Filter (Size Stat.)" := SeasonFilter_G;
                FashionRepSetup_GT.Modify();

                Commit();
                Window_G.Open(CalculateLbl);

                case Dataitem_G of
                    Dataitem_G::Gesamtunternehmen:
                        FilterDisplaytext_G := 'Gesamtunternehmen';
                    Dataitem_G::Bereich:
                        FilterDisplaytext_G := 'Bereich ' + Filtertext_G;
                    Dataitem_G::Abteilung:
                        FilterDisplaytext_G := 'Abteilung ' + Filtertext_G;
                    Dataitem_G::Hauptwarengruppen:
                        FilterDisplaytext_G := 'Hauptwarengruppe ' + Filtertext_G;
                    Dataitem_G::Warengruppe:
                        FilterDisplaytext_G := 'Warengruppe ' + Filtertext_G;
                    Dataitem_G::Artikel:
                        FilterDisplaytext_G := 'Artikel ' + Filtertext_G;
                end;

                Lfd_G := 0;
                Ges_G := Count();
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
                    field("From Date"; FromDate_G)
                    {
                        Caption = 'From Date';
                    }
                    field("To Date"; ToDate_G)
                    {
                        Caption = 'To Date';
                    }
                    field("Data Item"; Dataitem_G)
                    {
                        Caption = 'Reporting Level';

                        trigger OnValidate()
                        begin
                            Filtertext_G := '';
                        end;
                    }
                    field("Location Filter"; LocationFilter_G)
                    {
                        Caption = 'Location Filter';
                        TableRelation = Location;
                    }
                    field("Season Filter"; SeasonFilter_G)
                    {
                        Caption = 'Filter Season';
                        TableRelation = Season;
                    }
                    field(Filtertext; Filtertext_G)
                    {
                        Caption = 'Filter Reporting Level';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            case Dataitem_G of
                                Dataitem_G::Bereich:
                                    begin
                                        InvPostingGroup_GT.Reset();
                                        if Page.RunModal(0, InvPostingGroup_GT) = Action::LookupOK then
                                            Filtertext_G := InvPostingGroup_GT.Code;
                                    end;
                                Dataitem_G::Abteilung:
                                    begin
                                        Division_GT.Reset();
                                        if Page.RunModal(0, Division_GT) = Action::LookupOK then
                                            Filtertext_G := Division_GT.Code;
                                    end;
                                Dataitem_G::Hauptwarengruppen:
                                    begin
                                        MainWaregroup_GT.Reset();
                                        if Page.RunModal(0, MainWaregroup_GT) = Action::LookupOK then
                                            Filtertext_G := MainWaregroup_GT.Code;
                                    end;
                                Dataitem_G::Warengruppe:
                                    begin
                                        ItemCat_GT.Reset();
                                        if Page.RunModal(Page::"Item Categories", ItemCat_GT) = Action::LookupOK then
                                            Filtertext_G := ItemCat_GT.Code;
                                    end;
                                Dataitem_G::Artikel:
                                    begin
                                        Item_GT.Reset();
                                        if Page.RunModal(Page::"Item List", Item_GT) = Action::LookupOK then
                                            Filtertext_G := Item_GT."No.";
                                    end;
                            end;
                        end;
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            if FashionRepSetup_GT.Get(UserId()) then begin
                FromDate_G := FashionRepSetup_GT."From Date  (Size Stat.)";
                ToDate_G := FashionRepSetup_GT."To Date  (Size Stat.)";
                Dataitem_G := FashionRepSetup_GT."Dataitem (Size Stat.)";
                Filtertext_G := FashionRepSetup_GT."Filter Text (Size Stat.)";
                LocationFilter_G := FashionRepSetup_GT."Location Filter (Size Stat.)";
                SeasonFilter_G := FashionRepSetup_GT."Season Filter (Size Stat.)";
            end;
        end;
    }

    labels
    {
    }

    var
        CompanyInfo_GT: Record "Company Information";
        FashionStat_GT: Record "Fashion Statistic";
        FashionRepSetup_GT: Record "Fashion Reporting Setup";
        InvPostingGroup_GT: Record "Inventory Posting Group";
        Division_GT: Record Division;
        MainWaregroup_GT: Record "Main Waregroup";
        ItemCat_GT: Record "Item Category";
        Item_GT: Record Item;
        Sizes_GT: Record "Sizes Assigned";
        CompName_G: Text[30];
        Window_G: Dialog;
        FromDate_G: Date;
        ToDate_G: Date;
        SeasonFilter_G: Code[100];
        Ges_G: Integer;
        Lfd_G: Integer;
        Dataitem_G: Option Gesamtunternehmen,Bereich,Abteilung,Hauptwarengruppen,Warengruppe,Artikel;
        Filtertext_G: Text[250];
        FilterDisplaytext_G: Text[250];
        Displaytext_G: Text[250];
        LocationFilter_G: Text[250];
        Size_G: array[20] of Code[10];
        SizeSale_G: array[20] of Decimal;
        SizeInventory_G: array[20] of Decimal;
        SizeOrder_G: array[20] of Decimal;
        SizeSalePercent_G: array[20] of Code[10];
        SizeInvPercent_G: array[20] of Code[10];
        SizeOrderPercent_G: array[20] of Code[10];
        SRSale_G: Decimal;
        SRInventory_G: Decimal;
        SROrder_G: Decimal;
        i_G: Integer;
        Sizes_StatisticCaptionLbl: Label 'Sizes Statistic';
        sorted_by_parts_of_size_gruoupsCaptionLbl: Label 'sorted by parts of size gruoups';
        Evaluation_of_Sales__Inventory_and_OrdersCaptionLbl: Label 'Evaluation of Sales, Inventory and Orders';
        Example_EvaluationCaptionLbl: Label 'Example Evaluation';
        BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl: Label 'BEDAV Microsoft Dynamics NAV Fashion';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Sizes_StatisticCaption_Control1000000110Lbl: Label 'Sizes Statistic';
        Period_from___to_CaptionLbl: Label 'Period from - to:';
        Rep__Level__CaptionLbl: Label 'Rep. Level :';
        Location_Filter__CaptionLbl: Label 'Location Filter :';
        Season_Filter_CaptionLbl: Label 'Season Filter:';
        SizeCaptionLbl: Label 'Size';
        TotalCaptionLbl: Label 'Total';
        SalesCaptionLbl: Label 'Sales';
        OrderCaptionLbl: Label 'Order';
        from_SRCaptionLbl: Label '% from SR';
        InventoryCaptionLbl: Label 'Inventory';
        from_SRCaption_Control1117300033Lbl: Label '% from SR';
        from_SRCaption_Control1117300034Lbl: Label '% from SR';
}

