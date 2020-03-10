report 5079365 "Manager Info (long)"
{
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/ManagerInfolong.rdlc';
    Caption = 'Manager Info (long)';

    dataset
    {
        dataitem("Item Category"; "Item Category")
        {
            DataItemTableView = SORTING(Code);
            PrintOnlyIfDetail = true;
            RequestFilterFields = "Code";
            column(CompName_G; CompName_G)
            {
            }
            column(Filter___GETFILTERS; 'Filter ' + GetFilters())
            {
            }
            column(STRSUBSTNO__aktuelle_Auswertungssaison__1__FashionSetup_GT__Current_Season_Of_Evaluation__; StrSubstNo('aktuelle Auswertungssaison %1', FashionSetup_GT."Current Season Of Evaluation"))
            {
            }
            column(FORMAT_WORKDATE_0_4_; Format(WorkDate(), 0, 4))
            {
            }
            column(USERID; UserId())
            {
            }
            column(Datumsfilter______FORMAT_DatumsFilterEingabe_G_; 'Datumsfilter: ' + Format(DatumsFilterEingabe_G))
            {
            }
            column(ErzSpanneNetto_G; ErzSpanneNetto_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(ROUND_VKWert_G_1_0_; Round(VKWert_G, 1.0))
            {
                DecimalPlaces = 0 : 0;
            }
            column(VKMenge_G; VKMenge_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(KumVKMenge_G; KumVKMenge_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ROUND_KumVKWert_G_1_0_; Round(KumVKWert_G, 1.0))
            {
                DecimalPlaces = 0 : 0;
            }
            column(ROUND_KumWGdurchPreis_G_1_0_; Round(KumWGdurchPreis_G, 1.0))
            {
                DecimalPlaces = 0 : 0;
            }
            column(ROUND_WGdurchPreis_G_1_0_; Round(WGdurchPreis_G, 1.0))
            {
                DecimalPlaces = 0 : 0;
            }
            column(EKMenge_G; EKMenge_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(KumEKMenge_G; KumEKMenge_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ROUND_EKWert_G_1_0_; Round(EKWert_G, 1.0))
            {
                DecimalPlaces = 0 : 0;
            }
            column(ROUND_KumEKWert_G_1_0_; Round(KumEKWert_G, 1.0))
            {
                DecimalPlaces = 0 : 0;
            }
            column(ROUND_EKWertBruttoVK_G_1_0_; Round(EKWertBruttoVK_G, 1.0))
            {
                DecimalPlaces = 0 : 0;
            }
            column(ROUND_KumEKWertBruttoVK_G_1_0_; Round(KumEKWertBruttoVK_G, 1.0))
            {
                DecimalPlaces = 0 : 0;
            }
            column(BestMenge_G; BestMenge_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ROUND_BestWertEK_G_1_0_; Round(BestWertEK_G, 1.0))
            {
                DecimalPlaces = 0 : 0;
            }
            column(ROUND_RohErtrag_G_1_0_; Round(RohErtrag_G, 1.0))
            {
                DecimalPlaces = 0 : 0;
            }
            column(ROUND_KumREWert_G_1_0_; Round(KumREWert_G, 1.0))
            {
                DecimalPlaces = 0 : 0;
            }
            column(KumErzSpanneNetto_G; KumErzSpanneNetto_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(OrderRestMenge_G; OrderRestMenge_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ROUND_OrderRestBetrag_G_1_0_; Round(OrderRestBetrag_G, 1.0))
            {
                DecimalPlaces = 0 : 0;
            }
            column(Lug_G; Lug_G)
            {
                DecimalPlaces = 2 : 2;
            }
            column(EingSpanne_G; EingSpanne_G)
            {
                DecimalPlaces = 2 : 2;
            }
            column(KumEingSpanne_G; KumEingSpanne_G)
            {
                DecimalPlaces = 2 : 2;
            }
            column(KumErzSpanne_G; KumErzSpanne_G)
            {
                DecimalPlaces = 2 : 2;
            }
            column(ErzSpanne_G; ErzSpanne_G)
            {
                DecimalPlaces = 2 : 2;
            }
            column(KumBestSpanne_G; KumBestSpanne_G)
            {
                DecimalPlaces = 2 : 2;
            }
            column(EKAnteil_G; EKAnteil_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(EKAnteilKum_G; EKAnteilKum_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(VKAnteilKum_G; VKAnteilKum_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(VKAnteil_G; VKAnteil_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(LgAnteil_G; LgAnteil_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(Item_Category_Description; Description)
            {
            }
            column(Item_Category_Code; Code)
            {
            }
            column(BestandAltMW_G; BestandAltMW_G)
            {
            }
            column(BestandNeuMW_G; BestandNeuMW_G)
            {
            }
            column(BestandAltMW__G_; "BestandAltMW%_G")
            {
            }
            column(VKAltWareMW_G; VKAltWareMW_G)
            {
            }
            column(VKNeuWareMW_G; VKNeuWareMW_G)
            {
            }
            column(VKAltWareMW__G_; "VKAltWareMW%_G")
            {
            }
            column(Management_InformationCaption; Management_InformationCaptionLbl)
            {
            }
            column(Indicators_refered_to_Item_Categories_with_particle_size_distribution_and_the_best_vendor_Caption; Indicators_refered_to_Item_Categories_with_particle_size_distribution_and_the_best_vendor_CaptionLbl)
            {
            }
            column(Example_EvaluationCaption; Example_EvaluationCaptionLbl)
            {
            }
            column(BEDAV_Microsoft_Dynamics_NAV_FashionCaption; BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl)
            {
            }
            column(Management_InformationCaption_Control1; Management_InformationCaption_Control1Lbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Values_in_Size_Matrix__within_DatefilterCaption; Values_in_Size_Matrix__within_DatefilterCaptionLbl)
            {
            }
            column(Values_in_Size_Matrix__up_to_dateCaption; Values_in_Size_Matrix__up_to_dateCaptionLbl)
            {
            }
            column(Qty_Caption; Qty_CaptionLbl)
            {
            }
            column(SALECaption; SALECaptionLbl)
            {
            }
            column(Qty_Caption_Control46; Qty_Caption_Control46Lbl)
            {
            }
            column(Sale_ValueCaption; Sale_ValueCaptionLbl)
            {
            }
            column(PURCHASECaption; PURCHASECaptionLbl)
            {
            }
            column(Qty_Caption_Control52; Qty_Caption_Control52Lbl)
            {
            }
            column(Value_CostCaption; Value_CostCaptionLbl)
            {
            }
            column(INVENTORYCaption; INVENTORYCaptionLbl)
            {
            }
            column(Qty_Caption_Control63; Qty_Caption_Control63Lbl)
            {
            }
            column(Value_CostCaption_Control65; Value_CostCaption_Control65Lbl)
            {
            }
            column(RATE_OF_RETURN__net_Caption; RATE_OF_RETURN__net_CaptionLbl)
            {
            }
            column(GP_Caption; GP_CaptionLbl)
            {
            }
            column(Gross_ProfitCaption; Gross_ProfitCaptionLbl)
            {
            }
            column(Sale_ValueCaption_Control69; Sale_ValueCaption_Control69Lbl)
            {
            }
            column(ORDERCaption; ORDERCaptionLbl)
            {
            }
            column(Value_CostCaption_Control122; Value_CostCaption_Control122Lbl)
            {
            }
            column(total__up_to_date__Caption; total__up_to_date__CaptionLbl)
            {
            }
            column(APCaption; APCaptionLbl)
            {
            }
            column(RITCaption; RITCaptionLbl)
            {
            }
            column(MarginCaption; MarginCaptionLbl)
            {
            }
            column(MarginCaption_Control59; MarginCaption_Control59Lbl)
            {
            }
            column(MarginCaption_Control64; MarginCaption_Control64Lbl)
            {
            }
            column(CostCaption; CostCaptionLbl)
            {
            }
            column(SaleCaption_Control535; SaleCaption_Control535Lbl)
            {
            }
            column(BCaption; BCaptionLbl)
            {
            }
            column(PARTCaption; PARTCaptionLbl)
            {
            }
            column(within_Datefilter_Caption; within_Datefilter_CaptionLbl)
            {
            }
            column(Leftover_MerchandiseCaption; Leftover_MerchandiseCaptionLbl)
            {
            }
            column(Inv__PC_oldCaption; Inv__PC_oldCaptionLbl)
            {
            }
            column(Inv__PC_newCaption; Inv__PC_newCaptionLbl)
            {
            }
            column(Inv__PC_oldCaption_Control104; Inv__PC_oldCaption_Control104Lbl)
            {
            }
            column(Sale_incl__VAT_oldCaption; Sale_incl__VAT_oldCaptionLbl)
            {
            }
            column(Sale_incl__VAT_oldCaption_Control106; Sale_incl__VAT_oldCaption_Control106Lbl)
            {
            }
            column(Sale_incl__VAT_newCaption; Sale_incl__VAT_newCaptionLbl)
            {
            }
            column(InventoryCaption_Control101; InventoryCaption_Control101Lbl)
            {
            }
            column(SaleCaption_Control108; SaleCaption_Control108Lbl)
            {
            }
            dataitem("Item Category Size Run"; "Item Category Size Run")
            {
                DataItemLink = "Item Category Code" = FIELD(Code);
                DataItemTableView = SORTING("Item Category Code", "Size Run") WHERE("Size Run" = FILTER(<> ''));

                trigger OnAfterGetRecord()
                begin
                    if i_G >= 250 then
                        CurrReport.Skip();

                    if not (("Item Category Code" <> ItemCategorySize_GT."Item Category Code") or
                     ("Size Run" <> ItemCategorySize_GT."Size Run"))
                    then
                        CurrReport.Skip();

                    FashStatistic_GT.SetFilter(SizeRunFT, "Size Run");
                    SizesAssi_GT.Reset();
                    SizesAssi_GT.SetCurrentKey("Size Run", Sequence);
                    SizesAssi_GT.SetRange("Size Run", "Size Run");
                    if SizesAssi_GT.Find('-') then
                        repeat
                            FashStatistic_GT.SetFilter(SizeFT, SizesAssi_GT.Size);
                            if not KumWerteInGroessen_G then
                                FashStatistic_GT.SetRange(DateFT)
                            else
                                if Format(DatumsFilterEingabe_G) <> '' then
                                    FashStatistic_GT.SetFilter(DateFT, Format(DatumsFilterEingabe_G));
                            FashStatistic_GT.CalcFields("Purchase Quantity", "Sale Quantity", "Inventory Quantity", "Outst. Qty. in Purch. Order");
                            if (FashStatistic_GT."Sale Quantity" <> 0) or
                               (FashStatistic_GT."Inventory Quantity" <> 0) or
                               (FashStatistic_GT."Purchase Quantity" <> 0) or
                               (FashStatistic_GT."Outst. Qty. in Purch. Order" <> 0)
                            then begin
                                AnzahlGroessen_G := AnzahlGroessen_G + 1;
                                if i_G <= 250 then begin
                                    i_G := i_G + 1;
                                    Size_G[i_G, 1] := SizesAssi_GT."Size Run";      // FORMAT(i_G);
                                    Size_G[i_G, 2] := SizesAssi_GT.Size;
                                    Werte_G[i_G, 1] := i_G;
                                    Werte_G[i_G, 2] := FashStatistic_GT."Sale Quantity";                      // [i,2] = Verkaufsmenge
                                    Werte_G[i_G, 3] := FashStatistic_GT."Inventory Quantity";                 // [i,3] = Bestand
                                    Werte_G[i_G, 4] := FashStatistic_GT."Outst. Qty. in Purch. Order";        // [i,4] = Ordermenge
                                end;
                            end;
                        until (SizesAssi_GT.Next() = 0) or (i_G > 250);

                    ItemCategorySize_GT := "Item Category Size Run";

                    if i_G >= 250 then
                        CurrReport.Skip();
                end;

                trigger OnPostDataItem()
                begin
                    if AnzahlGroessen_G = 0 then
                        AnzahlSchleifen_G := 0
                    else
                        AnzahlSchleifen_G := Round(AnzahlGroessen_G / MaxAnzGroessenProZeile_G, 1.0, '>');

                    // % von Verkauf
                    VKGesamt_G := 0;
                    for i_G := 1 to AnzahlGroessen_G do
                        VKGesamt_G := VKGesamt_G + Werte_G[i_G, 2];
                    for i_G := 1 to AnzahlGroessen_G do
                        if VKGesamt_G <> 0 then
                            Werte_G[i_G, 5] := Round(Werte_G[i_G, 2] / VKGesamt_G * 100, 1.0);

                    // % von Bestand
                    BestGes_G := 0;
                    for i_G := 1 to AnzahlGroessen_G do
                        BestGes_G := BestGes_G + Werte_G[i_G, 3];
                    for i_G := 1 to AnzahlGroessen_G do
                        if BestGes_G <> 0 then
                            Werte_G[i_G, 6] := Round(Werte_G[i_G, 3] / BestGes_G * 100, 1.0);

                    // % von Order
                    OrdGes_G := 0;
                    for i_G := 1 to AnzahlGroessen_G do
                        OrdGes_G := OrdGes_G + Werte_G[i_G, 4];
                    for i_G := 1 to AnzahlGroessen_G do
                        if OrdGes_G <> 0 then
                            Werte_G[i_G, 7] := Round(Werte_G[i_G, 4] / OrdGes_G * 100, 1.0);
                end;

                trigger OnPreDataItem()
                begin
                    i_G := 0;
                    Clear(Size_G);
                    Clear(Werte_G);
                    AnzahlGroessen_G := 0;
                end;
            }
            dataitem("Integer"; "Integer")
            {
                DataItemTableView = SORTING(Number);
                column(DruckVKGesamt_G; DruckVKGesamt_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(DruckBestGes_G; DruckBestGes_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_n_G_39_3_; Werte_G[n_G + n_G + 39, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_39_2_; Werte_G[n_G + 39, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_n_G_39_2_; Size_G[n_G + n_G + 39, 2])
                {
                }
                column(Werte_G_n_G_38_3_; Werte_G[n_G + 38, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_38_2_; Werte_G[n_G + 38, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_n_G_38_2_; Size_G[n_G + n_G + 38, 2])
                {
                }
                column(DruckOrdGes_G; DruckOrdGes_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_39_4_; Werte_G[n_G + 39, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_38_4_; Werte_G[n_G + 38, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_n_G_37_2_; Size_G[n_G + n_G + 37, 2])
                {
                }
                column(Werte_G_n_G_37_2_; Werte_G[n_G + 37, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_37_3_; Werte_G[n_G + 37, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_37_4_; Werte_G[n_G + 37, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_n_G_36_2_; Size_G[n_G + n_G + 36, 2])
                {
                }
                column(Werte_G_n_G_36_2_; Werte_G[n_G + 36, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_36_3_; Werte_G[n_G + 36, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_36_4_; Werte_G[n_G + 36, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_n_G_35_2_; Size_G[n_G + n_G + 35, 2])
                {
                }
                column(Werte_G_n_G_35_2_; Werte_G[n_G + 35, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_35_3_; Werte_G[n_G + 35, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_35_4_; Werte_G[n_G + 35, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_37_5_; Werte_G[n_G + 37, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_36_5_; Werte_G[n_G + 36, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_35_5_; Werte_G[n_G + 35, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_38_5_; Werte_G[n_G + 38, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_39_5_; Werte_G[n_G + 39, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_n_G_34_2_; Size_G[n_G + n_G + 34, 2])
                {
                }
                column(Werte_G_n_G_34_2_; Werte_G[n_G + 34, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_34_3_; Werte_G[n_G + 34, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_34_4_; Werte_G[n_G + 34, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_34_5_; Werte_G[n_G + 34, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_37_6_; Werte_G[n_G + 37, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_36_6_; Werte_G[n_G + 36, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_34_6_; Werte_G[n_G + 34, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_35_6_; Werte_G[n_G + 35, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_38_6_; Werte_G[n_G + 38, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_39_6_; Werte_G[n_G + 39, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_n_G_33_2_; Size_G[n_G + n_G + 33, 2])
                {
                }
                column(Werte_G_n_G_33_2_; Werte_G[n_G + 33, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_33_3_; Werte_G[n_G + 33, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_33_4_; Werte_G[n_G + 33, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_33_5_; Werte_G[n_G + 33, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_33_6_; Werte_G[n_G + 33, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_n_G_32_2_; Size_G[n_G + n_G + 32, 2])
                {
                }
                column(Werte_G_n_G_32_2_; Werte_G[n_G + 32, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_32_3_; Werte_G[n_G + 32, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_32_4_; Werte_G[n_G + 32, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_32_5_; Werte_G[n_G + 32, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_32_6_; Werte_G[n_G + 32, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_33_7_; Werte_G[n_G + 33, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_32_7_; Werte_G[n_G + 32, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_37_7_; Werte_G[n_G + 37, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_36_7_; Werte_G[n_G + 36, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_34_7_; Werte_G[n_G + 34, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_35_7_; Werte_G[n_G + 35, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_38_7_; Werte_G[n_G + 38, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_39_7_; Werte_G[n_G + 39, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_n_G_31_2_; Size_G[n_G + n_G + 31, 2])
                {
                }
                column(Werte_G_n_G_31_2_; Werte_G[n_G + 31, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_31_3_; Werte_G[n_G + 31, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_31_4_; Werte_G[n_G + 31, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_31_5_; Werte_G[n_G + 31, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_31_6_; Werte_G[n_G + 31, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_31_7_; Werte_G[n_G + 31, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_30_5_; Werte_G[n_G + 30, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_30_4_; Werte_G[n_G + 30, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_30_3_; Werte_G[n_G + 30, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_30_2_; Werte_G[n_G + 30, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_n_G_30_2_; Size_G[n_G + n_G + 30, 2])
                {
                }
                column(Werte_G_n_G_30_6_; Werte_G[n_G + 30, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_30_7_; Werte_G[n_G + 30, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_29_5_; Werte_G[n_G + 29, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_29_4_; Werte_G[n_G + 29, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_29_3_; Werte_G[n_G + 29, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_29_2_; Werte_G[n_G + 29, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_n_G_29_2_; Size_G[n_G + n_G + 29, 2])
                {
                }
                column(Werte_G_n_G_29_6_; Werte_G[n_G + 29, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_29_7_; Werte_G[n_G + 29, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_28_5_; Werte_G[n_G + 28, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_28_4_; Werte_G[n_G + 28, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_28_3_; Werte_G[n_G + 28, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_28_2_; Werte_G[n_G + 28, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_28_2_; Size_G[n_G + 28, 2])
                {
                }
                column(Werte_G_n_G_28_6_; Werte_G[n_G + 28, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_28_7_; Werte_G[n_G + 28, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_27_2_; Size_G[n_G + 27, 2])
                {
                }
                column(Werte_G_n_G_27_3_; Werte_G[n_G + 27, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_27_2_; Werte_G[n_G + 27, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_27_4_; Werte_G[n_G + 27, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_27_5_; Werte_G[n_G + 27, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_27_6_; Werte_G[n_G + 27, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_27_7_; Werte_G[n_G + 27, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_26_2_; Size_G[n_G + 26, 2])
                {
                }
                column(Werte_G_n_G_26_2_; Werte_G[n_G + 26, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_26_3_; Werte_G[n_G + 26, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_26_4_; Werte_G[n_G + 26, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_26_5_; Werte_G[n_G + 26, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_26_7_; Werte_G[n_G + 26, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_26_7__Control206; Werte_G[n_G + 26, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_25_2_; Size_G[n_G + 25, 2])
                {
                }
                column(Werte_G_n_G_25_2_; Werte_G[n_G + 25, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_25_3_; Werte_G[n_G + 25, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_25_4_; Werte_G[n_G + 25, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_25_5_; Werte_G[n_G + 25, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_25_6_; Werte_G[n_G + 25, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_25_7_; Werte_G[n_G + 25, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_24_2_; Size_G[n_G + 24, 2])
                {
                }
                column(Werte_G_n_G_24_2_; Werte_G[n_G + 24, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_24_3_; Werte_G[n_G + 24, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_24_4_; Werte_G[n_G + 24, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_24_5_; Werte_G[n_G + 24, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_24_6_; Werte_G[n_G + 24, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_24_7_; Werte_G[n_G + 24, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_23_2_; Size_G[n_G + 23, 2])
                {
                }
                column(Werte_G_n_G_23_2_; Werte_G[n_G + 23, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_23_3_; Werte_G[n_G + 23, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_23_4_; Werte_G[n_G + 23, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_23_5_; Werte_G[n_G + 23, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_23_6_; Werte_G[n_G + 23, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_23_7_; Werte_G[n_G + 23, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_22_2_; Size_G[n_G + 22, 2])
                {
                }
                column(Werte_G_n_G_22_2_; Werte_G[n_G + 22, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_22_3_; Werte_G[n_G + 22, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_22_4_; Werte_G[n_G + 22, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_22_5_; Werte_G[n_G + 22, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_22_6_; Werte_G[n_G + 22, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_22_7_; Werte_G[n_G + 22, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_21_2_; Size_G[n_G + 21, 2])
                {
                }
                column(Werte_G_n_G_21_2_; Werte_G[n_G + 21, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_21_3_; Werte_G[n_G + 21, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_21_4_; Werte_G[n_G + 21, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_21_5_; Werte_G[n_G + 21, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_21_6_; Werte_G[n_G + 21, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_21_7_; Werte_G[n_G + 21, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_20_2_; Size_G[n_G + 20, 2])
                {
                }
                column(Werte_G_n_G_20_2_; Werte_G[n_G + 20, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_20_3_; Werte_G[n_G + 20, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_20_4_; Werte_G[n_G + 20, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_20_5_; Werte_G[n_G + 20, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_20_6_; Werte_G[n_G + 20, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_20_7_; Werte_G[n_G + 20, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_19_2_; Size_G[n_G + 19, 2])
                {
                }
                column(Werte_G_n_G_19_2_; Werte_G[n_G + 19, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_19_3_; Werte_G[n_G + 19, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_19_4_; Werte_G[n_G + 19, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_19_5_; Werte_G[n_G + 19, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_19_6_; Werte_G[n_G + 19, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_19_7_; Werte_G[n_G + 19, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_18_2_; Size_G[n_G + 18, 2])
                {
                }
                column(Werte_G_n_G_18_2_; Werte_G[n_G + 18, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_18_3_; Werte_G[n_G + 18, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_18_4_; Werte_G[n_G + 18, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_18_5_; Werte_G[n_G + 18, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_18_6_; Werte_G[n_G + 18, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_18_7_; Werte_G[n_G + 18, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_17_2_; Size_G[n_G + 17, 2])
                {
                }
                column(Werte_G_n_G_17_2_; Werte_G[n_G + 17, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_17_3_; Werte_G[n_G + 17, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_17_4_; Werte_G[n_G + 17, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_17_5_; Werte_G[n_G + 17, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_17_6_; Werte_G[n_G + 17, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_17_7_; Werte_G[n_G + 17, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_16_2_; Size_G[n_G + 16, 2])
                {
                }
                column(Werte_G_n_G_16_2_; Werte_G[n_G + 16, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_16_3_; Werte_G[n_G + 16, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_16_4_; Werte_G[n_G + 16, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_16_5_; Werte_G[n_G + 16, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_16_6_; Werte_G[n_G + 16, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_16_7_; Werte_G[n_G + 16, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_15_2_; Size_G[n_G + 15, 2])
                {
                }
                column(Werte_G_n_G_15_2_; Werte_G[n_G + 15, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_15_3_; Werte_G[n_G + 15, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_15_4_; Werte_G[n_G + 15, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_15_5_; Werte_G[n_G + 15, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_15_6_; Werte_G[n_G + 15, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_15_7_; Werte_G[n_G + 15, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_14_2_; Size_G[n_G + 14, 2])
                {
                }
                column(Werte_G_n_G_14_2_; Werte_G[n_G + 14, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_14_3_; Werte_G[n_G + 14, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_14_4_; Werte_G[n_G + 14, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_14_5_; Werte_G[n_G + 14, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_14_6_; Werte_G[n_G + 14, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_14_7_; Werte_G[n_G + 14, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_13_2_; Size_G[n_G + 13, 2])
                {
                }
                column(Werte_G_n_G_13_2_; Werte_G[n_G + 13, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_13_3_; Werte_G[n_G + 13, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_13_4_; Werte_G[n_G + 13, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_13_5_; Werte_G[n_G + 13, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_13_6_; Werte_G[n_G + 13, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_13_7_; Werte_G[n_G + 13, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_12_2_; Size_G[n_G + 12, 2])
                {
                }
                column(Werte_G_n_G_12_2_; Werte_G[n_G + 12, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_12_3_; Werte_G[n_G + 12, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_12_4_; Werte_G[n_G + 12, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_12_5_; Werte_G[n_G + 12, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_12_6_; Werte_G[n_G + 12, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_12_7_; Werte_G[n_G + 12, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_11_2_; Size_G[n_G + 11, 2])
                {
                }
                column(Werte_G_n_G_11_2_; Werte_G[n_G + 11, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_11_3_; Werte_G[n_G + 11, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_11_4_; Werte_G[n_G + 11, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_11_5_; Werte_G[n_G + 11, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_11_6_; Werte_G[n_G + 11, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_11_7_; Werte_G[n_G + 11, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_10_2_; Size_G[n_G + 10, 2])
                {
                }
                column(Werte_G_n_G_10_2_; Werte_G[n_G + 10, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_10_3_; Werte_G[n_G + 10, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_10_4_; Werte_G[n_G + 10, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_10_5_; Werte_G[n_G + 10, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_10_6_; Werte_G[n_G + 10, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_10_7_; Werte_G[n_G + 10, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_9_2_; Size_G[n_G + 9, 2])
                {
                }
                column(Werte_G_n_G_9_2_; Werte_G[n_G + 9, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_9_3_; Werte_G[n_G + 9, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_9_4_; Werte_G[n_G + 9, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_9_5_; Werte_G[n_G + 9, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_9_6_; Werte_G[n_G + 9, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_9_7_; Werte_G[n_G + 9, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_8_2_; Size_G[n_G + 8, 2])
                {
                }
                column(Werte_G_n_G_8_2_; Werte_G[n_G + 8, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_8_3_; Werte_G[n_G + 8, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_8_4_; Werte_G[n_G + 8, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_8_5_; Werte_G[n_G + 8, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_8_6_; Werte_G[n_G + 8, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_8_7_; Werte_G[n_G + 8, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_7_2_; Size_G[n_G + 7, 2])
                {
                }
                column(Werte_G_n_G_7_2_; Werte_G[n_G + 7, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_7_3_; Werte_G[n_G + 7, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_7_4_; Werte_G[n_G + 7, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_7_5_; Werte_G[n_G + 7, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_7_6_; Werte_G[n_G + 7, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_7_7_; Werte_G[n_G + 7, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_6_2_; Werte_G[n_G + 6, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_6_3_; Werte_G[n_G + 6, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_6_4_; Werte_G[n_G + 6, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_6_5_; Werte_G[n_G + 6, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_6_2_; Size_G[n_G + 6, 2])
                {
                }
                column(Werte_G_n_G_6_6_; Werte_G[n_G + 6, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_6_7_; Werte_G[n_G + 6, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_5_2_; Werte_G[n_G + 5, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_5_3_; Werte_G[n_G + 5, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_5_4_; Werte_G[n_G + 5, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_5_5_; Werte_G[n_G + 5, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_5_2_; Size_G[n_G + 5, 2])
                {
                }
                column(Werte_G_n_G_5_6_; Werte_G[n_G + 5, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_5_7_; Werte_G[n_G + 5, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_4_2_; Werte_G[n_G + 4, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_4_3_; Werte_G[n_G + 4, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_4_4_; Werte_G[n_G + 4, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_4_5_; Werte_G[n_G + 4, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_4_2_; Size_G[n_G + 4, 2])
                {
                }
                column(Werte_G_n_G_4_6_; Werte_G[n_G + 4, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_4_7_; Werte_G[n_G + 4, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_3_2_; Werte_G[n_G + 3, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_3_3_; Werte_G[n_G + 3, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_3_4_; Werte_G[n_G + 3, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_3_5_; Werte_G[n_G + 3, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_3_2_; Size_G[n_G + 3, 2])
                {
                }
                column(Werte_G_n_G_3_6_; Werte_G[n_G + 3, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_3_7_; Werte_G[n_G + 3, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_2_2_; Size_G[n_G + 2, 2])
                {
                }
                column(Werte_G_n_G_2_2_; Werte_G[n_G + 2, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_2_3_; Werte_G[n_G + 2, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_2_4_; Werte_G[n_G + 2, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_2_5_; Werte_G[n_G + 2, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_2_6_; Werte_G[n_G + 2, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_2_7_; Werte_G[n_G + 2, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Size_G_n_G_1_2_; Size_G[n_G + 1, 2])
                {
                }
                column(Werte_G_n_G_1_2_; Werte_G[n_G + 1, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_1_3_; Werte_G[n_G + 1, 3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_1_4_; Werte_G[n_G + 1, 4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_1_5_; Werte_G[n_G + 1, 5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_1_6_; Werte_G[n_G + 1, 6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Werte_G_n_G_1_7_; Werte_G[n_G + 1, 7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(DruckGesamt_G; DruckGesamt_G)
                {
                }
                column(SaleCaption_Control521; SaleCaption_Control521Lbl)
                {
                }
                column(Inv_Caption; Inv_CaptionLbl)
                {
                }
                column(OrderCaption_Control523; OrderCaption_Control523Lbl)
                {
                }
                column(Ord_Caption; Ord_CaptionLbl)
                {
                }
                column(Inv_Caption_Control525; Inv_Caption_Control525Lbl)
                {
                }
                column(SaleCaption_Control526; SaleCaption_Control526Lbl)
                {
                }
                column(SizeCaption; SizeCaptionLbl)
                {
                }
                column(Integer_Number; Number)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    n_G := (Integer.Number - 1) * MaxAnzGroessenProZeile_G;
                    if AnzahlSchleifen_G = Integer.Number then begin
                        DruckVKGesamt_G := VKGesamt_G;
                        DruckBestGes_G := BestGes_G;
                        DruckOrdGes_G := OrdGes_G;
                        DruckGesamt_G := 'GESAMT';
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    if AnzahlSchleifen_G = 0 then
                        CurrReport.Break()
                    else
                        Integer.SetRange(Integer.Number, 1, AnzahlSchleifen_G);

                    DruckVKGesamt_G := 0;
                    DruckBestGes_G := 0;
                    DruckOrdGes_G := 0;
                    DruckGesamt_G := '';
                end;
            }
            dataitem(Sortier; "Item Category Vendor")
            {
                DataItemLink = "Item Category Code" = FIELD(Code);
                DataItemTableView = SORTING("Item Category Code", "Vendor No.") WHERE("Vendor No." = FILTER(<> ''));

                trigger OnAfterGetRecord()
                begin
                    FashStatistic_GT.Reset();
                    FashStatistic_GT.SetFilter(VendorFT, "Vendor No.");
                    FashStatistic_GT.SetFilter(ItemCatFT, "Item Category Code");

                    FashStatistic_GT.SetFilter(SeasonFT, FashionSetup_GT."Current Season Of Evaluation");
                    if Format(DatumsFilterEingabe_G) <> '' then
                        FashStatistic_GT.SetFilter(DateFT, Format(DatumsFilterEingabe_G));
                    FashStatistic_GT.CalcFields("Sale Value incl. VAT", "Inventory Quantity", "Outst. Qty. in Purch. Order");

                    "Sort Field" := 0;
                    if FashStatistic_GT."Sale Value incl. VAT" <> 0 then
                        "Sort Field" := FashStatistic_GT."Sale Value incl. VAT"
                    else
                        if (FashStatistic_GT."Outst. Qty. in Purch. Order" <> 0) or (FashStatistic_GT."Inventory Quantity" <> 0) then
                            "Sort Field" := 0.01;
                    Modify();
                    Window_G.Update(1, "Vendor No.");
                end;

                trigger OnPostDataItem()
                begin
                    Window_G.Close();
                end;

                trigger OnPreDataItem()
                var
                    SortingForVendLbl: Label 'Sorting for Vendor: #1#######';
                begin
                    Window_G.Open(SortingForVendLbl);
                end;
            }
            dataitem("Item Category Vendor"; "Item Category Vendor")
            {
                DataItemLink = "Item Category Code" = FIELD(Code);
                DataItemTableView = SORTING("Item Category Code", "Sort Field") ORDER(Descending) WHERE("Sort Field" = FILTER(<> 0));
                column(Item_Category__Description; "Item Category".Description)
                {
                }
                column(Item_Category__Code; "Item Category".Code)
                {
                }
                column(ROUND_FashStatistic_GT__Outst__Amount__in_Purch__Order__; Round(FashStatistic_GT."Outst. Amount. in Purch. Order"))
                {
                    DecimalPlaces = 0 : 0;
                }
                column(ROUND_FashStatistic_GT__Outst__Qty__in_Purch__Order__; Round(FashStatistic_GT."Outst. Qty. in Purch. Order"))
                {
                    DecimalPlaces = 0 : 0;
                }
                column(ROUND_RohErtrag_G_1_0__Control21; Round(RohErtrag_G, 1.0))
                {
                    DecimalPlaces = 0 : 0;
                }
                column(ROUND_FashStatistic_GT__Inventory_Value__Cost___; Round(FashStatistic_GT."Inventory Value (Cost)"))
                {
                    DecimalPlaces = 0 : 0;
                }
                column(ROUND_FashStatistic_GT__Inventory_Quantity__; Round(FashStatistic_GT."Inventory Quantity"))
                {
                    DecimalPlaces = 0 : 0;
                }
                column(FashStatistic_GT__Purchase_Quantity_; FashStatistic_GT."Purchase Quantity")
                {
                    DecimalPlaces = 0 : 0;
                }
                column(DurchschnPreis_G; DurchschnPreis_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(FashStatistic_GT__Sale_Value_incl__VAT_; FashStatistic_GT."Sale Value incl. VAT")
                {
                    DecimalPlaces = 0 : 0;
                }
                column(FashStatistic_GT__Sale_Quantity_; FashStatistic_GT."Sale Quantity")
                {
                }
                column(Vendor_GT_Name; Vendor_GT.Name)
                {
                }
                column(Item_Category_Vendor__Vendor_No__; "Vendor No.")
                {
                }
                column(FashStatistic_GT__Purchase_Value__Cost__; FashStatistic_GT."Purchase Value (Cost)")
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Lug_G_Control92; Lug_G)
                {
                    DecimalPlaces = 2 : 2;
                }
                column(ErfolgsZiffer_G; ErfolgsZiffer_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(EingSpanne_G_Control74; EingSpanne_G)
                {
                    DecimalPlaces = 2 : 2;
                }
                column(ErzSpanne_G_Control82; ErzSpanne_G)
                {
                    DecimalPlaces = 2 : 2;
                }
                column(BestSpanne_G; BestSpanne_G)
                {
                    DecimalPlaces = 2 : 2;
                }
                column(LiefVKAltWareMW__G_; "LiefVKAltWareMW%_G")
                {
                    DecimalPlaces = 0 : 1;
                }
                column(LiefBestandAltMW_G__; "LiefBestandAltMW_G%")
                {
                    DecimalPlaces = 0 : 1;
                }
                column(ErzSpanneNetto_G_Control439; ErzSpanneNetto_G)
                {
                    DecimalPlaces = 2 : 2;
                }
                column(AbvkProz_G; AbvkProz_G)
                {
                    DecimalPlaces = 1 : 1;
                }
                column(LiefVKAnteil_G; LiefVKAnteil_G)
                {
                    DecimalPlaces = 1 : 1;
                }
                column(LiefLgAnteil_G; LiefLgAnteil_G)
                {
                    DecimalPlaces = 1 : 1;
                }
                column(PARTCaption_Control564; PARTCaption_Control564Lbl)
                {
                }
                column(BCaption_Control565; BCaption_Control565Lbl)
                {
                }
                column(SPCaption; SPCaptionLbl)
                {
                }
                column(ORDERCaption_Control568; ORDERCaption_Control568Lbl)
                {
                }
                column(Value_CostCaption_Control569; Value_CostCaption_Control569Lbl)
                {
                }
                column(Qty_Caption_Control570; Qty_Caption_Control570Lbl)
                {
                }
                column(RATE_OF_RETURNCaption; RATE_OF_RETURNCaptionLbl)
                {
                }
                column(Pr__I_Caption; Pr__I_CaptionLbl)
                {
                }
                column(RITCaption_Control575; RITCaption_Control575Lbl)
                {
                }
                column(Gross_ProfitCaption_Control577; Gross_ProfitCaption_Control577Lbl)
                {
                }
                column(GP_Caption_Control579; GP_Caption_Control579Lbl)
                {
                }
                column(INVENTORYCaption_Control582; INVENTORYCaption_Control582Lbl)
                {
                }
                column(oldCaption; oldCaptionLbl)
                {
                }
                column(M_Caption; M_CaptionLbl)
                {
                }
                column(Value_CostCaption_Control586; Value_CostCaption_Control586Lbl)
                {
                }
                column(Qty_Caption_Control588; Qty_Caption_Control588Lbl)
                {
                }
                column(SALECaption_Control590; SALECaption_Control590Lbl)
                {
                }
                column(oldCaption_Control592; oldCaption_Control592Lbl)
                {
                }
                column(SDCaption; SDCaptionLbl)
                {
                }
                column(M_Caption_Control595; M_Caption_Control595Lbl)
                {
                }
                column(APCaption_Control597; APCaption_Control597Lbl)
                {
                }
                column(Sale_incl_VAT_Caption; Sale_incl_VAT_CaptionLbl)
                {
                }
                column(Qty_Caption_Control602; Qty_Caption_Control602Lbl)
                {
                }
                column(PURCHASECaption_Control604; PURCHASECaption_Control604Lbl)
                {
                }
                column(M_Caption_Control605; M_Caption_Control605Lbl)
                {
                }
                column(PC_NetCaption; PC_NetCaptionLbl)
                {
                }
                column(Qty_Caption_Control609; Qty_Caption_Control609Lbl)
                {
                }
                column(ORDERCaption_Control57; ORDERCaption_Control57Lbl)
                {
                }
                column(RATE_OF_RETURNCaption_Control126; RATE_OF_RETURNCaption_Control126Lbl)
                {
                }
                column(Value_CostCaption_Control387; Value_CostCaption_Control387Lbl)
                {
                }
                column(Qty_Caption_Control388; Qty_Caption_Control388Lbl)
                {
                }
                column(RITCaption_Control389; RITCaption_Control389Lbl)
                {
                }
                column(Gross_ProfitCaption_Control394; Gross_ProfitCaption_Control394Lbl)
                {
                }
                column(GP_Caption_Control396; GP_Caption_Control396Lbl)
                {
                }
                column(INVENTORYCaption_Control398; INVENTORYCaption_Control398Lbl)
                {
                }
                column(M_Caption_Control399; M_Caption_Control399Lbl)
                {
                }
                column(Value_CostCaption_Control401; Value_CostCaption_Control401Lbl)
                {
                }
                column(Qty_Caption_Control403; Qty_Caption_Control403Lbl)
                {
                }
                column(SALECaption_Control405; SALECaption_Control405Lbl)
                {
                }
                column(M_Caption_Control406; M_Caption_Control406Lbl)
                {
                }
                column(APCaption_Control408; APCaption_Control408Lbl)
                {
                }
                column(Sale_incl_VAT_Caption_Control410; Sale_incl_VAT_Caption_Control410Lbl)
                {
                }
                column(Qty_Caption_Control413; Qty_Caption_Control413Lbl)
                {
                }
                column(PURCHASECaption_Control415; PURCHASECaption_Control415Lbl)
                {
                }
                column(M_Caption_Control416; M_Caption_Control416Lbl)
                {
                }
                column(PC_NetCaption_Control420; PC_NetCaption_Control420Lbl)
                {
                }
                column(Qty_Caption_Control422; Qty_Caption_Control422Lbl)
                {
                }
                column(oldCaption_Control427; oldCaption_Control427Lbl)
                {
                }
                column(oldCaption_Control430; oldCaption_Control430Lbl)
                {
                }
                column(Pr__I_Caption_Control93; Pr__I_Caption_Control93Lbl)
                {
                }
                column(SDCaption_Control418; SDCaption_Control418Lbl)
                {
                }
                column(PARTCaption_Control552; PARTCaption_Control552Lbl)
                {
                }
                column(SPCaption_Control553; SPCaption_Control553Lbl)
                {
                }
                column(BCaption_Control554; BCaption_Control554Lbl)
                {
                }
                column(Item_Category_Vendor_Item_Category_Code; "Item Category Code")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    if not Vendor_GT.Get("Vendor No.") then
                        Vendor_GT.Init();
                    FashStatistic_GT.SetFilter(VendorFT, "Vendor No.");
                    FashStatistic_GT.CalcFields("Sale Quantity", "Sale Value incl. VAT", "Sale Value (Cost)", "Sale Value Net",
                                                   "Inventory Quantity", "Purchase Quantity", "Inventory Value (Cost)",
                                                   "Purchase Value (Cost)", "Purchase Value Net",
                                                   "Outst. Qty. in Purch. Order", "Outst. Amount. in Purch. Order",
                                                   "Transfer Quantity", "Transfer Adjmt. Value (Cost)");

                    DurchschnPreis_G := 0;
                    if FashStatistic_GT."Sale Quantity" <> 0 then
                        DurchschnPreis_G := Round(FashStatistic_GT."Sale Value incl. VAT" / FashStatistic_GT."Sale Quantity", 1.0);
                    AbvkProz_G := 0;
                    if FashStatistic_GT."Inventory Quantity" + FashStatistic_GT."Sale Quantity" <> 0 then
                        AbvkProz_G := Round(FashStatistic_GT."Sale Quantity" /
                                       (FashStatistic_GT."Inventory Quantity" + FashStatistic_GT."Sale Quantity") * 100, 0.1);
                    RohErtrag_G := FashStatistic_GT."Sale Value incl. VAT" - FashStatistic_GT."Sale Value (Cost)";

                    if FashStatistic_GT."Sale Value incl. VAT" <> 0 then
                        ErzSpanne_G := (FashStatistic_GT."Sale Value incl. VAT" - FashStatistic_GT."Sale Value (Cost)") /
                                     FashStatistic_GT."Sale Value incl. VAT" * 100
                    else
                        Clear(ErzSpanne_G);

                    if (FashStatistic_GT."Sale Value incl. VAT") <> 0 then
                        ErzSpanneNetto_G := (FashStatistic_GT."Sale Value incl. VAT" - FashStatistic_GT."Sale Value (Cost)") /
                                          (FashStatistic_GT."Sale Value incl. VAT") * 100
                    else
                        Clear(ErzSpanneNetto_G);


                    // Berechnung der Werte AltWare NeuWare
                    if FashionSetup_GT."Current Season Of Evaluation" <> '' then begin
                        FashStatistic_GT.SetRange(SeasonFT);
                        FashStatistic_GT.CalcFields("Inventory Value (Cost)", "Sale Value incl. VAT");
                        LiefBestandGesMW_G := FashStatistic_GT."Inventory Value (Cost)";
                        LiefVKGesWareMW_G := FashStatistic_GT."Sale Value incl. VAT";
                        FashStatistic_GT.SetFilter(SeasonFT, FashionSetup_GT."Current Season Of Evaluation");
                        FashStatistic_GT.CalcFields("Inventory Value (Cost)", "Sale Value incl. VAT");
                        LiefBestandNeuMW_G := FashStatistic_GT."Inventory Value (Cost)";
                        LiefVKneuWareMW_G := FashStatistic_GT."Sale Value incl. VAT";

                        if LiefBestandGesMW_G <> 0 then
                            "LiefBestandAltMW_G%" := (LiefBestandGesMW_G - LiefBestandNeuMW_G) / LiefBestandGesMW_G * 100
                        else
                            "LiefBestandAltMW_G%" := 0;

                        if LiefVKGesWareMW_G <> 0 then
                            "LiefVKAltWareMW%_G" := (LiefVKGesWareMW_G - LiefVKneuWareMW_G) / (LiefVKGesWareMW_G) * 100
                        else
                            "LiefVKAltWareMW%_G" := 0;
                    end;

                    // neuer LUG
                    AnfDatum_G := CalcDate('<-30T>', EndDatum_G);

                    Clear(AnzahlPeriode_G);
                    Clear(DSBestPeriode_G);
                    Clear(WareneinsatzPeriode_G);
                    AccPeriod_GT.Reset();
                    AccPeriod_GT.SetRange("New Fiscal Year", true);
                    AccPeriod_GT."Starting Date" := WorkDate();
                    AccPeriod_GT.Find('=<');
                    AnfDatum_G := AccPeriod_GT."Starting Date";
                    AccPeriod_GT.Reset();
                    AccPeriod_GT.SetRange("Starting Date", AnfDatum_G, WorkDate());
                    AccPeriod_GT.Find('-');
                    repeat
                        AnzahlPeriode_G += 1;
                        AnfDatum_G := AccPeriod_GT."Starting Date";
                        EndDatum_G := CalcDate('<-1T>', CalcDate('<+1M>', AnfDatum_G));
                        FashStatistic_GT.SetFilter(DateFT, Format(AnfDatum_G));
                        FashStatistic_GT.CalcFields("Inventory Value (Cost)");
                        AnfBestand_G := FashStatistic_GT."Inventory Value (Cost)";
                        FashStatistic_GT.SetRange(DateFT, AnfDatum_G, EndDatum_G);
                        FashStatistic_GT.CalcFields("Sale Value (Cost)", "Inventory Value (Cost)");
                        DSBestPeriode_G[AnzahlPeriode_G] := (AnfBestand_G + FashStatistic_GT."Inventory Value (Cost)") / 2;
                        WareneinsatzPeriode_G[AnzahlPeriode_G] := FashStatistic_GT."Sale Value (Cost)";

                        if EndDatum_G > WorkDate() then                // Monat nicht voll, schätze Wareneinsatz im Ganzen Monat
                            WareneinsatzPeriode_G[AnzahlPeriode_G] := WareneinsatzPeriode_G[AnzahlPeriode_G] / (WorkDate() - AnfDatum_G + 1) * (EndDatum_G - AnfDatum_G + 1);

                    until (AccPeriod_GT.Next() = 0) or (AnzahlPeriode_G = 12);

                    Clear(GesBestPeriode_G);
                    Clear(GesWareneinsatzPeriode_G);
                    for Counter_G := 1 to 12 do begin                    // BildeGesamtsumme der aufgelaufenen Werte
                        GesBestPeriode_G := GesBestPeriode_G + DSBestPeriode_G[Counter_G];
                        GesWareneinsatzPeriode_G := GesWareneinsatzPeriode_G + WareneinsatzPeriode_G[Counter_G];
                    end;
                    GesBestPeriode_G := GesBestPeriode_G / AnzahlPeriode_G;                 // Berechne den Durchschnittbestand für alle Periode_Gn
                    GesWareneinsatzPeriode_G := GesWareneinsatzPeriode_G / AnzahlPeriode_G;
                    // Berechne den Durchschnittswareneinsatz für alle Periode_Gn

                    if (GesBestPeriode_G) <> 0 then
                        Lug_G := (GesWareneinsatzPeriode_G * 12) / GesBestPeriode_G
                    else
                        Lug_G := 0;

                    if (100 - ErzSpanne_G) <> 0 then
                        ErfolgsZiffer_G := Round((Round(ErzSpanne_G) * 100) / (100 - Round(ErzSpanne_G)) * Round(Lug_G), 1)
                    else
                        ErfolgsZiffer_G := 0;

                    // Anteil von Gesamt
                    LiefEKAnteil_G := 0;
                    LiefVKAnteil_G := 0;
                    LiefLgAnteil_G := 0;
                    LiefOrAnteil_G := 0;

                    FashStatistic_GT.SetRange(DateFT);
                    FashStatistic_GT.CalcFields("Sale Value incl. VAT");

                    if KumVKWert_G <> 0 then
                        LiefVKAnteil_G := Round(FashStatistic_GT."Sale Value incl. VAT" / KumVKWert_G * 100);

                    FashStatistic_GT.SetFilter(VendorFT, "Vendor No.");
                    FashStatistic_GT.SetFilter(SeasonFT, FashionSetup_GT."Current Season Of Evaluation");

                    FashStatistic_GT.CalcFields("Sale Quantity", "Sale Value incl. VAT", "Inventory Quantity", "Purchase Quantity",
                    "Purchase Value (Cost)", "Inventory Value (Cost)");
                end;

                trigger OnPreDataItem()
                begin
                    FashStatistic_GT.Reset();
                    FashStatistic_GT.SetRange(ItemCatFT, "Item Category".Code);

                    if Format(DatumsFilterEingabe_G) <> '' then
                        FashStatistic_GT.SetFilter(DateFT, Format(DatumsFilterEingabe_G));
                end;
            }

            trigger OnAfterGetRecord()
            begin
                KumVKMenge_G := 0;
                VKMenge_G := 0;
                KumVKWertNetto_G := 0;
                VKWertNetto_G := 0;
                KumVKWert_G := 0;
                VKWert_G := 0;
                KumGesVKWert_G := 0;
                GesVKWert_G := 0;
                KumEKMenge_G := 0;
                EKMenge_G := 0;
                KumEKWertBruttoVK_G := 0;
                EKWertBruttoVK_G := 0;
                KumEKWert_G := 0;
                EKWert_G := 0;
                KumGesEKWert_G := 0;
                GesEKWert_G := 0;
                KumREWert_G := 0;
                KumWGdurchPreis_G := 0;
                WGdurchPreis_G := 0;
                KumAbMenge_G := 0;
                AbMenge_G := 0;
                KumZuMenge_G := 0;
                ZuMenge_G := 0;
                KumVKAbwMenge_G := 0;
                VKAbwMenge_G := 0;
                KumVKAbwWert_G := 0;
                EKAbwWert_G := 0;
                KumEKAbwWert_G := 0;
                EKAbwWert_G := 0;
                KumREAbwWert_G := 0;
                REAbwWert_G := 0;
                KumEingSpanne_G := 0;
                EingSpanne_G := 0;
                KumErzSpanne_G := 0;
                ErzSpanne_G := 0;
                KumREAbwWert_G := 0;
                REAbwWert_G := 0;
                EKAnteilKum_G := 0;
                EKAnteil_G := 0;
                VKAnteilKum_G := 0;
                VKAnteil_G := 0;
                LgAnteil_G := 0;
                OrAnteil_G := 0;
                OrderRestMenge_G := 0;
                OrderRestBetrag_G := 0;
                GesOrderRestBetrag_G := 0;
                BestWertEK_G := 0;
                KumGesBestWertEK_G := 0;
                GesBestWertEK_G := 0;

                Lug_G := 0;
                AbvkProz_G := 0;
                DurchschnPreis_G := 0;
                RohErtrag_G := 0;
                OrdGes_G := 0;
                BestGes_G := 0;
                VKGesamt_G := 0;
                i_G := 0;
                Clear(Werte_G);

                FashStatistic_GT.Reset();
                FashStatistic_GT.SetFilter(ItemCatFT, Code);

                // Berechnung der Werte AltWare NeuWare
                if FashionSetup_GT."Current Season Of Evaluation" <> '' then begin
                    FashStatistic_GT.SetRange(SeasonFT);
                    FashStatistic_GT.CalcFields("Inventory Value (Cost)", "Sale Value incl. VAT");
                    BestandAltMW_G := FashStatistic_GT."Inventory Value (Cost)";
                    VKAltWareMW_G := FashStatistic_GT."Sale Value incl. VAT";

                    FashStatistic_GT.SetFilter(SeasonFT, FashionSetup_GT."Current Season Of Evaluation");
                    FashStatistic_GT.CalcFields("Inventory Value (Cost)", "Sale Value incl. VAT");
                    BestandNeuMW_G := FashStatistic_GT."Inventory Value (Cost)";
                    VKNeuWareMW_G := FashStatistic_GT."Sale Value incl. VAT";

                    BestandAltMW_G := BestandAltMW_G - BestandNeuMW_G;
                    VKAltWareMW_G := VKAltWareMW_G - VKNeuWareMW_G;

                    if BestandAltMW_G + BestandNeuMW_G <> 0 then
                        "BestandAltMW%_G" := BestandAltMW_G / (BestandAltMW_G + BestandNeuMW_G) * 100
                    else
                        "BestandAltMW%_G" := 0;
                    if VKAltWareMW_G + VKNeuWareMW_G <> 0 then
                        "VKAltWareMW%_G" := VKAltWareMW_G / (VKAltWareMW_G + VKNeuWareMW_G) * 100
                    else
                        "VKAltWareMW%_G" := 0;
                end;

                // neuer LUG
                Clear(AnzahlPeriode_G);
                Clear(DSBestPeriode_G);
                Clear(WareneinsatzPeriode_G);
                AccPeriod_GT.Reset();
                AccPeriod_GT.SetRange("New Fiscal Year", true);
                AccPeriod_GT."Starting Date" := WorkDate();
                AccPeriod_GT.Find('=<');
                AnfDatum_G := AccPeriod_GT."Starting Date";
                AccPeriod_GT.Reset();
                AccPeriod_GT.SetRange("Starting Date", AnfDatum_G, WorkDate());
                AccPeriod_GT.Find('-');
                FashStatistic_GT.SetRange(SeasonFT);
                AnzahlPeriode_G += 1;
                AnfDatum_G := AccPeriod_GT."Starting Date";
                EndDatum_G := CalcDate('<-1T>', CalcDate('<+1M>', AnfDatum_G));
                FashStatistic_GT.SetFilter(DateFT, Format(DatumsFilterEingabe_G));
                FashStatistic_GT.CalcFields("Inventory Value (Cost)");
                AnfBestand_G := FashStatistic_GT."Inventory Value (Cost)";
                FashStatistic_GT.CalcFields("Inventory Value (Cost)", "Sale Value (Cost)");
                DSBestPeriode_G[AnzahlPeriode_G] := (AnfBestand_G + FashStatistic_GT."Inventory Value (Cost)") / 2;
                WareneinsatzPeriode_G[AnzahlPeriode_G] := FashStatistic_GT."Sale Value (Cost)";   // Wareneinsatz
                if EndDatum_G > WorkDate() then          // Monat nicht voll, schätze Wareneinsatz im Ganzen Monat
                    WareneinsatzPeriode_G[AnzahlPeriode_G] := WareneinsatzPeriode_G[AnzahlPeriode_G] / (WorkDate() - AnfDatum_G + 1) * (EndDatum_G - AnfDatum_G + 1);

                Clear(GesBestPeriode_G);
                Clear(GesWareneinsatzPeriode_G);
                for Counter_G := 1 to 12 do begin       // BildeGesamtsumme der aufgelaufenen werte
                    GesBestPeriode_G := GesBestPeriode_G + DSBestPeriode_G[Counter_G];
                    GesWareneinsatzPeriode_G := GesWareneinsatzPeriode_G + WareneinsatzPeriode_G[Counter_G];
                end;
                GesBestPeriode_G := GesBestPeriode_G / AnzahlPeriode_G;           // Berechne den Durchschnittbestand für alle Perioden
                GesWareneinsatzPeriode_G := GesWareneinsatzPeriode_G / AnzahlPeriode_G; // Berechne den Durchschnittswareneinsatz für alle Perioden

                if (GesBestPeriode_G) <> 0 then
                    Lug_G := (GesWareneinsatzPeriode_G * 12) / GesBestPeriode_G
                else
                    Lug_G := 0;

                // kummulierte Mengen
                FashStatistic_GT.SetRange(DateFT);
                FashStatistic_GT.CalcFields(
                "Sale Quantity", "Sale Value (Cost)", "Sale Value Net", "Sale Value incl. VAT",
                "Purchase Quantity", "Purchase Value (Cost)", "Purchase Value Net",
                "Outst. Qty. in Purch. Order", "Outst. Amount. in Purch. Order",
                "Transfer Quantity", "Transfer Adjmt. Value (Cost)");

                KumVKMenge_G := FashStatistic_GT."Sale Quantity";
                KumVKWertNetto_G := FashStatistic_GT."Sale Value Net";
                KumVKWert_G := FashStatistic_GT."Sale Value incl. VAT";
                if KumVKMenge_G <> 0 then
                    KumWGdurchPreis_G := Round(KumVKWert_G / KumVKMenge_G, 1.0);
                KumEKMenge_G := FashStatistic_GT."Purchase Quantity" + FashStatistic_GT."Transfer Quantity";
                KumEKWert_G := FashStatistic_GT."Purchase Value (Cost)" + FashStatistic_GT."Transfer Adjmt. Value (Cost)";
                KumREWert_G := FashStatistic_GT."Sale Value incl. VAT" - FashStatistic_GT."Sale Value (Cost)";
                OrderRestMenge_G := FashStatistic_GT."Outst. Qty. in Purch. Order";
                OrderRestBetrag_G := FashStatistic_GT."Outst. Amount. in Purch. Order";

                if KumEKWertBruttoVK_G <> 0 then
                    KumEingSpanne_G := (KumEKWertBruttoVK_G - KumEKWert_G) / KumEKWertBruttoVK_G * 100
                else
                    KumEingSpanne_G := 0;

                if KumVKWert_G <> 0 then
                    KumErzSpanne_G := (KumVKWert_G - FashStatistic_GT."Sale Value (Cost)") / KumVKWert_G * 100
                else
                    KumErzSpanne_G := 0;

                if FashStatistic_GT."Sale Value (Cost)" <> 0 then
                    KumErzSpanneNetto_G := (KumVKWertNetto_G - FashStatistic_GT."Sale Value (Cost)")
                         / (KumVKWertNetto_G) * 100
                else
                    KumErzSpanneNetto_G := 0;

                if (100 - KumErzSpanne_G) <> 0 then
                    ErfolgsZiffer_G := Round((Round(KumErzSpanne_G) * 100) / (100 - Round(KumErzSpanne_G)) * Round(Lug_G), 1)
                else
                    ErfolgsZiffer_G := 0;

                FashStatistic_GT.CalcFields(
                "Sale Quantity", "Sale Value (Cost)", "Sale Value Net", "Sale Value incl. VAT",
                "Purchase Quantity", "Purchase Value (Cost)", "Purchase Value Net",
                "Inventory Quantity", "Inventory Value (Cost)", "Transfer Quantity", "Transfer Adjmt. Value (Cost)");

                BestMenge_G := FashStatistic_GT."Inventory Quantity";
                BestWertEK_G := FashStatistic_GT."Inventory Value (Cost)";


                // aktueller Monat
                FashStatistic_GT.SetFilter(DateFT, Format(DatumsFilterEingabe_G));
                FashStatistic_GT.CalcFields("Sale Quantity", "Sale Value (Cost)", "Sale Value Net", "Sale Value incl. VAT",
                                               "Purchase Quantity", "Purchase Value (Cost)", "Purchase Value Net",
                                               "Inventory Quantity", "Inventory Value (Cost)", "Transfer Quantity", "Transfer Adjmt. Value (Cost)");
                VKMenge_G := FashStatistic_GT."Sale Quantity";
                VKWertNetto_G := FashStatistic_GT."Sale Value Net";
                VKWert_G := FashStatistic_GT."Sale Value incl. VAT";
                if VKMenge_G <> 0 then
                    WGdurchPreis_G := Round(VKWert_G / VKMenge_G, 1.0);
                EKMenge_G := FashStatistic_GT."Purchase Quantity" + FashStatistic_GT."Transfer Quantity";
                EKWert_G := FashStatistic_GT."Purchase Value (Cost)" + FashStatistic_GT."Transfer Adjmt. Value (Cost)";
                RohErtrag_G := FashStatistic_GT."Sale Value incl. VAT" - FashStatistic_GT."Sale Value (Cost)";


                if VKWert_G <> 0 then
                    ErzSpanne_G := (VKWert_G - FashStatistic_GT."Sale Value (Cost)") / VKWert_G * 100
                else
                    ErzSpanne_G := 0;

                if (VKWertNetto_G) > 0 then
                    ErzSpanneNetto_G := (VKWertNetto_G - FashStatistic_GT."Sale Value (Cost)") / (VKWertNetto_G) * 100
                else
                    ErzSpanneNetto_G := 0;

                if EKWertBruttoVK_G <> 0 then
                    EingSpanne_G := (EKWertBruttoVK_G - EKWert_G) / EKWertBruttoVK_G * 100
                else
                    EingSpanne_G := 0;

                // Gesamtzahlen Unternehmen..
                EKAnteil_G := 0;
                EKAnteilKum_G := 0;
                VKAnteil_G := 0;
                VKAnteilKum_G := 0;
                LgAnteil_G := 0;
                OrAnteil_G := 0;

                if GesEKWert_G <> 0 then
                    EKAnteil_G := Round(EKWert_G / GesEKWert_G * 100);
                if KumGesEKWert_G <> 0 then
                    EKAnteilKum_G := Round(KumEKWert_G / KumGesEKWert_G * 100);

                if GesVKWert_G <> 0 then
                    VKAnteil_G := Round(VKWert_G / GesVKWert_G * 100);
                if KumGesVKWert_G <> 0 then
                    VKAnteilKum_G := Round(KumVKWert_G / KumGesVKWert_G * 100);

                if GesBestWertEK_G <> 0 then
                    LgAnteil_G := Round(BestWertEK_G / GesBestWertEK_G * 100);

                if GesOrderRestBetrag_G <> 0 then
                    OrAnteil_G := Round(OrderRestBetrag_G / GesBestWertEK_G * 100);
                // ..Gesamtzahlen


                // blende leere Warengruppen aus
                if (EKMenge_G = 0) and (KumEKMenge_G = 0) and (VKMenge_G = 0) and (KumVKMenge_G = 0) and (BestMenge_G = 0) and (OrderRestMenge_G =
                0) then
                    CurrReport.Skip();
            end;

            trigger OnPreDataItem()
            begin
                CompanyInfo_GT.Get();
                ;
                CompName_G := CompanyInfo_GT.Name;
                MaxAnzGroessenProZeile_G := 39;
                vonDatum_G := CalcDate('<-LM>', WorkDate());
                bisDatum_G := WorkDate();

                DatumText_G := Format(vonDatum_G, 0, '<Month Text> <Year4>');

                // 1. Gesamtzahlen Unternehmen zur Berechnung des Anteil der Warengruppe am Unternehmen
                // 1.1. Kumuliert
                FashStatistic_GT.Reset();
                FashStatistic_GT.Get();

                // Filter Datumsbereich und ggf. Saison
                if Format(DatumsFilterEingabe_G) <> '' then
                    FashStatistic_GT.SetFilter(DateFT, Format(DatumsFilterEingabe_G));
                if SaisonFilterEingabe_G <> '' then
                    FashStatistic_GT.SetRange(FashStatistic_GT.SeasonFT, SaisonFilterEingabe_G);

                FashStatistic_GT.CalcFields("Purchase Value Net", "Sale Value incl. VAT", "Inventory Value (Cost)");

                KumGesBestWertEK_G := FashStatistic_GT."Inventory Value (Cost)";
                KumGesEKWert_G := FashStatistic_GT."Purchase Value Net";
                KumGesVKWert_G := FashStatistic_GT."Sale Value incl. VAT";

                // 1.2 Monat
                FashStatistic_GT.SetRange(DateFT, vonDatum_G, bisDatum_G);
                FashStatistic_GT.CalcFields("Purchase Value Net", "Sale Value incl. VAT", "Inventory Value (Cost)", "Outst. Amount. in Purch. Order");

                GesBestWertEK_G := FashStatistic_GT."Inventory Value (Cost)";
                GesEKWert_G := FashStatistic_GT."Purchase Value Net";
                GesVKWert_G := FashStatistic_GT."Sale Value incl. VAT";
                GesOrderRestBetrag_G := FashStatistic_GT."Outst. Amount. in Purch. Order";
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
                    field("Datums Filter Eingabe"; DatumsFilterEingabe_G)
                    {
                        Caption = 'Date Filter';
                    }
                    field("Saison Filter Eingabe"; SaisonFilterEingabe_G)
                    {
                        ShowCaption = false;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Season_LT: Record Season;
                        begin
                            Season_LT.Reset();
                            if Page.RunModal(0, Season_LT) = Action::LookupOK then
                                SaisonFilterEingabe_G := Season_LT.Code;
                        end;

                        trigger OnValidate()
                        var
                            Season_LT: Record Season;
                        begin
                            if SaisonFilterEingabe_G <> '' then
                                Season_LT.Get(SaisonFilterEingabe_G);
                        end;
                    }
                    field("Kum. Werte In Groessen"; KumWerteInGroessen_G)
                    {
                        Caption = 'Inventory in Size Matrix';
                    }
                    field("kumuliert Ab"; kumuliertAb_G)
                    {
                        Caption = 'accumulated from Startdate';
                        Visible = false;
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
    }

    trigger OnInitReport()
    begin
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Current Season Of Evaluation");
        Season_GT.Get(FashionSetup_GT."Current Season Of Evaluation");
        Season_GT.TestField("Starting Date");
        Season_GT.TestField("End Date");
        DatumsFilterEingabe_G := Format(Season_GT."Starting Date") + '..' + Format(Season_GT."End Date");
        SaisonFilterEingabe_G := Season_GT.Code;
    end;

    var
        CompanyInfo_GT: Record "Company Information";
        Vendor_GT: Record Vendor;
        AccPeriod_GT: Record "Accounting Period";
        FashionSetup_GT: Record "Fashion Setup";
        FashStatistic_GT: Record "Fashion Statistic";
        Season_GT: Record Season;
        SizesAssi_GT: Record "Sizes Assigned";
        ItemCategorySize_GT: Record "Item Category Size Run";
        CompName_G: Text[30];
        Counter_G: Integer;
        GesBestPeriode_G: Decimal;
        GesWareneinsatzPeriode_G: Decimal;
        DSBestPeriode_G: array[12] of Decimal;
        WareneinsatzPeriode_G: array[12] of Decimal;
        AnzahlPeriode_G: Integer;
        DatumsFilterEingabe_G: Text[30];
        SaisonFilterEingabe_G: Text[30];
        KumWerteInGroessen_G: Boolean;
        AnfDatum_G: Date;
        EndDatum_G: Date;
        AnfBestand_G: Decimal;
        BestandAltMW_G: Decimal;
        BestandNeuMW_G: Decimal;
        "BestandAltMW%_G": Decimal;
        VKAltWareMW_G: Decimal;
        VKNeuWareMW_G: Decimal;
        "VKAltWareMW%_G": Decimal;
        LiefBestandNeuMW_G: Decimal;
        LiefBestandGesMW_G: Decimal;
        "LiefBestandAltMW_G%": Decimal;
        LiefVKneuWareMW_G: Decimal;
        LiefVKGesWareMW_G: Decimal;
        "LiefVKAltWareMW%_G": Decimal;
        OrderRestMenge_G: Decimal;
        OrderRestBetrag_G: Decimal;
        BestMenge_G: Decimal;
        BestWertEK_G: Decimal;
        vonDatum_G: Date;
        bisDatum_G: Date;
        KumWGdurchPreis_G: Decimal;
        WGdurchPreis_G: Integer;
        KumREWert_G: Decimal;
        KumVKMenge_G: Decimal;
        KumAbMenge_G: Decimal;
        KumZuMenge_G: Decimal;
        KumVKWert_G: Decimal;
        KumVKWertNetto_G: Decimal;
        KumEKWert_G: Decimal;
        KumEKWertBruttoVK_G: Decimal;
        KumEKMenge_G: Decimal;
        KumVKAbwMenge_G: Decimal;
        KumVKAbwWert_G: Decimal;
        KumEKAbwWert_G: Decimal;
        KumREAbwWert_G: Decimal;
        KumEingSpanne_G: Decimal;
        KumErzSpanne_G: Decimal;
        KumErzSpanneNetto_G: Decimal;
        KumBestSpanne_G: Decimal;
        VKMenge_G: Decimal;
        AbMenge_G: Decimal;
        ZuMenge_G: Decimal;
        VKWert_G: Decimal;
        VKWertNetto_G: Decimal;
        EKWert_G: Decimal;
        EKWertBruttoVK_G: Decimal;
        EKMenge_G: Decimal;
        VKAbwMenge_G: Decimal;
        EKAbwWert_G: Decimal;
        REAbwWert_G: Decimal;
        DatumText_G: Text[30];
        ErzSpanne_G: Decimal;
        ErzSpanneNetto_G: Decimal;
        EingSpanne_G: Decimal;
        BestSpanne_G: Decimal;
        Lug_G: Decimal;
        ErfolgsZiffer_G: Decimal;
        Window_G: Dialog;
        AbvkProz_G: Decimal;
        DurchschnPreis_G: Decimal;
        RohErtrag_G: Decimal;
        OrdGes_G: Decimal;
        BestGes_G: Decimal;
        VKGesamt_G: Decimal;
        i_G: Integer;
        Size_G: array[250, 2] of Code[10];
        Werte_G: array[250, 7] of Decimal;
        AnzahlGroessen_G: Integer;
        AnzahlSchleifen_G: Decimal;
        n_G: Integer;
        MaxAnzGroessenProZeile_G: Integer;
        DruckVKGesamt_G: Decimal;
        DruckBestGes_G: Decimal;
        DruckOrdGes_G: Decimal;
        DruckGesamt_G: Text[6];
        EKAnteil_G: Decimal;
        EKAnteilKum_G: Decimal;
        VKAnteil_G: Decimal;
        VKAnteilKum_G: Decimal;
        LgAnteil_G: Decimal;
        OrAnteil_G: Decimal;
        GesBestWertEK_G: Decimal;
        GesEKWert_G: Decimal;
        GesVKWert_G: Decimal;
        GesOrderRestBetrag_G: Decimal;
        KumGesBestWertEK_G: Decimal;
        KumGesEKWert_G: Decimal;
        KumGesVKWert_G: Decimal;
        LiefEKAnteil_G: Decimal;
        LiefVKAnteil_G: Decimal;
        LiefLgAnteil_G: Decimal;
        LiefOrAnteil_G: Decimal;
        kumuliertAb_G: Date;
        Management_InformationCaptionLbl: Label 'Management Information';
        Indicators_refered_to_Item_Categories_with_particle_size_distribution_and_the_best_vendor_CaptionLbl: Label 'Indicators refered to Item Categories with particle size distribution and the best vendor.';
        Example_EvaluationCaptionLbl: Label 'Example Evaluation';
        BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl: Label 'BEDAV Microsoft Dynamics NAV Fashion';
        Management_InformationCaption_Control1Lbl: Label 'Management Information';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Values_in_Size_Matrix__within_DatefilterCaptionLbl: Label 'Values in Size Matrix: within Datefilter';
        Values_in_Size_Matrix__up_to_dateCaptionLbl: Label 'Values in Size Matrix: up-to-date';
        Qty_CaptionLbl: Label 'Qty.';
        SALECaptionLbl: Label 'SALE';
        Qty_Caption_Control46Lbl: Label 'Qty.';
        Sale_ValueCaptionLbl: Label 'Sale Value';
        PURCHASECaptionLbl: Label 'PURCHASE';
        Qty_Caption_Control52Lbl: Label 'Qty.';
        Value_CostCaptionLbl: Label 'Value Cost';
        INVENTORYCaptionLbl: Label 'INVENTORY';
        Qty_Caption_Control63Lbl: Label 'Qty.';
        Value_CostCaption_Control65Lbl: Label 'Value Cost';
        RATE_OF_RETURN__net_CaptionLbl: Label 'RATE OF RETURN (net)';
        GP_CaptionLbl: Label 'GP%';
        Gross_ProfitCaptionLbl: Label 'Gross Profit';
        Sale_ValueCaption_Control69Lbl: Label 'Sale Value';
        ORDERCaptionLbl: Label 'ORDER';
        Value_CostCaption_Control122Lbl: Label 'Value Cost';
        total__up_to_date__CaptionLbl: Label 'total (up-to-date):';
        APCaptionLbl: Label 'AP';
        RITCaptionLbl: Label 'RIT';
        MarginCaptionLbl: Label 'Margin';
        MarginCaption_Control59Lbl: Label 'Margin';
        MarginCaption_Control64Lbl: Label 'Margin';
        CostCaptionLbl: Label 'Cost';
        SaleCaption_Control535Lbl: Label 'Sale';
        BCaptionLbl: Label 'B';
        PARTCaptionLbl: Label '%-PART';
        within_Datefilter_CaptionLbl: Label 'within Datefilter:';
        Leftover_MerchandiseCaptionLbl: Label 'Leftover Merchandise';
        Inv__PC_oldCaptionLbl: Label 'Inv. PC old';
        Inv__PC_newCaptionLbl: Label 'Inv. PC new';
        Inv__PC_oldCaption_Control104Lbl: Label '% Inv. PC old';
        Sale_incl__VAT_oldCaptionLbl: Label '% Sale incl. VAT old';
        Sale_incl__VAT_oldCaption_Control106Lbl: Label 'Sale incl. VAT old';
        Sale_incl__VAT_newCaptionLbl: Label 'Sale incl. VAT new';
        InventoryCaption_Control101Lbl: Label 'Inventory';
        SaleCaption_Control108Lbl: Label 'Sale';
        SaleCaption_Control521Lbl: Label 'Sale';
        Inv_CaptionLbl: Label 'Inv.';
        OrderCaption_Control523Lbl: Label 'Order';
        Ord_CaptionLbl: Label '%Ord.';
        Inv_Caption_Control525Lbl: Label '%Inv.';
        SaleCaption_Control526Lbl: Label '%Sale';
        SizeCaptionLbl: Label 'Size';
        PARTCaption_Control564Lbl: Label '%-PART';
        BCaption_Control565Lbl: Label 'B';
        SPCaptionLbl: Label 'SP';
        ORDERCaption_Control568Lbl: Label 'ORDER';
        Value_CostCaption_Control569Lbl: Label 'Value Cost';
        Qty_Caption_Control570Lbl: Label 'Qty.';
        RATE_OF_RETURNCaptionLbl: Label 'RATE OF RETURN';
        Pr__I_CaptionLbl: Label 'Pr. I.';
        RITCaption_Control575Lbl: Label 'RIT';
        Gross_ProfitCaption_Control577Lbl: Label 'Gross Profit';
        GP_Caption_Control579Lbl: Label 'GP%';
        INVENTORYCaption_Control582Lbl: Label 'INVENTORY';
        oldCaptionLbl: Label '%old';
        M_CaptionLbl: Label 'M%';
        Value_CostCaption_Control586Lbl: Label 'Value Cost';
        Qty_Caption_Control588Lbl: Label 'Qty.';
        SALECaption_Control590Lbl: Label 'SALE';
        oldCaption_Control592Lbl: Label '%old';
        SDCaptionLbl: Label '%SD';
        M_Caption_Control595Lbl: Label 'M%';
        APCaption_Control597Lbl: Label 'AP';
        Sale_incl_VAT_CaptionLbl: Label 'Sale incl VAT.';
        Qty_Caption_Control602Lbl: Label 'Qty.';
        PURCHASECaption_Control604Lbl: Label 'PURCHASE';
        M_Caption_Control605Lbl: Label 'M%';
        PC_NetCaptionLbl: Label 'PC Net';
        Qty_Caption_Control609Lbl: Label 'Qty.';
        ORDERCaption_Control57Lbl: Label 'ORDER';
        RATE_OF_RETURNCaption_Control126Lbl: Label 'RATE OF RETURN';
        Value_CostCaption_Control387Lbl: Label 'Value Cost';
        Qty_Caption_Control388Lbl: Label 'Qty.';
        RITCaption_Control389Lbl: Label 'RIT';
        Gross_ProfitCaption_Control394Lbl: Label 'Gross Profit';
        GP_Caption_Control396Lbl: Label 'GP%';
        INVENTORYCaption_Control398Lbl: Label 'INVENTORY';
        M_Caption_Control399Lbl: Label 'M%';
        Value_CostCaption_Control401Lbl: Label 'Value Cost';
        Qty_Caption_Control403Lbl: Label 'Qty.';
        SALECaption_Control405Lbl: Label 'SALE';
        M_Caption_Control406Lbl: Label 'M%';
        APCaption_Control408Lbl: Label 'AP';
        Sale_incl_VAT_Caption_Control410Lbl: Label 'Sale incl VAT.';
        Qty_Caption_Control413Lbl: Label 'Qty.';
        PURCHASECaption_Control415Lbl: Label 'PURCHASE';
        M_Caption_Control416Lbl: Label 'M%';
        PC_NetCaption_Control420Lbl: Label 'PC Net';
        Qty_Caption_Control422Lbl: Label 'Qty.';
        oldCaption_Control427Lbl: Label '%old';
        oldCaption_Control430Lbl: Label '%old';
        Pr__I_Caption_Control93Lbl: Label 'Pr. I.';
        SDCaption_Control418Lbl: Label '%SD';
        PARTCaption_Control552Lbl: Label '%-PART';
        SPCaption_Control553Lbl: Label 'SP';
        BCaption_Control554Lbl: Label 'B';
}

