report 5079367 "Location Invent Sale with Res"
{
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/LocationInventSalewithRes.rdlc';
    Caption = 'Location Inventory and Sale with Res';

    dataset
    {
        dataitem(Location; Location)
        {
            DataItemTableView = SORTING(Sequence) WHERE(Sequence = FILTER(< 99), "Use As In-Transit" = CONST(false), Active = CONST(true));
            column(FORMAT_TODAY_0_4_; Format(Today(), 0, 4))
            {
            }
            column(CompName_G; CompName_G)
            {
            }
            column(USERID; UserId())
            {
            }
            column(TIME; Time())
            {
            }
            column(ZusText_G; ZusText_G)
            {
            }
            column(CurrencyText_G; CurrencyText_G)
            {
            }
            column(bis___FORMAT_Heute_G_; 'bis ' + Format(Heute_G))
            {
            }
            column(Verkauf___FORMAT_Heute_G_0___month_text___Year___; 'Verkauf ' + Format(Heute_G, 0, '<month text>/<Year>'))
            {
            }
            column(Verkauf___FORMAT_Heute_G_; 'Verkauf ' + Format(Heute_G))
            {
            }
            column(Bestand___FORMAT_Heute_G_; 'Bestand ' + Format(Heute_G))
            {
            }
            column(Verkauf___FORMAT_Heute_G_0___Year4___; 'Verkauf ' + Format(Heute_G, 0, '<Year4>'))
            {
            }
            column(bis___FORMAT_Heute_G__Control53; 'bis ' + Format(Heute_G))
            {
            }
            column(Location_Code; Code)
            {
            }
            column(BestandMenge_G; BestandMenge_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ROUND_BestandWertEK_G_CurrFactor_G_Rounding_G_; Round(BestandWertEK_G * CurrFactor_G, Rounding_G))
            {
                AutoFormatExpression = CurrCode_G;
                AutoFormatType = 1;
            }
            column(VerkaufMengeTag_G; VerkaufMengeTag_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ROUND_VerkaufWertBruttoTag_G_CurrFactor_G_Rounding_G_; Round(VerkaufWertBruttoTag_G * CurrFactor_G, Rounding_G))
            {
                AutoFormatExpression = CurrCode_G;
                AutoFormatType = 1;
            }
            column(ROUND_VerkaufWertBruttoMonat_G_CurrFactor_G_Rounding_G_; Round(VerkaufWertBruttoMonat_G * CurrFactor_G, Rounding_G))
            {
                AutoFormatExpression = CurrCode_G;
                AutoFormatType = 1;
            }
            column(VerkaufMengeMonat_G; VerkaufMengeMonat_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ROUND_VerkaufWertBruttoJahr_G_CurrFactor_G_Rounding_G_; Round(VerkaufWertBruttoJahr_G * CurrFactor_G, Rounding_G))
            {
                AutoFormatExpression = CurrCode_G;
                AutoFormatType = 1;
            }
            column(VerkaufMengeJahr_G; VerkaufMengeJahr_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(RohertragTag_G; RohertragTag_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(RohertragJahr_G; RohertragJahr_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(RohertragMonat_G; RohertragMonat_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(RohertragJahr2_G; RohertragJahr2_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(ROUND_VerkaufWertBruttoJahr2_G_CurrFactor_G_Rounding_G_; Round(VerkaufWertBruttoJahr2_G * CurrFactor_G, Rounding_G))
            {
                AutoFormatExpression = CurrCode_G;
                AutoFormatType = 1;
            }
            column(VerkaufMengeJahr2_G; VerkaufMengeJahr2_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(RohertragMonat2_G; RohertragMonat2_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(ROUND_VerkaufWertBruttoMonat2_G_CurrFactor_G_Rounding_G_; Round(VerkaufWertBruttoMonat2_G * CurrFactor_G, Rounding_G))
            {
                AutoFormatExpression = CurrCode_G;
                AutoFormatType = 1;
            }
            column(VerkaufMengeMonat2_G; VerkaufMengeMonat2_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(RohertragTag2_G; RohertragTag2_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(ROUND_VerkaufWertBruttoTag2_G_CurrFactor_G_Rounding_G_; Round(VerkaufWertBruttoTag2_G * CurrFactor_G, Rounding_G))
            {
                AutoFormatExpression = CurrCode_G;
                AutoFormatType = 1;
            }
            column(VerkaufMengeTag2_G; VerkaufMengeTag2_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ROUND_BestandWertEK2_G_CurrFactor_G_Rounding_G_; Round(BestandWertEK2_G * CurrFactor_G, Rounding_G))
            {
                AutoFormatExpression = CurrCode_G;
                AutoFormatType = 1;
            }
            column(BestandMenge2_G; BestandMenge2_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(Location_Code_Control89; Code)
            {
            }
            column(VerkaufMengeTag_G_Control25; VerkaufMengeTag_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ROUND_BestandWertEK_G_CurrFactor_G_Rounding_G__Control26; Round(BestandWertEK_G * CurrFactor_G, Rounding_G))
            {
                AutoFormatExpression = CurrCode_G;
                AutoFormatType = 1;
            }
            column(BestandMenge_G_Control27; BestandMenge_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ROUND_VerkaufWertBruttoTag_G_CurrFactor_G_Rounding_G__Control35; Round(VerkaufWertBruttoTag_G * CurrFactor_G, Rounding_G))
            {
                AutoFormatExpression = CurrCode_G;
                AutoFormatType = 1;
            }
            column(ROUND_VerkaufWertBruttoMonat_G_CurrFactor_G_Rounding_G__Control17; Round(VerkaufWertBruttoMonat_G * CurrFactor_G, Rounding_G))
            {
                AutoFormatExpression = CurrCode_G;
                AutoFormatType = 1;
            }
            column(VerkaufMengeMonat_G_Control19; VerkaufMengeMonat_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ROUND_VerkaufWertBruttoJahr_G_CurrFactor_G_Rounding_G__Control48; Round(VerkaufWertBruttoJahr_G * CurrFactor_G, Rounding_G))
            {
                AutoFormatExpression = CurrCode_G;
                AutoFormatType = 1;
            }
            column(VerkaufMengeJahr_G_Control52; VerkaufMengeJahr_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(RohertragTag_G_Control61; RohertragTag_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(RohertragMonat_G_Control62; RohertragMonat_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(RohertragJahr_G_Control63; RohertragJahr_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(RohertragJahr2_G_Control111; RohertragJahr2_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(ROUND_VerkaufWertBruttoJahr2_G_CurrFactor_G_Rounding_G__Control112; Round(VerkaufWertBruttoJahr2_G * CurrFactor_G, Rounding_G))
            {
                AutoFormatExpression = CurrCode_G;
                AutoFormatType = 1;
            }
            column(VerkaufMengeJahr2_G_Control113; VerkaufMengeJahr2_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(RohertragMonat2_G_Control114; RohertragMonat2_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(ROUND_VerkaufWertBruttoMonat2_G_CurrFactor_G_Rounding_G__Control116; Round(VerkaufWertBruttoMonat2_G * CurrFactor_G, Rounding_G))
            {
                AutoFormatExpression = CurrCode_G;
                AutoFormatType = 1;
            }
            column(VerkaufMengeMonat2_G_Control117; VerkaufMengeMonat2_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(RohertragTag2_G_Control118; RohertragTag2_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(ROUND_VerkaufWertBruttoTag2_G_CurrFactor_G_Rounding_G__Control120; Round(VerkaufWertBruttoTag2_G * CurrFactor_G, Rounding_G))
            {
                AutoFormatExpression = CurrCode_G;
                AutoFormatType = 1;
            }
            column(VerkaufMengeTag2_G_Control121; VerkaufMengeTag2_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ROUND_BestandWertEK2_G_CurrFactor_G_Rounding_G__Control123; Round(BestandWertEK2_G * CurrFactor_G, Rounding_G))
            {
                AutoFormatExpression = CurrCode_G;
                AutoFormatType = 1;
            }
            column(BestandMenge2_G_Control124; BestandMenge2_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(Location_Inventory_and_SalesCaption; Location_Inventory_and_SalesCaptionLbl)
            {
            }
            column(Display_the_inventory_and_sales_of_the_location_per_dayCaption; Display_the_inventory_and_sales_of_the_location_per_dayCaptionLbl)
            {
            }
            column(Example_EvaluationCaption; Example_EvaluationCaptionLbl)
            {
            }
            column(BEDAV_Microsoft_Dynamics_NAV_FashionCaption; BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl)
            {
            }
            column(and_accumulated_to_month_and_year_Caption; and_accumulated_to_month_and_year_CaptionLbl)
            {
            }
            column(List_can_be_printed_with_or_without_resources_Caption; List_can_be_printed_with_or_without_resources_CaptionLbl)
            {
            }
            column(Location_Inventory_and_SalesCaption_Control1; Location_Inventory_and_SalesCaption_Control1Lbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(QuantityCaption; QuantityCaptionLbl)
            {
            }
            column(Ma_Caption; Ma_CaptionLbl)
            {
            }
            column(Gross_SalesCaption; Gross_SalesCaptionLbl)
            {
            }
            column(Gross_SalesCaption_Control36; Gross_SalesCaption_Control36Lbl)
            {
            }
            column(Ma_Caption_Control58; Ma_Caption_Control58Lbl)
            {
            }
            column(LocationCaption; LocationCaptionLbl)
            {
            }
            column(QuantityCaption_Control30; QuantityCaption_Control30Lbl)
            {
            }
            column(Purchase_CostCaption; Purchase_CostCaptionLbl)
            {
            }
            column(QuantityCaption_Control33; QuantityCaption_Control33Lbl)
            {
            }
            column(QuantityCaption_Control49; QuantityCaption_Control49Lbl)
            {
            }
            column(Gross_SalesCaption_Control21; Gross_SalesCaption_Control21Lbl)
            {
            }
            column(Ma_Caption_Control59; Ma_Caption_Control59Lbl)
            {
            }

            trigger OnAfterGetRecord()
            var
                FashionStatistic_LT: Record "Fashion Statistic";
            begin
                FashionStatistic_LT.Reset();
                FashionStatistic_LT.Get();
                FashionStatistic_LT.SetFilter(LocFT, Code);
                FashionStatistic_LT.SetFilter(DateFT, Format(Heute_G));

                FashionStatistic_LT.CalcFields(
                  "Inventory Quantity",
                  "Inventory Value (Cost)",
                  "Sale Quantity",
                  "Sale Value incl. VAT",
                  "Sales Discount Amount",
                  "Sale Res. (Quantity)",
                  "Sale Res. Net (LCY)",
                  "Sale Res. (LCY)",
                  "Sale Value Net",
                  "Sale Value (Cost)");

                if not OnlyRessources_G then begin
                    BestandMenge_G := FashionStatistic_LT."Inventory Quantity";
                    BestandWertEK_G := FashionStatistic_LT."Inventory Value (Cost)";
                    VerkaufWertLagRegulTag_G := FashionStatistic_LT."Sale Value (Cost)";
                end;
                if not OnlyRessources_G then begin
                    if inclLeistung_G then begin
                        VerkaufMengeTag_G := FashionStatistic_LT."Inventory Quantity" + FashionStatistic_LT."Sale Res. (Quantity)";
                        VerkaufWertNettoTag_G := FashionStatistic_LT."Sale Value Net" + FashionStatistic_LT."Sale Res. Net (LCY)";
                        VerkaufWertBruttoTag_G := FashionStatistic_LT."Sale Value incl. VAT" + FashionStatistic_LT."Sale Res. (LCY)";
                    end else begin
                        VerkaufMengeTag_G := FashionStatistic_LT."Sale Quantity";
                        VerkaufWertNettoTag_G := FashionStatistic_LT."Sale Value Net";
                        VerkaufWertBruttoTag_G := FashionStatistic_LT."Sale Value incl. VAT";
                    end;
                end else begin
                    VerkaufMengeTag_G := FashionStatistic_LT."Sale Res. (Quantity)";
                    VerkaufWertNettoTag_G := FashionStatistic_LT."Sale Res. Net (LCY)";
                    VerkaufWertBruttoTag_G := FashionStatistic_LT."Sale Res. (LCY)";
                end;

                RohertragTag_G := 0;
                if VerkaufWertNettoTag_G <> 0 then
                    if VerkaufWertBruttoTag_G = 0 then
                        RohertragTag_G := 0
                    else
                        RohertragTag_G := Round((VerkaufWertBruttoTag_G - VerkaufWertLagRegulTag_G) * 100 / VerkaufWertBruttoTag_G, 0.1);

                FashionStatistic_LT.SetFilter(DateFT, Format(ErsterTagDesMonats_G) + '..' + Format(LetzterTagDesMonats_G));
                FashionStatistic_LT.CalcFields(
                  "Inventory Quantity",
                  "Inventory Value (Cost)",
                  "Sale Quantity",
                  "Sale Value incl. VAT",
                  "Sale Value Net",
                  "Sale Value (Cost)");

                if not OnlyRessources_G then
                    VerkaufWertLagRegulMonat_G := FashionStatistic_LT."Sale Value (Cost)";

                if not OnlyRessources_G then begin
                    if inclLeistung_G then begin
                        VerkaufMengeMonat_G := FashionStatistic_LT."Sale Quantity" + FashionStatistic_LT."Sale Res. (Quantity)";
                        VerkaufWertNettoMonat_G := FashionStatistic_LT."Sale Value Net" + FashionStatistic_LT."Sale Res. Net (LCY)";
                        VerkaufWertBruttoMonat_G := FashionStatistic_LT."Sale Value incl. VAT" + FashionStatistic_LT."Sale Res. (LCY)";
                    end else begin
                        VerkaufMengeMonat_G := FashionStatistic_LT."Sale Quantity";
                        VerkaufWertNettoMonat_G := FashionStatistic_LT."Sale Value Net";
                        VerkaufWertBruttoMonat_G := FashionStatistic_LT."Sale Value incl. VAT";
                    end;
                end else begin
                    VerkaufMengeMonat_G := FashionStatistic_LT."Sale Res. (Quantity)";
                    VerkaufWertNettoMonat_G := FashionStatistic_LT."Sale Res. Net (LCY)";
                    VerkaufWertBruttoMonat_G := FashionStatistic_LT."Sale Res. (LCY)";
                end;

                RohertragMonat_G := 0;
                if VerkaufWertNettoMonat_G <> 0 then
                    if VerkaufWertBruttoMonat_G = 0 then
                        RohertragMonat_G := 0
                    else
                        RohertragMonat_G := Round((VerkaufWertBruttoMonat_G - VerkaufWertLagRegulMonat_G) * 100 / VerkaufWertBruttoMonat_G, 0.1);

                FashionStatistic_LT.SetFilter(DateFT, Format(ErsterTagDesJahres_G) + '..' + Format(LetzterTagDesJahres_G));
                FashionStatistic_LT.CalcFields(
                 "Inventory Quantity",
                 "Inventory Value (Cost)",
                 "Sale Quantity",
                 "Sale Value incl. VAT",
                 "Sale Value Net", "Sale Value (Cost)");
                if not OnlyRessources_G then
                    VerkaufWertLagRegulJahr_G := FashionStatistic_LT."Sale Value (Cost)";

                if not OnlyRessources_G then begin
                    if inclLeistung_G then begin
                        VerkaufMengeJahr_G := FashionStatistic_LT."Sale Quantity" + FashionStatistic_LT."Sale Res. (Quantity)";
                        VerkaufWertNettoJahr_G := FashionStatistic_LT."Sale Value Net" + FashionStatistic_LT."Sale Res. Net (LCY)";
                        VerkaufWertBruttoJahr_G := FashionStatistic_LT."Sale Value incl. VAT" + FashionStatistic_LT."Sale Res. (LCY)";
                    end else begin
                        VerkaufMengeJahr_G := FashionStatistic_LT."Sale Quantity";
                        VerkaufWertNettoJahr_G := FashionStatistic_LT."Sale Value Net";
                        VerkaufWertBruttoJahr_G := FashionStatistic_LT."Sale Value incl. VAT";
                    end;
                end else begin
                    VerkaufMengeJahr_G := FashionStatistic_LT."Sale Res. (Quantity)";
                    VerkaufWertNettoJahr_G := FashionStatistic_LT."Sale Res. Net (LCY)";
                    VerkaufWertBruttoJahr_G := FashionStatistic_LT."Sale Res. (LCY)";
                end;

                RohertragJahr_G := 0;
                if VerkaufWertBruttoJahr_G = 0 then
                    RohertragJahr_G := 0
                else
                    RohertragJahr_G := Round((VerkaufWertBruttoJahr_G - VerkaufWertLagRegulJahr_G) * 100 / VerkaufWertBruttoJahr_G, 0.1);

                // -------------------------------------------------------------------------------------

                // <Vorjahr>
                if Vorjahresvergleich_G then begin
                    FashionStatistic_LT.SetFilter(DateFT, Format(HeuteVJ_G));
                    FashionStatistic_LT.CalcFields(
                      "Inventory Quantity",
                      "Inventory Value (Cost)",
                      "Sale Quantity",
                      "Sale Value incl. VAT",
                      "Sale Value Net",
                      "Sale Value (Cost)");

                    if not OnlyRessources_G then begin
                        BestandMenge2_G := FashionStatistic_LT."Inventory Quantity";
                        BestandWertEK2_G := FashionStatistic_LT."Inventory Value (Cost)";
                        VerkaufWertLagRegulTag2_G := FashionStatistic_LT."Sale Value (Cost)";
                    end;
                    if not OnlyRessources_G then begin
                        if inclLeistung_G then begin
                            VerkaufMengeTag2_G := FashionStatistic_LT."Sale Quantity" + FashionStatistic_LT."Sale Res. (Quantity)";
                            VerkaufWertNettoTag2_G := FashionStatistic_LT."Sale Value Net" + FashionStatistic_LT."Sale Res. Net (LCY)";
                            VerkaufWertBruttoTag2_G := FashionStatistic_LT."Sale Value incl. VAT" + FashionStatistic_LT."Sale Res. (LCY)";
                        end else begin
                            VerkaufMengeTag2_G := FashionStatistic_LT."Sale Quantity";
                            VerkaufWertNettoTag2_G := FashionStatistic_LT."Sale Value Net";
                            VerkaufWertBruttoTag2_G := FashionStatistic_LT."Sale Value incl. VAT";
                        end;
                    end else begin
                        VerkaufMengeTag2_G := FashionStatistic_LT."Sale Res. (Quantity)";
                        VerkaufWertNettoTag2_G := FashionStatistic_LT."Sale Res. Net (LCY)";
                        VerkaufWertBruttoTag2_G := FashionStatistic_LT."Sale Res. (LCY)";
                    end;

                    RohertragTag2_G := 0;
                    if VerkaufWertNettoTag2_G <> 0 then
                        if VerkaufWertBruttoTag2_G = 0 then
                            RohertragTag2_G := 0
                        else
                            RohertragTag2_G := Round((VerkaufWertBruttoTag2_G - VerkaufWertLagRegulTag2_G) * 100 / VerkaufWertBruttoTag2_G, 0.1);

                    FashionStatistic_LT.SetFilter(DateFT, Format(ErsterTagDesMonats2_G) + '..' + Format(LetzterTagDesMonats2_G));
                    FashionStatistic_LT.CalcFields(
                      "Inventory Quantity",
                      "Inventory Value (Cost)",
                      "Sale Quantity",
                      "Sale Value incl. VAT",
                      "Sale Value Net",
                      "Sale Value (Cost)");

                    if not OnlyRessources_G then
                        VerkaufWertLagRegulMonat2_G := FashionStatistic_LT."Sale Value (Cost)";

                    if not OnlyRessources_G then begin
                        if inclLeistung_G then begin
                            VerkaufMengeMonat2_G := FashionStatistic_LT."Sale Quantity" + FashionStatistic_LT."Sale Res. (Quantity)";
                            VerkaufWertNettoMonat2_G := FashionStatistic_LT."Sale Value Net" + FashionStatistic_LT."Sale Res. Net (LCY)";
                            VerkaufWertBruttoMonat2_G := FashionStatistic_LT."Sale Value incl. VAT" + FashionStatistic_LT."Sale Res. (LCY)";
                        end else begin
                            VerkaufMengeMonat2_G := FashionStatistic_LT."Sale Quantity";
                            VerkaufWertNettoMonat2_G := FashionStatistic_LT."Sale Value Net";
                            VerkaufWertBruttoMonat2_G := FashionStatistic_LT."Sale Value incl. VAT";
                        end;
                    end else begin
                        VerkaufMengeMonat2_G := FashionStatistic_LT."Sale Res. (Quantity)";
                        VerkaufWertNettoMonat2_G := FashionStatistic_LT."Sale Res. Net (LCY)";
                        VerkaufWertBruttoMonat2_G := FashionStatistic_LT."Sale Res. (LCY)";
                    end;

                    RohertragMonat2_G := 0;
                    if VerkaufWertNettoMonat2_G <> 0 then
                        if VerkaufWertBruttoMonat2_G = 0 then
                            RohertragMonat2_G := 0
                        else
                            RohertragMonat2_G := Round((VerkaufWertBruttoMonat2_G - VerkaufWertLagRegulMonat2_G) * 100 / VerkaufWertBruttoMonat2_G, 0.1);
                    FashionStatistic_LT.SetFilter(DateFT, Format(ErsterTagDesJahres2_G) + '..' + Format(LetzterTagDesJahres2_G));
                    FashionStatistic_LT.CalcFields(
                      "Inventory Quantity",
                      "Inventory Value (Cost)",
                      "Sale Quantity",
                      "Sale Value incl. VAT",
                      "Sale Value Net",
                      "Sale Value (Cost)");

                    if not OnlyRessources_G then
                        VerkaufWertLagRegulJahr2_G := FashionStatistic_LT."Sale Value (Cost)";

                    if not OnlyRessources_G then begin
                        if inclLeistung_G then begin
                            VerkaufMengeJahr2_G := FashionStatistic_LT."Sale Quantity" + FashionStatistic_LT."Sale Res. (Quantity)";
                            VerkaufWertNettoJahr2_G := FashionStatistic_LT."Sale Value Net" + FashionStatistic_LT."Sale Res. Net (LCY)";
                            VerkaufWertBruttoJahr2_G := FashionStatistic_LT."Sale Value incl. VAT" + FashionStatistic_LT."Sale Res. (LCY)";
                        end else begin
                            VerkaufMengeJahr2_G := FashionStatistic_LT."Sale Quantity";
                            VerkaufWertNettoJahr2_G := FashionStatistic_LT."Sale Value Net";
                            VerkaufWertBruttoJahr2_G := FashionStatistic_LT."Sale Value incl. VAT";
                        end;
                    end else begin
                        VerkaufMengeJahr2_G := FashionStatistic_LT."Sale Res. (Quantity)";
                        VerkaufWertNettoJahr2_G := FashionStatistic_LT."Sale Res. Net (LCY)";
                        VerkaufWertBruttoJahr2_G := FashionStatistic_LT."Sale Res. (LCY)";
                    end;

                    RohertragJahr2_G := 0;
                    if VerkaufWertBruttoJahr2_G = 0 then
                        RohertragJahr2_G := 0
                    else
                        RohertragJahr2_G := Round((VerkaufWertBruttoJahr2_G - VerkaufWertLagRegulJahr2_G) * 100 / VerkaufWertBruttoJahr2_G, 0.1);
                end;
                // </Vorjahr>
            end;

            trigger OnPreDataItem()
            begin
                CompanyInfo_GT.Get();
                CompName_G := CompanyInfo_GT.Name;
                GeneralLedgSetup_GT.Get();
                CurrCode_G := '';
                Rounding_G := 0.01;
                CurrencyText_G := 'Currency_G :' + GeneralLedgSetup_GT."LCY Code";
                CurrFactor_G := 1;
                if WunschCurrency_G = 1 then  // Berichtswährung
                    if GeneralLedgSetup_GT."Additional Reporting Currency" <> '' then
                        if Currency_G.Get(GeneralLedgSetup_GT."Additional Reporting Currency") then begin
                            CurrFactor_G := CurrExchRate_GT.ExchangeRate(WorkDate(), GeneralLedgSetup_GT."Additional Reporting Currency");
                            CurrencyText_G := 'Currency_G : ' + GeneralLedgSetup_GT."Additional Reporting Currency";
                            CurrCode_G := GeneralLedgSetup_GT."Additional Reporting Currency";
                            // Rounding_G := 1000.0;
                        end;

                FashionSetup_GT.Get();
                // use rdlc instead
                // CurrReport.CreateTotals(BestandMenge_G, BestandWertEK_G, VerkaufMengeTag_G, VerkaufWertNettoTag_G, VerkaufMengeMonat_G,
                // VerkaufWertNettoMonat_G, VerkaufMengeJahr_G, VerkaufWertNettoJahr_G, VerkaufWertBruttoTag_G, VerkaufWertBruttoMonat_G);
                // CurrReport.CreateTotals(VerkaufWertBruttoJahr_G, VerkaufWertLagRegulTag_G, VerkaufWertLagRegulMonat_G, VerkaufWertLagRegulJahr_G);

                // <VorJahr>
                //  use rdlc instead
                // CurrReport.CreateTotals(BestandMenge2_G, BestandWertEK2_G, VerkaufMengeTag2_G, VerkaufWertNettoTag2_G,
                //                         VerkaufMengeMonat2_G, VerkaufWertNettoMonat2_G, VerkaufMengeJahr2_G, VerkaufWertNettoJahr2_G,
                //                         VerkaufWertBruttoTag2_G, VerkaufWertBruttoMonat2_G);
                // CurrReport.CreateTotals(VerkaufWertBruttoJahr2_G, VerkaufWertLagRegulTag2_G, VerkaufWertLagRegulMonat2_G,
                //                         VerkaufWertLagRegulJahr2_G);
                // </Vorjahr>

                ErsterTagDesMonats_G := CalcDate('<-CM>', Heute_G);
                LetzterTagDesMonats_G := Heute_G;

                // <Vorjahr>
                HeuteVJ_G := DWY2Date((Date2DWY(Heute_G, 1)), (Date2DWY(Heute_G, 2)), ((Date2DMY(Heute_G, 3)) - 1));
                ErsterTagDesMonats2_G := CalcDate('<-1Y>', ErsterTagDesMonats_G);
                LetzterTagDesMonats2_G := CalcDate('<-1Y>', LetzterTagDesMonats_G);
                // </Vorjahr>

                // ErsterTagDesJahres_G:=GeneralLedgSetup_GT."Beginn akt. Geschäftsjahr";
                ErsterTagDesJahres_G := CalcDate('<-CY>', Heute_G);
                LetzterTagDesJahres_G := Heute_G;

                // <Vorjahr>
                ErsterTagDesJahres2_G := CalcDate('<-1Y>', ErsterTagDesJahres_G);
                LetzterTagDesJahres2_G := CalcDate('<-1Y>', LetzterTagDesJahres_G);
                // </Vorjahr>

                if inclLeistung_G then
                    ZusText_G := '(inklusive Leistungen)'
                else
                    ZusText_G := '(ohne Leistungen)';

                if OnlyRessources_G then
                    ZusText_G := '(nur Leistungen)';
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        CompanyInfo_GT: Record "Company Information";
        Currency_G: Record Currency;
        CurrExchRate_GT: Record "Currency Exchange Rate";
        GeneralLedgSetup_GT: Record "General Ledger Setup";
        FashionSetup_GT: Record "Fashion Setup";
        CompName_G: Text[30];
        OnlyRessources_G: Boolean;
        CurrCode_G: Code[10];
        Rounding_G: Decimal;
        CurrencyText_G: Text[30];
        CurrFactor_G: Decimal;
        WunschCurrency_G: Option MW,BW;
        ZusText_G: Text[30];
        inclLeistung_G: Boolean;
        Heute_G: Date;
        HeuteVJ_G: Date;
        ErsterTagDesMonats_G: Date;
        ErsterTagDesMonats2_G: Date;
        LetzterTagDesMonats_G: Date;
        LetzterTagDesMonats2_G: Date;
        ErsterTagDesJahres_G: Date;
        ErsterTagDesJahres2_G: Date;
        LetzterTagDesJahres_G: Date;
        LetzterTagDesJahres2_G: Date;
        BestandMenge_G: Decimal;
        BestandMenge2_G: Decimal;
        BestandWertEK_G: Decimal;
        BestandWertEK2_G: Decimal;
        VerkaufMengeTag_G: Decimal;
        VerkaufMengeTag2_G: Decimal;
        VerkaufWertNettoTag_G: Decimal;
        VerkaufWertNettoTag2_G: Decimal;
        VerkaufWertBruttoTag_G: Decimal;
        VerkaufWertBruttoTag2_G: Decimal;
        VerkaufMengeMonat_G: Decimal;
        VerkaufMengeMonat2_G: Decimal;
        VerkaufWertNettoMonat_G: Decimal;
        VerkaufWertNettoMonat2_G: Decimal;
        VerkaufWertBruttoMonat_G: Decimal;
        VerkaufWertBruttoMonat2_G: Decimal;
        VerkaufMengeJahr_G: Decimal;
        VerkaufMengeJahr2_G: Decimal;
        VerkaufWertNettoJahr_G: Decimal;
        VerkaufWertNettoJahr2_G: Decimal;
        VerkaufWertBruttoJahr_G: Decimal;
        VerkaufWertBruttoJahr2_G: Decimal;
        VerkaufWertLagRegulTag_G: Decimal;
        VerkaufWertLagRegulTag2_G: Decimal;
        VerkaufWertLagRegulMonat_G: Decimal;
        VerkaufWertLagRegulMonat2_G: Decimal;
        VerkaufWertLagRegulJahr_G: Decimal;
        VerkaufWertLagRegulJahr2_G: Decimal;
        RohertragTag_G: Decimal;
        RohertragTag2_G: Decimal;
        RohertragMonat_G: Decimal;
        RohertragMonat2_G: Decimal;
        RohertragJahr_G: Decimal;
        RohertragJahr2_G: Decimal;
        Vorjahresvergleich_G: Boolean;
        Location_Inventory_and_SalesCaptionLbl: Label 'Location Inventory and Sales';
        Display_the_inventory_and_sales_of_the_location_per_dayCaptionLbl: Label 'Display the inventory and sales of the location per day';
        Example_EvaluationCaptionLbl: Label 'Example Evaluation';
        BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl: Label 'BEDAV Microsoft Dynamics NAV Fashion';
        and_accumulated_to_month_and_year_CaptionLbl: Label 'and accumulated to month and year.';
        List_can_be_printed_with_or_without_resources_CaptionLbl: Label 'List can be printed with or without resources.';
        Location_Inventory_and_SalesCaption_Control1Lbl: Label 'Location Inventory and Sales';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        QuantityCaptionLbl: Label 'Quantity';
        Ma_CaptionLbl: Label 'Ma%';
        Gross_SalesCaptionLbl: Label 'Gross Sales';
        Gross_SalesCaption_Control36Lbl: Label 'Gross Sales';
        Ma_Caption_Control58Lbl: Label 'Ma%';
        LocationCaptionLbl: Label 'Location';
        QuantityCaption_Control30Lbl: Label 'Quantity';
        Purchase_CostCaptionLbl: Label 'Purchase Cost';
        QuantityCaption_Control33Lbl: Label 'Quantity';
        QuantityCaption_Control49Lbl: Label 'Quantity';
        Gross_SalesCaption_Control21Lbl: Label 'Gross Sales';
        Ma_Caption_Control59Lbl: Label 'Ma%';
}

