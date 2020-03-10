report 5079380 "Salesreport Vendor"
{
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/SalesreportVendor.rdlc';
    Caption = 'Sale Down by Vendor';

    dataset
    {
        dataitem(Location; Location)
        {
            DataItemTableView = WHERE(Active = CONST(true));
            RequestFilterFields = "Code", "Date Filter";
            column(Location_Code; Code)
            {
            }
            dataitem(Vendor; Vendor)
            {
                RequestFilterFields = "No.", "Country/Region Code";
                column(Location_Name; Location.Name)
                {
                }
                column(SeasonFilter_G_________DivisionFilter_G__________Vendor_GETFILTERS___ItemCatFilter_G___Location_GETFILTERS; SeasonFilter_G + ' ' + DivisionFilter_G + ' ' + Vendor.GetFilters() + ItemCatFilter_G + Location.GetFilters())
                {
                }
                column(USERID; UserId())
                {
                }
                column(FORMAT_TODAY_0_4_; Format(Today(), 0, 4))
                {
                }
                column(Vendor_Name; Name)
                {
                }
                column(VKMenge_G; VKMenge_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VKEKNetto_G; VKEKNetto_G)
                {
                }
                column(VKNetto_G; VKNetto_G)
                {
                }
                column(BestandEK_G; BestandEK_G)
                {
                }
                column(BestandMenge_G; BestandMenge_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(BestandVK_G; BestandVK_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SP1_G; SP1_G)
                {
                    DecimalPlaces = 1 : 1;
                }
                column(Rabatt_G; Rabatt_G)
                {
                    DecimalPlaces = 2 : 2;
                }
                column(FORMAT_RabattProz_G________; Format(RabattProz_G) + ' %')
                {
                }
                column(SP2_G; SP2_G)
                {
                    DecimalPlaces = 1 : 1;
                }
                column(FORMAT_AbvMengeProz_G________; Format(AbvMengeProz_G) + ' %')
                {
                }
                column(FORMAT_AbvEKProz_G________; Format(AbvEKProz_G) + ' %')
                {
                }
                column(Rohertrag_G; Rohertrag_G)
                {
                }
                column(FORMAT_RohertragProz_G________; Format(RohertragProz_G) + ' %')
                {
                }
                column(BestandVK_G_Control1117300028; BestandVK_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(BestandEK_G_Control1117300029; BestandEK_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(BestandMenge_G_Control1117300030; BestandMenge_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(FORMAT_RabattProz_G_________Control1117300031; Format(RabattProz_G) + ' %')
                {
                }
                column(Rabatt_G_Control1117300032; Rabatt_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SP1_G_Control1117300033; SP1_G)
                {
                    DecimalPlaces = 1 : 1;
                }
                column(VKEKNetto_G_Control1117300034; VKEKNetto_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VKNetto_G_Control1117300035; VKNetto_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VKMenge_G_Control1117300036; VKMenge_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SP2_G_Control1117300039; SP2_G)
                {
                    DecimalPlaces = 1 : 1;
                }
                column(FORMAT_AbvMengeProz_G_________Control1117300046; Format(AbvMengeProz_G) + ' %')
                {
                }
                column(FORMAT_AbvEKProz_G_________Control1117300047; Format(AbvEKProz_G) + ' %')
                {
                }
                column(Rohertrag_G_Control1117300049; Rohertrag_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(FORMAT_RohertragProz_G_________Control1117300051; Format(RohertragProz_G) + ' %')
                {
                }
                column(InventoryCaption; InventoryCaptionLbl)
                {
                }
                column(StatisticCaption; StatisticCaptionLbl)
                {
                }
                column(Purchase_NetCaption; Purchase_NetCaptionLbl)
                {
                }
                column(TurnoverCaption; TurnoverCaptionLbl)
                {
                }
                column(Sale_NetCaption; Sale_NetCaptionLbl)
                {
                }
                column(QuantityCaption; QuantityCaptionLbl)
                {
                }
                column(Sales__Report_VendorsCaption; Sales__Report_VendorsCaptionLbl)
                {
                }
                column(QuantityCaption_Control1117300019; QuantityCaption_Control1117300019Lbl)
                {
                }
                column(Purchase_ValueCaption; Purchase_ValueCaptionLbl)
                {
                }
                column(Value_SaleCaption; Value_SaleCaptionLbl)
                {
                }
                column(SP_Purchase_SaleCaption; SP_Purchase_SaleCaptionLbl)
                {
                }
                column(DiscountCaption; DiscountCaptionLbl)
                {
                }
                column(Disc__Caption; Disc__CaptionLbl)
                {
                }
                column(Sale_Down___QtyCaption; Sale_Down___QtyCaptionLbl)
                {
                }
                column(Sale_Down___PCCaption; Sale_Down___PCCaptionLbl)
                {
                }
                column(Gross_ProfitCaption; Gross_ProfitCaptionLbl)
                {
                }
                column(GP__Caption; GP__CaptionLbl)
                {
                }
                column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
                {
                }
                column(TotalCaption; TotalCaptionLbl)
                {
                }
                column(Vendor_No_; "No.")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    if MarkenFilter_G <> '' then begin
                        BrandsAssigned_GT.Reset();
                        if not BrandsAssigned_GT.Get("No.", MarkenFilter_G) then
                            CurrReport.Skip();
                    end;

                    FashionStatistic_GT.SetFilter(VendorFT, "No.");
                    FashionStatistic_GT.CalcFields("Sale Quantity", "Inventory Quantity");

                    if (FashionStatistic_GT."Sale Quantity" = 0) and (FashionStatistic_GT."Inventory Quantity" = 0) then
                        CurrReport.Skip();

                    if FashionStatistic_GT."Sale Quantity" > 0 then
                        gesZeilenVK_G += 1;

                    FashionStatistic_GT.CalcFields("Sale Value Net", "Sale Value (Cost)", "Inventory Value (Cost)", "Sales Discount Amount");

                    VKMenge_G := FashionStatistic_GT."Sale Quantity";
                    VKNetto_G := FashionStatistic_GT."Sale Value Net";
                    VKEKNetto_G := FashionStatistic_GT."Sale Value (Cost)";

                    BestandMenge_G := FashionStatistic_GT."Inventory Quantity";
                    BestandEK_G := FashionStatistic_GT."Inventory Value (Cost)";

                    Rabatt_G := FashionStatistic_GT."Sales Discount Amount";
                    RabattProz_G := 0;
                    if Rabatt_G <> 0 then
                        RabattProz_G := Round((Rabatt_G + VKNetto_G) / Rabatt_G, 1);

                    SP1_G := 0;
                    SP2_G := 0;
                    if VKEKNetto_G <> 0 then begin
                        SP1_G := Round((VKNetto_G + Rabatt_G) / VKEKNetto_G, 1);
                        SP2_G := Round(VKNetto_G / VKEKNetto_G, 1);
                    end;

                    AbvMengeProz_G := 0;
                    if (BestandMenge_G + VKMenge_G) <> 0 then
                        AbvMengeProz_G := Round((VKMenge_G * 100) / (BestandMenge_G + VKMenge_G), 1);

                    AbvEKProz_G := 0;
                    if (BestandEK_G + VKEKNetto_G) <> 0 then
                        AbvEKProz_G := Round((VKEKNetto_G * 100) / (BestandEK_G + VKEKNetto_G), 1);

                    Rohertrag_G := VKNetto_G - VKEKNetto_G;
                    RohertragProz_G := 0;
                    if (VKNetto_G + Rabatt_G) <> 0 then
                        RohertragProz_G := Round((Rohertrag_G * 100) / (VKNetto_G + Rabatt_G), 1);

                    gesZeilen_G += 1;
                end;

                trigger OnPreDataItem()
                begin
                    // CurrReport.CreateTotals(VKMenge_G, VKNetto_G, VKEKNetto_G, BestandMenge_G, BestandEK_G, BestandVK_G, SP1_G, SP2_G, Rabatt_G, RabattProz_G);
                    // CurrReport.CreateTotals(AbvMengeProz_G, AbvEKProz_G, Rohertrag_G, RohertragProz_G);
                    Clear(gesZeilen_G);
                    Clear(gesZeilenVK_G);
                end;
            }

            trigger OnAfterGetRecord()
            begin
                FashionStatistic_GT.SetFilter(LocFT, Location.Code);
            end;

            trigger OnPreDataItem()
            begin
                DateFilter_G := GetFilter("Date Filter");
                FashionStatistic_GT.SetFilter(SeasonFT, SeasonFilter_G);
                FashionStatistic_GT.SetFilter(DateFT, Format(DateFilter_G));
                FashionStatistic_GT.SetFilter(DivisFT, DivisionFilter_G);
                FashionStatistic_GT.SetFilter(ItemCatFT, ItemCatFilter_G);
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
                    field("Season Filter"; SeasonFilter_G)
                    {
                        Caption = 'Season Filter';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            if Page.RunModal(0, Season_GT) = Action::LookupOK then
                                SeasonFilter_G := Season_GT.Code
                            else
                                SeasonFilter_G := '';
                        end;
                    }
                    field("Marken Filter"; MarkenFilter_G)
                    {
                        Caption = 'Brand Filter';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            if Page.RunModal(0, Brands_GT) = Action::LookupOK then
                                MarkenFilter_G := Brands_GT.Code
                            else
                                MarkenFilter_G := '';
                        end;
                    }
                    field("Division Filter"; DivisionFilter_G)
                    {
                        Caption = 'Filter Division';
                        TableRelation = "Inventory Posting Group";

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            if Page.RunModal(0, Division_GT) = Action::LookupOK then
                                DivisionFilter_G := Division_GT.Code
                            else
                                DivisionFilter_G := '';
                        end;
                    }
                    field("Item Cat. Filter"; ItemCatFilter_G)
                    {
                        Caption = 'Item Category Filter';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            if Page.RunModal(0, ItemCat_GT) = Action::LookupOK then
                                ItemCatFilter_G := ItemCat_GT.Code
                            else
                                ItemCatFilter_G := '';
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
    }

    trigger OnInitReport()
    var
        FashionSetupLoc: Record "Fashion Setup";
    begin
        FashionSetupLoc.Get();
    end;

    var
        Division_GT: Record Division;
        Brands_GT: Record Brand;
        Season_GT: Record Season;
        ItemCat_GT: Record "Item Category";
        FashionStatistic_GT: Record "Fashion Statistic";
        BrandsAssigned_GT: Record "Brands Assigned";
        SeasonFilter_G: Text[30];
        DateFilter_G: Text[30];
        MarkenFilter_G: Text[30];
        DivisionFilter_G: Text[30];
        ItemCatFilter_G: Code[20];
        VKMenge_G: Decimal;
        VKNetto_G: Decimal;
        VKEKNetto_G: Decimal;
        BestandMenge_G: Decimal;
        BestandEK_G: Decimal;
        BestandVK_G: Decimal;
        SP1_G: Decimal;
        SP2_G: Decimal;
        Rabatt_G: Decimal;
        RabattProz_G: Decimal;
        AbvMengeProz_G: Decimal;
        AbvEKProz_G: Decimal;
        Rohertrag_G: Decimal;
        RohertragProz_G: Decimal;
        gesZeilen_G: Decimal;
        gesZeilenVK_G: Decimal;
        InventoryCaptionLbl: Label 'Inventory';
        StatisticCaptionLbl: Label 'Statistic';
        Purchase_NetCaptionLbl: Label 'Purchase Net';
        TurnoverCaptionLbl: Label 'Turnover';
        Sale_NetCaptionLbl: Label 'Sale Net';
        QuantityCaptionLbl: Label 'Quantity';
        Sales__Report_VendorsCaptionLbl: Label 'Sales  Report Vendors';
        QuantityCaption_Control1117300019Lbl: Label 'Quantity';
        Purchase_ValueCaptionLbl: Label 'Purchase Value';
        Value_SaleCaptionLbl: Label 'Value Sale';
        SP_Purchase_SaleCaptionLbl: Label 'SP Purchase/Sale';
        DiscountCaptionLbl: Label 'Discount';
        Disc__CaptionLbl: Label 'Disc %';
        Sale_Down___QtyCaptionLbl: Label 'Sale Down % Qty';
        Sale_Down___PCCaptionLbl: Label 'Sale Down % PC';
        Gross_ProfitCaptionLbl: Label 'Gross Profit';
        GP__CaptionLbl: Label 'GP %';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        TotalCaptionLbl: Label 'Total';
}

