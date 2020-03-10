report 5079371 "Item Cat. Sales by Division"
{
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/ItemCatSalesbyDivision.rdlc';
    Caption = 'Item Cat. Sales by Division';

    dataset
    {
        dataitem(Classes; Division)
        {
            DataItemTableView = SORTING(Code);
            RequestFilterFields = "Code";
            column(USERID; UserId())
            {
            }
            column(TIME; Time())
            {
            }
            column(FORMAT_WORKDATE_0_4_; Format(WorkDate(), 0, 4))
            {
            }
            column(CompanyInfo_GT_Name; CompanyInfo_GT.Name)
            {
            }
            column(FilterText_G; FilterText_G)
            {
            }
            column(Bestand___FORMAT_WORKDATE_; 'Bestand ' + Format(WorkDate()))
            {
            }
            column(Verkauf___FORMAT_Heute_G_; 'Verkauf ' + Format(Today_G))
            {
            }
            column(Verkauf___FORMAT_Heute_G_0___month_text___Year___; 'Verkauf ' + Format(Today_G, 0, '<month text>/<Year>'))
            {
            }
            column(bis_einschl____FORMAT_Heute_G_____; '(bis einschl. ' + Format(Today_G) + ')')
            {
            }
            column(Verkauf___FORMAT_Heute_G_0___Year4___; 'Verkauf ' + Format(Today_G, 0, '<Year4>'))
            {
            }
            column(bis_einschl____FORMAT_Heute_G______Control11; '(bis einschl. ' + Format(Today_G) + ')')
            {
            }
            column(HWBestandMenge_G; HWBestandMenge_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(HWBestandWertEK_G; HWBestandWertEK_G)
            {
            }
            column(HWVerkaufMengeTag_G; HWVerkaufMengeTag_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(HWVerkaufWertBruttoTag_G; HWVerkaufWertBruttoTag_G)
            {
            }
            column(HWVerkaufWertNettoTag_G_HWVerkaufWertLagRegulTag_G; HWVerkaufWertNettoTag_G - HWVerkaufWertLagRegulTag_G)
            {
            }
            column(RohertragTag_G; RohertragTag_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(HWVerkaufMengeMonat_G; HWVerkaufMengeMonat_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(HWVerkaufWertBruttoMonat_G; HWVerkaufWertBruttoMonat_G)
            {
            }
            column(HWVerkaufWertNettoMonat_G_HWVerkaufWertLagRegulMonat_G; HWVerkaufWertNettoMonat_G - HWVerkaufWertLagRegulMonat_G)
            {
            }
            column(RohertragMonat_G; RohertragMonat_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(HWVerkaufMengeJahr_G; HWVerkaufMengeJahr_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(HWVerkaufWertBruttoJahr_G; HWVerkaufWertBruttoJahr_G)
            {
            }
            column(HWVerkaufWertNettoJahr_G_HWVerkaufWertLagRegulJahr_G; HWVerkaufWertNettoJahr_G - HWVerkaufWertLagRegulJahr_G)
            {
            }
            column(RohertragJahr_G; RohertragJahr_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(Item_Category_Inventory_and_TurnoverCaption; Item_Category_Inventory_and_TurnoverCaptionLbl)
            {
            }
            column(and_accumulated_Values_for_month_and_yearCaption; and_accumulated_Values_for_month_and_yearCaptionLbl)
            {
            }
            column(Evaluation_of_the_Turnover_per_day_per_Item_category__with_Total_per_DivisionCaption; Evaluation_of_the_Turnover_per_day_per_Item_category__with_Total_per_DivisionCaptionLbl)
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
            column(Item_Category_Inventory_and_TurnoverCaption_Control5; Item_Category_Inventory_and_TurnoverCaption_Control5Lbl)
            {
            }
            column(Item_Category_CodeCaption; "Item Category".FieldCaption(Code))
            {
            }
            column(Item_Category_DescriptionCaption; "Item Category".FieldCaption(Description))
            {
            }
            column(QuantityCaption; QuantityCaptionLbl)
            {
            }
            column(Purchase_CostCaption; Purchase_CostCaptionLbl)
            {
            }
            column(QuantityCaption_Control86; QuantityCaption_Control86Lbl)
            {
            }
            column(Gross_SalesCaption; Gross_SalesCaptionLbl)
            {
            }
            column(Gross_ProfitCaption; Gross_ProfitCaptionLbl)
            {
            }
            column(QuantityCaption_Control19; QuantityCaption_Control19Lbl)
            {
            }
            column(GP_Caption; GP_CaptionLbl)
            {
            }
            column(Gross_SalesCaption_Control18; Gross_SalesCaption_Control18Lbl)
            {
            }
            column(Gross_ProfitCaption_Control27; Gross_ProfitCaption_Control27Lbl)
            {
            }
            column(GP_Caption_Control24; GP_Caption_Control24Lbl)
            {
            }
            column(QuantityCaption_Control21; QuantityCaption_Control21Lbl)
            {
            }
            column(Gross_SalesCaption_Control20; Gross_SalesCaption_Control20Lbl)
            {
            }
            column(Gross_ProfitCaption_Control28; Gross_ProfitCaption_Control28Lbl)
            {
            }
            column(GP_Caption_Control22; GP_Caption_Control22Lbl)
            {
            }
            column(TotalCaption; TotalCaptionLbl)
            {
            }
            column(Classes_Code; Code)
            {
            }
            dataitem("Item Category"; "Item Category")
            {
                DataItemLink = Division = FIELD(Code);
                RequestFilterFields = "Code";
                column(Item_Category_Code; Code)
                {
                }
                column(Item_Category_Description; Description)
                {
                }
                column(RohertragJahr_G_Control53; RohertragJahr_G)
                {
                    DecimalPlaces = 1 : 1;
                }
                column(VerkaufWertBruttoJahr_G; VerkaufWertBruttoJahr_G)
                {
                }
                column(VerkaufWertNettoJahr_G_VerkaufWertLagRegulJahr_G; VerkaufWertNettoJahr_G - VerkaufWertLagRegulJahr_G)
                {
                }
                column(VerkaufMengeJahr_G; VerkaufMengeJahr_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(RohertragMonat_G_Control57; RohertragMonat_G)
                {
                    DecimalPlaces = 1 : 1;
                }
                column(VerkaufWertBruttoMonat_G; VerkaufWertBruttoMonat_G)
                {
                }
                column(VerkaufWertNettoMonat_G_VerkaufWertLagRegulMonat_G; VerkaufWertNettoMonat_G - VerkaufWertLagRegulMonat_G)
                {
                }
                column(VerkaufMengeMonat_G; VerkaufMengeMonat_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(RohertragTag_G_Control61; RohertragTag_G)
                {
                    DecimalPlaces = 1 : 1;
                }
                column(VerkaufWertBruttoTag_G; VerkaufWertBruttoTag_G)
                {
                }
                column(VerkaufWertNettoTag_G_VerkaufWertLagRegulTag_G; VerkaufWertNettoTag_G - VerkaufWertLagRegulTag_G)
                {
                }
                column(VerkaufMengeTag_G; VerkaufMengeTag_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(BestandWertEK_G; BestandWertEK_G)
                {
                }
                column(BestandMenge_G; BestandMenge_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(RohertragJahr_G_Control68; RohertragJahr_G)
                {
                    DecimalPlaces = 1 : 1;
                }
                column(VerkaufWertNettoJahr_G_VerkaufWertLagRegulJahr_G_Control69; VerkaufWertNettoJahr_G - VerkaufWertLagRegulJahr_G)
                {
                }
                column(VerkaufWertBruttoJahr_G_Control70; VerkaufWertBruttoJahr_G)
                {
                }
                column(VerkaufMengeJahr_G_Control71; VerkaufMengeJahr_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(RohertragMonat_G_Control72; RohertragMonat_G)
                {
                    DecimalPlaces = 1 : 1;
                }
                column(VerkaufWertNettoMonat_G_VerkaufWertLagRegulMonat_G_Control73; VerkaufWertNettoMonat_G - VerkaufWertLagRegulMonat_G)
                {
                }
                column(VerkaufWertBruttoMonat_G_Control74; VerkaufWertBruttoMonat_G)
                {
                }
                column(VerkaufMengeMonat_G_Control75; VerkaufMengeMonat_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(RohertragTag_G_Control76; RohertragTag_G)
                {
                    DecimalPlaces = 1 : 1;
                }
                column(VerkaufWertNettoTag_G_VerkaufWertLagRegulTag_G_Control77; VerkaufWertNettoTag_G - VerkaufWertLagRegulTag_G)
                {
                }
                column(VerkaufWertBruttoTag_G_Control78; VerkaufWertBruttoTag_G)
                {
                }
                column(VerkaufMengeTag_G_Control79; VerkaufMengeTag_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(BestandWertEK_G_Control80; BestandWertEK_G)
                {
                }
                column(BestandMenge_G_Control81; BestandMenge_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Classes_Code_Control17; Classes.Code)
                {
                }
                column(Classes_Description; Classes.Description)
                {
                }
                column(Item_Category_Division; Division)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    FashionStat_GT.Reset();
                    FashionStat_GT.SetFilter(ItemCatFT, Code);
                    FashionStat_GT.SetFilter(DateFT, Format(Today_G));
                    FashionStat_GT.CalcFields("Inventory Quantity", "Inventory Value (Cost)", "Sale Quantity",
                      "Sale Value (Cost)", "Sale Value incl. VAT", "Sale Value Net");

                    BestandMenge_G := FashionStat_GT."Inventory Quantity";
                    BestandWertEK_G := FashionStat_GT."Inventory Value (Cost)";
                    VerkaufWertLagRegulTag_G := FashionStat_GT."Sale Value (Cost)";
                    VerkaufMengeTag_G := FashionStat_GT."Sale Quantity";
                    VerkaufWertNettoTag_G := FashionStat_GT."Sale Value Net";
                    VerkaufWertBruttoTag_G := FashionStat_GT."Sale Value incl. VAT";

                    RohertragTag_G := 0;
                    if VerkaufWertBruttoTag_G <> 0 then
                        RohertragTag_G := Round((VerkaufWertNettoTag_G - VerkaufWertLagRegulTag_G) * 100 / VerkaufWertBruttoTag_G, 0.1);

                    FashionStat_GT.SetFilter(DateFT, Format(ErsterTagDesMonats_G) + '..' + Format(LetzterTagDesMonats_G));
                    FashionStat_GT.CalcFields("Inventory Quantity", "Inventory Value (Cost)", "Sale Quantity",
                      "Sale Value (Cost)", "Sale Value incl. VAT", "Sale Value Net");


                    VerkaufWertLagRegulMonat_G := FashionStat_GT."Sale Value (Cost)";
                    VerkaufMengeMonat_G := FashionStat_GT."Sale Quantity";
                    VerkaufWertNettoMonat_G := FashionStat_GT."Sale Value Net";
                    VerkaufWertBruttoMonat_G := FashionStat_GT."Sale Value incl. VAT";

                    RohertragMonat_G := 0;
                    if VerkaufWertBruttoMonat_G <> 0 then
                        RohertragMonat_G := Round((VerkaufWertNettoMonat_G - VerkaufWertLagRegulMonat_G) * 100 / VerkaufWertBruttoMonat_G, 0.1);

                    FashionStat_GT.SetFilter(DateFT, Format(ErsterTagDesJahres_G) + '..' + Format(LetzterTagDesJahres_G));
                    FashionStat_GT.CalcFields("Inventory Quantity", "Inventory Value (Cost)", "Sale Quantity",
                      "Sale Value (Cost)", "Sale Value incl. VAT", "Sale Value Net");

                    VerkaufWertLagRegulJahr_G := FashionStat_GT."Sale Value (Cost)";
                    VerkaufMengeJahr_G := FashionStat_GT."Sale Quantity";
                    VerkaufWertNettoJahr_G := FashionStat_GT."Sale Value Net";
                    VerkaufWertBruttoJahr_G := FashionStat_GT."Sale Value incl. VAT";


                    RohertragJahr_G := 0;
                    if VerkaufWertBruttoJahr_G <> 0 then
                        RohertragJahr_G := Round((VerkaufWertNettoJahr_G - VerkaufWertLagRegulJahr_G) * 100 / VerkaufWertBruttoJahr_G, 0.1);
                end;

                trigger OnPreDataItem()
                begin
                    //  use rdlc instead
                    // CurrReport.CreateTotals(BestandMenge_G, BestandWertEK_G, VerkaufMengeTag_G, VerkaufWertNettoTag_G, VerkaufMengeMonat_G,
                    //   VerkaufWertNettoMonat_G, VerkaufMengeJahr_G, VerkaufWertNettoJahr_G, VerkaufWertBruttoTag_G, VerkaufWertBruttoMonat_G);
                    // CurrReport.CreateTotals(VerkaufWertBruttoJahr_G, VerkaufWertLagRegulTag_G, VerkaufWertLagRegulMonat_G, VerkaufWertLagRegulJahr_G);

                    ErsterTagDesMonats_G := CalcDate('<-CM>', Today_G);
                    LetzterTagDesMonats_G := Today_G;


                    ErsterTagDesJahres_G := CalcDate('<-CY>', Today_G);
                    LetzterTagDesJahres_G := Today_G;

                    if InclLeistung_G then
                        ZusText_G := '(inklusive Leistungen)'
                    else
                        ZusText_G := '(ohne Leistungen)';
                end;
            }

            trigger OnPreDataItem()
            begin
                CompanyInfo_GT.Get();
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
                    field(Heute; Today_G)
                    {
                        ShowCaption = false;
                    }
                    field("All Item Cat."; AllItemCat_G)
                    {
                        Caption = 'Incl. empy Item Categories';
                    }
                    label(Control1)
                    {
                        Caption = 'Reporting Day';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            Today_G := WorkDate();
            InclLeistung_G := true;
        end;
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        FilterText_G := Classes.GetFilters();
    end;

    var
        CompanyInfo_GT: Record "Company Information";
        FashionStat_GT: Record "Fashion Statistic";
        ZusText_G: Text[30];
        FilterText_G: Text[100];
        InclLeistung_G: Boolean;
        AllItemCat_G: Boolean;
        Today_G: Date;
        ErsterTagDesMonats_G: Date;
        LetzterTagDesMonats_G: Date;
        ErsterTagDesJahres_G: Date;
        LetzterTagDesJahres_G: Date;
        BestandMenge_G: Decimal;
        BestandWertEK_G: Decimal;
        VerkaufMengeTag_G: Decimal;
        VerkaufWertNettoTag_G: Decimal;
        VerkaufWertBruttoTag_G: Decimal;
        VerkaufMengeMonat_G: Decimal;
        VerkaufWertNettoMonat_G: Decimal;
        VerkaufWertBruttoMonat_G: Decimal;
        VerkaufMengeJahr_G: Decimal;
        VerkaufWertNettoJahr_G: Decimal;
        VerkaufWertBruttoJahr_G: Decimal;
        VerkaufWertLagRegulTag_G: Decimal;
        VerkaufWertLagRegulMonat_G: Decimal;
        VerkaufWertLagRegulJahr_G: Decimal;
        RohertragTag_G: Decimal;
        RohertragMonat_G: Decimal;
        RohertragJahr_G: Decimal;
        HWBestandMenge_G: Decimal;
        HWBestandWertEK_G: Decimal;
        HWVerkaufMengeTag_G: Decimal;
        HWVerkaufWertNettoTag_G: Decimal;
        HWVerkaufWertBruttoTag_G: Decimal;
        HWVerkaufMengeMonat_G: Decimal;
        HWVerkaufWertNettoMonat_G: Decimal;
        HWVerkaufWertBruttoMonat_G: Decimal;
        HWVerkaufMengeJahr_G: Decimal;
        HWVerkaufWertNettoJahr_G: Decimal;
        HWVerkaufWertBruttoJahr_G: Decimal;
        HWVerkaufWertLagRegulTag_G: Decimal;
        HWVerkaufWertLagRegulMonat_G: Decimal;
        HWVerkaufWertLagRegulJahr_G: Decimal;
        Item_Category_Inventory_and_TurnoverCaptionLbl: Label 'Item Category Inventory and Turnover';
        and_accumulated_Values_for_month_and_yearCaptionLbl: Label 'and accumulated Values for month and year';
        Evaluation_of_the_Turnover_per_day_per_Item_category__with_Total_per_DivisionCaptionLbl: Label 'Evaluation of the Turnover per day per Item category, with Total per Division';
        Example_EvaluationCaptionLbl: Label 'Example Evaluation';
        BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl: Label 'BEDAV Microsoft Dynamics NAV Fashion';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Item_Category_Inventory_and_TurnoverCaption_Control5Lbl: Label 'Item Category Inventory and Turnover';
        QuantityCaptionLbl: Label 'Quantity';
        Purchase_CostCaptionLbl: Label 'Purchase Cost';
        QuantityCaption_Control86Lbl: Label 'Quantity';
        Gross_SalesCaptionLbl: Label 'Gross Sales';
        Gross_ProfitCaptionLbl: Label 'Gross Profit';
        QuantityCaption_Control19Lbl: Label 'Quantity';
        GP_CaptionLbl: Label 'GP%';
        Gross_SalesCaption_Control18Lbl: Label 'Gross Sales';
        Gross_ProfitCaption_Control27Lbl: Label 'Gross Profit';
        GP_Caption_Control24Lbl: Label 'GP%';
        QuantityCaption_Control21Lbl: Label 'Quantity';
        Gross_SalesCaption_Control20Lbl: Label 'Gross Sales';
        Gross_ProfitCaption_Control28Lbl: Label 'Gross Profit';
        GP_Caption_Control22Lbl: Label 'GP%';
        TotalCaptionLbl: Label 'Total';
}

