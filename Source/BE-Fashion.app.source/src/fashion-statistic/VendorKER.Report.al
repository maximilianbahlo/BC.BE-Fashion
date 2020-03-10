report 5079364 "Vendor KER"
{
    // "Netto VK" anhand des "Lagerwert VK" pro Artikel berechnet
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/VendorKER.rdlc';

    Caption = 'Vendor KER';

    dataset
    {
        dataitem(Vendor; Vendor)
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.";
            dataitem(Item; Item)
            {
                DataItemLink = "Vendor No." = FIELD("No.");
                DataItemTableView = SORTING("Vendor No.");
                RequestFilterFields = "No.", "Vendor No.", "Location Filter";

                trigger OnAfterGetRecord()
                begin
                    z_G += 1;
                    Window_G.Update(2, Item."No.");
                    Window_G.Update(7, Round(z_G / Count_G * 10000, 1));

                    // Netto VK berechnen
                    if Item."Price Includes VAT" then begin
                        if VATPostSetup_GT.Get(Item."VAT Bus. Posting Gr. (Price)", Item."VAT Prod. Posting Group") then begin
                            NettoVk_G := Item."Unit Price" / (1 + VATPostSetup_GT."VAT %" / 100);
                            NettoUVK_G := NettoVk_G;
                        end else
                            NettoVk_G := Item."Unit Price" / (1 + 16 / 100);
                        NettoUVK_G := NettoVk_G;
                    end else begin
                        NettoVk_G := Item."Unit Price";
                        NettoUVK_G := NettoVk_G;
                    end;

                    Days_G := EndDate_G - StartDate_G;
                    CalcInventory(i_G, StartDate_G, EndDate_G);

                    CalcMonthValues(i_G, StartDate_G, EndDate_G);
                end;

                trigger OnPreDataItem()
                begin
                    Count_G := Count();
                end;
            }

            trigger OnAfterGetRecord()
            begin
                Clear(z_G);
                Window_G.Update(1, Vendor."No.");
                i_G += 1;
                MWGText_G[i_G] := Vendor."No." + ' ' + Vendor.Name;
                if i_G > 6
                  then
                    CurrReport.Break();
            end;

            trigger OnPreDataItem()
            begin
                Clear(i_G);
                Clear(NettoUVK_G);
                Clear(AnfangsbestandUVKNetto_G);
                Clear(EndbestanduVKNetto_G);
                Clear(WareneinganguVK_G);
                Clear("EingangsUKalk%_G");
                Clear(NettoVk_G);
                Clear(WareneingangME_G);
                Clear(WareneingangEK_G);
                Clear(WareneingangVK_G);
                Clear("Eingangskalk%_G");
                Clear("KalkWareneinsatz%_G");
                Clear(AnfangsbestandME_G);
                Clear(AnfangsbestandVKNetto_G);
                Clear(AnfangsbestandEK_G);
                Clear(EndbestandME_G);
                Clear(EndbestandEK_G);
                Clear(EndbestandVKNetto_G);
                Clear(DSBestandME_G);
                Clear(DSBestandEK_G);
                Clear(DSBestandVKNetto_G);
                Clear("DSKalkWareneinsatz%_G");
                Clear(DSKalk_G);
                Clear("AnteilRedBest%_G");
                Clear(LUGME_G);
                Clear(VerkaufME_G);
                Clear(VerkaufREDME_G);
                Clear(VerkaufEK_G);
                Clear(VerkaufRedEK_G);
                Clear(Verkauf_G);
                Clear(VerkaufRed_G);
                Clear(Red_G);
                Clear("Red%VonGes_G");
                Clear("ErzielteKalk%_G");
                Clear("ErzielterWareneins%_G");
                Clear(DeckungsbeitragDM);
                Clear("Deckungsbeitrag%");
                Clear("AbverkaufCount_G%");
                Clear("AbverkaufGesEK%_G");
                Clear("AbverkaufGesNettoVk%_G");

                Clear(VerkaufREDME_G);
                Clear(VerkaufRedEK_G);
                Clear(VerkaufRed_G);
                Clear(Red_G);

                // obsolete in BC15.00
                // CurrReport.CreateTotals(WareneingangME_G, WareneingangEK_G, WareneingangVK_G, AnfangsbestandME_G, AnfangsbestandVKNetto_G,
                //                         AnfangsbestandEK_G, EndbestandME_G, EndbestandEK_G, EndbestandVKNetto_G);
                // CurrReport.CreateTotals(VerkaufME_G, VerkaufREDME_G, VerkaufEK_G, VerkaufRedEK_G, Verkauf_G, VerkaufRed_G, Red_G, DeckungsbeitragDM);
                // CurrReport.CreateTotals("Eingangskalk%_G", DSBestandME_G, DSBestandEK_G, DSBestandVKNetto_G, NettoUVK_G, AnfangsbestandUVKNetto_G,
                //                         EndbestanduVKNetto_G, WareneinganguVK_G, "EingangsUKalk%_G");

                Window_G.Open('Errechne Werte für Kreditor #1#############\' +
                       'Artikelnummer    #2########################\' +
                       '@7@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@');

                AnZWarenGr_G := Count();

                if AnZWarenGr_G > 6 then
                    AnZWarenGr_G := 6;
            end;
        }
        dataitem("Integer"; "Integer")
        {
            DataItemTableView = SORTING(Number);
            MaxIteration = 1;
            column(FORMAT_WORKDATE_0_4_; Format(WorkDate(), 0, 4))
            {
            }
            column(Item_GETFILTERS; Item.GetFilters())
            {
            }
            column(COMPANYNAME; CompanyName())
            {
            }
            column(WareneingangME_G_1_; WareneingangME_G[1])
            {
            }
            column(WareneingangME_G_2_; WareneingangME_G[2])
            {
            }
            column(WareneingangME_G_3_; WareneingangME_G[3])
            {
            }
            column(WareneingangME_G_7_; WareneingangME_G[7])
            {
            }
            column(WareneingangEK_G_1_; WareneingangEK_G[1])
            {
            }
            column(WareneingangEK_G_2_; WareneingangEK_G[2])
            {
            }
            column(WareneingangEK_G_3_; WareneingangEK_G[3])
            {
            }
            column(WareneingangEK_G_7_; WareneingangEK_G[7])
            {
            }
            column(WareneingangVK_G_1_; WareneingangVK_G[1])
            {
            }
            column(WareneingangVK_G_2_; WareneingangVK_G[2])
            {
            }
            column(WareneingangVK_G_3_; WareneingangVK_G[3])
            {
            }
            column(WareneingangVK_G_7_; WareneingangVK_G[7])
            {
            }
            column(Eingangskalk__G__1_; "Eingangskalk%_G"[1])
            {
            }
            column(Eingangskalk__G__2_; "Eingangskalk%_G"[2])
            {
            }
            column(Eingangskalk__G__3_; "Eingangskalk%_G"[3])
            {
            }
            column(Eingangskalk__G__7_; "Eingangskalk%_G"[7])
            {
            }
            column(WareneinganguVK_G_1_; WareneinganguVK_G[1])
            {
            }
            column(WareneinganguVK_G_2_; WareneinganguVK_G[2])
            {
            }
            column(WareneinganguVK_G_3_; WareneinganguVK_G[3])
            {
            }
            column(WareneinganguVK_G_7_; WareneinganguVK_G[7])
            {
            }
            column(EingangsUKalk__G__1_; "EingangsUKalk%_G"[1])
            {
            }
            column(EingangsUKalk__G__2_; "EingangsUKalk%_G"[2])
            {
            }
            column(EingangsUKalk__G__3_; "EingangsUKalk%_G"[3])
            {
            }
            column(EingangsUKalk__G__7_; "EingangsUKalk%_G"[7])
            {
            }
            column(AnfangsbestandME_G_1_; AnfangsbestandME_G[1])
            {
            }
            column(AnfangsbestandME_G_2_; AnfangsbestandME_G[2])
            {
            }
            column(AnfangsbestandME_G_3_; AnfangsbestandME_G[3])
            {
            }
            column(AnfangsbestandEK_G_1_; AnfangsbestandEK_G[1])
            {
            }
            column(AnfangsbestandEK_G_2_; AnfangsbestandEK_G[2])
            {
            }
            column(AnfangsbestandEK_G_3_; AnfangsbestandEK_G[3])
            {
            }
            column(AnfangsbestandVKNetto_G_1_; AnfangsbestandVKNetto_G[1])
            {
            }
            column(AnfangsbestandVKNetto_G_2_; AnfangsbestandVKNetto_G[2])
            {
            }
            column(AnfangsbestandVKNetto_G_3_; AnfangsbestandVKNetto_G[3])
            {
            }
            column(EndbestandME_G_1_; EndbestandME_G[1])
            {
            }
            column(EndbestandEK_G_1_; EndbestandEK_G[1])
            {
            }
            column(EndbestandME_G_2_; EndbestandME_G[2])
            {
            }
            column(EndbestandEK_G_2_; EndbestandEK_G[2])
            {
            }
            column(EndbestandME_G_3_; EndbestandME_G[3])
            {
            }
            column(EndbestandEK_G_3_; EndbestandEK_G[3])
            {
            }
            column(EndbestandVKNetto_G_1_; EndbestandVKNetto_G[1])
            {
            }
            column(EndbestandVKNetto_G_2_; EndbestandVKNetto_G[2])
            {
            }
            column(EndbestandVKNetto_G_3_; EndbestandVKNetto_G[3])
            {
            }
            column(DSBestandME_G_1_; DSBestandME_G[1])
            {
            }
            column(DSBestandME_G_2_; DSBestandME_G[2])
            {
            }
            column(DSBestandME_G_3_; DSBestandME_G[3])
            {
            }
            column(DSBestandME_G_7_; DSBestandME_G[7])
            {
            }
            column(DSBestandEK_G_1_; DSBestandEK_G[1])
            {
            }
            column(DSBestandEK_G_2_; DSBestandEK_G[2])
            {
            }
            column(DSBestandEK_G_3_; DSBestandEK_G[3])
            {
            }
            column(DSBestandEK_G_7_; DSBestandEK_G[7])
            {
            }
            column(DSBestandVKNetto_G_1_; DSBestandVKNetto_G[1])
            {
            }
            column(DSBestandVKNetto_G_2_; DSBestandVKNetto_G[2])
            {
            }
            column(DSBestandVKNetto_G_3_; DSBestandVKNetto_G[3])
            {
            }
            column(DSBestandVKNetto_G_7_; DSBestandVKNetto_G[7])
            {
            }
            column(DSKalkWareneinsatz__G__1_; "DSKalkWareneinsatz%_G"[1])
            {
            }
            column(DSKalkWareneinsatz__G__2_; "DSKalkWareneinsatz%_G"[2])
            {
            }
            column(DSKalkWareneinsatz__G__3_; "DSKalkWareneinsatz%_G"[3])
            {
            }
            column(DSKalkWareneinsatz__G__7_; "DSKalkWareneinsatz%_G"[7])
            {
            }
            column(VerkaufME_G_1_; VerkaufME_G[1])
            {
            }
            column(VerkaufME_G_2_; VerkaufME_G[2])
            {
            }
            column(VerkaufME_G_3_; VerkaufME_G[3])
            {
            }
            column(VerkaufME_G_7_; VerkaufME_G[7])
            {
            }
            column(VerkaufREDME_G_1_; VerkaufREDME_G[1])
            {
            }
            column(VerkaufREDME_G_2_; VerkaufREDME_G[2])
            {
            }
            column(VerkaufREDME_G_3_; VerkaufREDME_G[3])
            {
            }
            column(VerkaufREDME_G_7_; VerkaufREDME_G[7])
            {
            }
            column(VerkaufEK_G_1_; VerkaufEK_G[1])
            {
            }
            column(VerkaufEK_G_2_; VerkaufEK_G[2])
            {
            }
            column(VerkaufEK_G_3_; VerkaufEK_G[3])
            {
            }
            column(VerkaufEK_G_7_; VerkaufEK_G[7])
            {
            }
            column(VerkaufRedEK_G_1_; VerkaufRedEK_G[1])
            {
            }
            column(VerkaufRedEK_G_2_; VerkaufRedEK_G[2])
            {
            }
            column(VerkaufRedEK_G_3_; VerkaufRedEK_G[3])
            {
            }
            column(VerkaufRedEK_G_7_; VerkaufRedEK_G[7])
            {
            }
            column(Verkauf_G_1_; Verkauf_G[1])
            {
            }
            column(Verkauf_G_2_; Verkauf_G[2])
            {
            }
            column(Verkauf_G_3_; Verkauf_G[3])
            {
            }
            column(Verkauf_G_7_; Verkauf_G[7])
            {
            }
            column(VerkaufRed_G_1_; VerkaufRed_G[1])
            {
            }
            column(VerkaufRed_G_2_; VerkaufRed_G[2])
            {
            }
            column(VerkaufRed_G_3_; VerkaufRed_G[3])
            {
            }
            column(VerkaufRed_G_7_; VerkaufRed_G[7])
            {
            }
            column(Red_G_1_; Red_G[1])
            {
            }
            column(Red_G_2_; Red_G[2])
            {
            }
            column(Red_G_3_; Red_G[3])
            {
            }
            column(Red_G_7_; Red_G[7])
            {
            }
            column(Red_VonGes_G__1_; "Red%VonGes_G"[1])
            {
            }
            column(Red_VonGes_G__2_; "Red%VonGes_G"[2])
            {
            }
            column(Red_VonGes_G__3_; "Red%VonGes_G"[3])
            {
            }
            column(Red_VonGes_G__7_; "Red%VonGes_G"[7])
            {
            }
            column(DeckungsbeitragDM_1_; DeckungsbeitragDM[1])
            {
            }
            column(DeckungsbeitragDM_2_; DeckungsbeitragDM[2])
            {
            }
            column(DeckungsbeitragDM_3_; DeckungsbeitragDM[3])
            {
            }
            column(DeckungsbeitragDM_7_; DeckungsbeitragDM[7])
            {
            }
            column(ErzielteKalk__G__1_; "ErzielteKalk%_G"[1])
            {
            }
            column(ErzielteKalk__G__2_; "ErzielteKalk%_G"[2])
            {
            }
            column(ErzielteKalk__G__3_; "ErzielteKalk%_G"[3])
            {
            }
            column(ErzielteKalk__G__7_; "ErzielteKalk%_G"[7])
            {
            }
            column(ErzielterWareneins__G__1_; "ErzielterWareneins%_G"[1])
            {
            }
            column(ErzielterWareneins__G__2_; "ErzielterWareneins%_G"[2])
            {
            }
            column(ErzielterWareneins__G__3_; "ErzielterWareneins%_G"[3])
            {
            }
            column(ErzielterWareneins__G__7_; "ErzielterWareneins%_G"[7])
            {
            }
            column(AbverkaufCount_G___1_; "AbverkaufCount_G%"[1])
            {
            }
            column(AbverkaufCount_G___2_; "AbverkaufCount_G%"[2])
            {
            }
            column(AbverkaufCount_G___3_; "AbverkaufCount_G%"[3])
            {
            }
            column(AbverkaufCount_G___7_; "AbverkaufCount_G%"[7])
            {
            }
            column(AbverkaufGesEK__G__1_; "AbverkaufGesEK%_G"[1])
            {
            }
            column(AbverkaufGesEK__G__2_; "AbverkaufGesEK%_G"[2])
            {
            }
            column(AbverkaufGesEK__G__3_; "AbverkaufGesEK%_G"[3])
            {
            }
            column(AbverkaufGesEK__G__7_; "AbverkaufGesEK%_G"[7])
            {
            }
            column(LUGME_G_1_; LUGME_G[1])
            {
            }
            column(LUGME_G_2_; LUGME_G[2])
            {
            }
            column(LUGME_G_3_; LUGME_G[3])
            {
            }
            column(LUGME_G_7_; LUGME_G[7])
            {
            }
            column(MWGText_G_1_; MWGText_G[1])
            {
            }
            column(MWGText_G_2_; MWGText_G[2])
            {
            }
            column(MWGText_G_3_; MWGText_G[3])
            {
            }
            column(MWGText_G_5_; MWGText_G[5])
            {
            }
            column(WareneingangME_G_5_; WareneingangME_G[5])
            {
            }
            column(WareneingangEK_G_5_; WareneingangEK_G[5])
            {
            }
            column(WareneingangVK_G_5_; WareneingangVK_G[5])
            {
            }
            column(Eingangskalk__G__5_; "Eingangskalk%_G"[5])
            {
            }
            column(WareneinganguVK_G_5_; WareneinganguVK_G[5])
            {
            }
            column(EingangsUKalk__G__5_; "EingangsUKalk%_G"[5])
            {
            }
            column(AnfangsbestandME_G_5_; AnfangsbestandME_G[5])
            {
            }
            column(AnfangsbestandEK_G_5_; AnfangsbestandEK_G[5])
            {
            }
            column(AnfangsbestandVKNetto_G_5_; AnfangsbestandVKNetto_G[5])
            {
            }
            column(EndbestandME_G_5_; EndbestandME_G[5])
            {
            }
            column(EndbestandEK_G_5_; EndbestandEK_G[5])
            {
            }
            column(EndbestandVKNetto_G_5_; EndbestandVKNetto_G[5])
            {
            }
            column(DSBestandME_G_5_; DSBestandME_G[5])
            {
            }
            column(DSBestandEK_G_5_; DSBestandEK_G[5])
            {
            }
            column(DSBestandVKNetto_G_5_; DSBestandVKNetto_G[5])
            {
            }
            column(DSKalkWareneinsatz__G__5_; "DSKalkWareneinsatz%_G"[5])
            {
            }
            column(VerkaufME_G_5_; VerkaufME_G[5])
            {
            }
            column(VerkaufREDME_G_5_; VerkaufREDME_G[5])
            {
            }
            column(VerkaufEK_G_5_; VerkaufEK_G[5])
            {
            }
            column(VerkaufRedEK_G_5_; VerkaufRedEK_G[5])
            {
            }
            column(Verkauf_G_5_; Verkauf_G[5])
            {
            }
            column(VerkaufRed_G_5_; VerkaufRed_G[5])
            {
            }
            column(Red_G_5_; Red_G[5])
            {
            }
            column(Red_VonGes_G__5_; "Red%VonGes_G"[5])
            {
            }
            column(DeckungsbeitragDM_5_; DeckungsbeitragDM[5])
            {
            }
            column(ErzielteKalk__G__5_; "ErzielteKalk%_G"[5])
            {
            }
            column(ErzielterWareneins__G__5_; "ErzielterWareneins%_G"[5])
            {
            }
            column(AbverkaufCount_G___5_; "AbverkaufCount_G%"[5])
            {
            }
            column(AbverkaufGesEK__G__5_; "AbverkaufGesEK%_G"[5])
            {
            }
            column(LUGME_G_5_; LUGME_G[5])
            {
            }
            column(MWGText_G_6_; MWGText_G[6])
            {
            }
            column(WareneingangME_G_6_; WareneingangME_G[6])
            {
            }
            column(WareneingangEK_G_6_; WareneingangEK_G[6])
            {
            }
            column(WareneingangVK_G_6_; WareneingangVK_G[6])
            {
            }
            column(Eingangskalk__G__6_; "Eingangskalk%_G"[6])
            {
            }
            column(WareneinganguVK_G_6_; WareneinganguVK_G[6])
            {
            }
            column(EingangsUKalk__G__6_; "EingangsUKalk%_G"[6])
            {
            }
            column(AnfangsbestandME_G_6_; AnfangsbestandME_G[6])
            {
            }
            column(AnfangsbestandEK_G_6_; AnfangsbestandEK_G[6])
            {
            }
            column(AnfangsbestandVKNetto_G_6_; AnfangsbestandVKNetto_G[6])
            {
            }
            column(EndbestandME_G_6_; EndbestandME_G[6])
            {
            }
            column(EndbestandEK_G_6_; EndbestandEK_G[6])
            {
            }
            column(EndbestandVKNetto_G_6_; EndbestandVKNetto_G[6])
            {
            }
            column(DSBestandME_G_6_; DSBestandME_G[6])
            {
            }
            column(DSBestandEK_G_6_; DSBestandEK_G[6])
            {
            }
            column(DSBestandVKNetto_G_6_; DSBestandVKNetto_G[6])
            {
            }
            column(DSKalkWareneinsatz__G__6_; "DSKalkWareneinsatz%_G"[6])
            {
            }
            column(VerkaufME_G_6_; VerkaufME_G[6])
            {
            }
            column(VerkaufREDME_G_6_; VerkaufREDME_G[6])
            {
            }
            column(VerkaufEK_G_6_; VerkaufEK_G[6])
            {
            }
            column(VerkaufRedEK_G_6_; VerkaufRedEK_G[6])
            {
            }
            column(Verkauf_G_6_; Verkauf_G[6])
            {
            }
            column(VerkaufRed_G_6_; VerkaufRed_G[6])
            {
            }
            column(Red_G_6_; Red_G[6])
            {
            }
            column(Red_VonGes_G__6_; "Red%VonGes_G"[6])
            {
            }
            column(DeckungsbeitragDM_6_; DeckungsbeitragDM[6])
            {
            }
            column(ErzielteKalk__G__6_; "ErzielteKalk%_G"[6])
            {
            }
            column(ErzielterWareneins__G__6_; "ErzielterWareneins%_G"[6])
            {
            }
            column(AbverkaufCount_G___6_; "AbverkaufCount_G%"[6])
            {
            }
            column(AbverkaufGesEK__G__6_; "AbverkaufGesEK%_G"[6])
            {
            }
            column(LUGME_G_6_; LUGME_G[6])
            {
            }
            column(MWGText_G_4_; MWGText_G[4])
            {
            }
            column(WareneingangME_G_4_; WareneingangME_G[4])
            {
            }
            column(WareneingangEK_G_4_; WareneingangEK_G[4])
            {
            }
            column(WareneingangVK_G_4_; WareneingangVK_G[4])
            {
            }
            column(Eingangskalk__G__4_; "Eingangskalk%_G"[4])
            {
            }
            column(WareneinganguVK_G_4_; WareneinganguVK_G[4])
            {
            }
            column(EingangsUKalk__G__4_; "EingangsUKalk%_G"[4])
            {
            }
            column(AnfangsbestandME_G_4_; AnfangsbestandME_G[4])
            {
            }
            column(AnfangsbestandEK_G_4_; AnfangsbestandEK_G[4])
            {
            }
            column(AnfangsbestandVKNetto_G_4_; AnfangsbestandVKNetto_G[4])
            {
            }
            column(EndbestandME_G_4_; EndbestandME_G[4])
            {
            }
            column(EndbestandEK_G_4_; EndbestandEK_G[4])
            {
            }
            column(EndbestandVKNetto_G_4_; EndbestandVKNetto_G[4])
            {
            }
            column(DSBestandME_G_4_; DSBestandME_G[4])
            {
            }
            column(DSBestandEK_G_4_; DSBestandEK_G[4])
            {
            }
            column(DSBestandVKNetto_G_4_; DSBestandVKNetto_G[4])
            {
            }
            column(DSKalkWareneinsatz__G__4_; "DSKalkWareneinsatz%_G"[4])
            {
            }
            column(VerkaufME_G_4_; VerkaufME_G[4])
            {
            }
            column(VerkaufREDME_G_4_; VerkaufREDME_G[4])
            {
            }
            column(VerkaufEK_G_4_; VerkaufEK_G[4])
            {
            }
            column(VerkaufRedEK_G_4_; VerkaufRedEK_G[4])
            {
            }
            column(Verkauf_G_4_; Verkauf_G[4])
            {
            }
            column(VerkaufRed_G_4_; VerkaufRed_G[4])
            {
            }
            column(Red_G_4_; Red_G[4])
            {
            }
            column(Red_VonGes_G__4_; "Red%VonGes_G"[4])
            {
            }
            column(DeckungsbeitragDM_4_; DeckungsbeitragDM[4])
            {
            }
            column(ErzielteKalk__G__4_; "ErzielteKalk%_G"[4])
            {
            }
            column(ErzielterWareneins__G__4_; "ErzielterWareneins%_G"[4])
            {
            }
            column(AbverkaufCount_G___4_; "AbverkaufCount_G%"[4])
            {
            }
            column(AbverkaufGesEK__G__4_; "AbverkaufGesEK%_G"[4])
            {
            }
            column(LUGME_G_4_; LUGME_G[4])
            {
            }
            column(Example_EvaluationCaption; Example_EvaluationCaptionLbl)
            {
            }
            column(BEDAV_Microsoft_Dynamics_NAV_FashionCaption; BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl)
            {
            }
            column(Vendor_KERCaption; Vendor_KERCaptionLbl)
            {
            }
            column(Vendor_Evaluation_over_all_indicatorsCaption; Vendor_Evaluation_over_all_indicatorsCaptionLbl)
            {
            }
            column(over_a_selectable_period_Caption; over_a_selectable_period_CaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(FilterCaption; FilterCaptionLbl)
            {
            }
            column(TotalCaption; TotalCaptionLbl)
            {
            }
            column(Purchase_Qty_Caption; Purchase_Qty_CaptionLbl)
            {
            }
            column(Purchase_Value_CostCaption; Purchase_Value_CostCaptionLbl)
            {
            }
            column(Purchase_Value_NetCaption; Purchase_Value_NetCaptionLbl)
            {
            }
            column(Purch__Calc___Caption; Purch__Calc___CaptionLbl)
            {
            }
            column(Purch__Orig__Value_NetCaption; Purch__Orig__Value_NetCaptionLbl)
            {
            }
            column(Orig__Purch__CalcCaption; Orig__Purch__CalcCaptionLbl)
            {
            }
            column(Init__Inventory_Qty_Caption; Init__Inventory_Qty_CaptionLbl)
            {
            }
            column(Init__Inv__Value__Cost_Caption; Init__Inv__Value__Cost_CaptionLbl)
            {
            }
            column(Init__Inventory_Value_NetCaption; Init__Inventory_Value_NetCaptionLbl)
            {
            }
            column(End__Inventory_Qty_Caption; End__Inventory_Qty_CaptionLbl)
            {
            }
            column(End__Inventory_Value__Cost_Caption; End__Inventory_Value__Cost_CaptionLbl)
            {
            }
            column(End__Inventory_Value_NetCaption; End__Inventory_Value_NetCaptionLbl)
            {
            }
            column(Av__Inventory_Qty_Caption; Av__Inventory_Qty_CaptionLbl)
            {
            }
            column(Av__Inv__Value_CostCaption; Av__Inv__Value_CostCaptionLbl)
            {
            }
            column(Av__Inv__Value_NetCaption; Av__Inv__Value_NetCaptionLbl)
            {
            }
            column(Average_Calc___Caption; Average_Calc___CaptionLbl)
            {
            }
            column(Sale_Qty_Caption; Sale_Qty_CaptionLbl)
            {
            }
            column(Sale_disc__Qty_Caption; Sale_disc__Qty_CaptionLbl)
            {
            }
            column(Sale_Value__Cost_Caption; Sale_Value__Cost_CaptionLbl)
            {
            }
            column(Sales_disc__Value__Cost_Caption; Sales_disc__Value__Cost_CaptionLbl)
            {
            }
            column(Sale_ValueCaption; Sale_ValueCaptionLbl)
            {
            }
            column(Sale_disc__ValueCaption; Sale_disc__ValueCaptionLbl)
            {
            }
            column(Discount_AmountCaption; Discount_AmountCaptionLbl)
            {
            }
            column(Discount__Caption; Discount__CaptionLbl)
            {
            }
            column(Gross_ProfitCaption; Gross_ProfitCaptionLbl)
            {
            }
            column(Real__Calc___Caption; Real__Calc___CaptionLbl)
            {
            }
            column(Real__Cost_of_Sales__Caption; Real__Cost_of_Sales__CaptionLbl)
            {
            }
            column(Sale_Down__Caption; Sale_Down__CaptionLbl)
            {
            }
            column(Sale_Down_Value__Cost___Caption; Sale_Down_Value__Cost___CaptionLbl)
            {
            }
            column(RIT_Qty_Caption; RIT_Qty_CaptionLbl)
            {
            }
            column(Main_WaregroupCaption; Main_WaregroupCaptionLbl)
            {
            }
            column(Integer_Number; Number)
            {
            }

            trigger OnAfterGetRecord()
            begin
                CalcSumValues();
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
                    field("Start Date"; StartDate_G)
                    {
                        Caption = 'Starting Date';
                    }
                    field("End Date"; EndDate_G)
                    {
                        Caption = 'Ending Date';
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

    var
        ValueEntry_GT: Record "Value Entry";
        VATPostSetup_GT: Record "VAT Posting Setup";
        FashionStatistic_GT: Record "Fashion Statistic";
        AnZWarenGr_G: Integer;
        Days_G: Integer;
        Window_G: Dialog;
        Count_G: Integer;
        z_G: Integer;
        MWGText_G: array[7] of Text[100];
        EndDate_G: Date;
        "EingangsUKalk%_G": array[7] of Decimal;
        NettoUVK_G: Decimal;
        i_G: Integer;
        NettoVk_G: Decimal;
        StartDate_G: Date;
        WareneingangME_G: array[7] of Decimal;
        WareneingangEK_G: array[7] of Decimal;
        WareneingangVK_G: array[7] of Decimal;
        WareneinganguVK_G: array[7] of Decimal;
        "Eingangskalk%_G": array[7] of Decimal;
        "KalkWareneinsatz%_G": array[7] of Decimal;
        AnfangsbestandME_G: array[7] of Decimal;
        AnfangsbestandVKNetto_G: array[7] of Decimal;
        AnfangsbestandUVKNetto_G: array[7] of Decimal;
        AnfangsbestandEK_G: array[7] of Decimal;
        EndbestandME_G: array[7] of Decimal;
        EndbestandEK_G: array[7] of Decimal;
        EndbestandVKNetto_G: array[7] of Decimal;
        EndbestanduVKNetto_G: array[7] of Decimal;
        DSBestandME_G: array[7] of Decimal;
        DSBestandEK_G: array[7] of Decimal;
        DSBestandVKNetto_G: array[7] of Decimal;
        "DSKalkWareneinsatz%_G": array[7] of Decimal;
        DSKalk_G: array[7] of Decimal;
        "AnteilRedBest%_G": array[7] of Decimal;
        LUGME_G: array[7] of Decimal;
        VerkaufME_G: array[7] of Decimal;
        VerkaufREDME_G: array[7] of Decimal;
        VerkaufEK_G: array[7] of Decimal;
        VerkaufRedEK_G: array[7] of Decimal;
        Verkauf_G: array[7] of Decimal;
        VerkaufRed_G: array[7] of Decimal;
        Red_G: array[7] of Decimal;
        "Red%VonGes_G": array[7] of Decimal;
        "ErzielteKalk%_G": array[7] of Decimal;
        "ErzielterWareneins%_G": array[7] of Decimal;
        DeckungsbeitragDM: array[7] of Decimal;
        "Deckungsbeitrag%": array[7] of Decimal;
        "AbverkaufCount_G%": array[7] of Decimal;
        "AbverkaufGesEK%_G": array[7] of Decimal;
        "AbverkaufGesNettoVk%_G": array[7] of Decimal;
        Example_EvaluationCaptionLbl: Label 'Example Evaluation';
        BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl: Label 'BEDAV Microsoft Dynamics NAV Fashion';
        Vendor_KERCaptionLbl: Label 'Vendor KER';
        Vendor_Evaluation_over_all_indicatorsCaptionLbl: Label 'Vendor Evaluation over all indicators';
        over_a_selectable_period_CaptionLbl: Label 'over a selectable period.';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        FilterCaptionLbl: Label 'Filter';
        TotalCaptionLbl: Label 'Total';
        Purchase_Qty_CaptionLbl: Label 'Purchase Qty.';
        Purchase_Value_CostCaptionLbl: Label 'Purchase Value Cost';
        Purchase_Value_NetCaptionLbl: Label 'Purchase Value Net';
        Purch__Calc___CaptionLbl: Label 'Purch. Calc. %';
        Purch__Orig__Value_NetCaptionLbl: Label 'Purch. Orig. Value Net';
        Orig__Purch__CalcCaptionLbl: Label 'Orig. Purch.-Calc';
        Init__Inventory_Qty_CaptionLbl: Label 'Init. Inventory Qty.';
        Init__Inv__Value__Cost_CaptionLbl: Label 'Init. Inv. Value (Cost)';
        Init__Inventory_Value_NetCaptionLbl: Label 'Init. Inventory Value Net';
        End__Inventory_Qty_CaptionLbl: Label 'End. Inventory Qty.';
        End__Inventory_Value__Cost_CaptionLbl: Label 'End. Inventory Value (Cost)';
        End__Inventory_Value_NetCaptionLbl: Label 'End. Inventory Value Net';
        Av__Inventory_Qty_CaptionLbl: Label 'Av. Inventory Qty.';
        Av__Inv__Value_CostCaptionLbl: Label 'Av. Inv. Value Cost';
        Av__Inv__Value_NetCaptionLbl: Label 'Av. Inv. Value Net';
        Average_Calc___CaptionLbl: Label 'Average Calc. %';
        Sale_Qty_CaptionLbl: Label 'Sale Qty.';
        Sale_disc__Qty_CaptionLbl: Label 'Sale disc. Qty.';
        Sale_Value__Cost_CaptionLbl: Label 'Sale Value (Cost)';
        Sales_disc__Value__Cost_CaptionLbl: Label 'Sales disc. Value (Cost)';
        Sale_ValueCaptionLbl: Label 'Sale Value';
        Sale_disc__ValueCaptionLbl: Label 'Sale disc. Value';
        Discount_AmountCaptionLbl: Label 'Discount Amount';
        Discount__CaptionLbl: Label 'Discount %';
        Gross_ProfitCaptionLbl: Label 'Gross Profit';
        Real__Calc___CaptionLbl: Label 'Real. Calc. %';
        Real__Cost_of_Sales__CaptionLbl: Label 'Real. Cost of Sales %';
        Sale_Down__CaptionLbl: Label 'Sale Down %';
        Sale_Down_Value__Cost___CaptionLbl: Label 'Sale Down Value (Cost) %';
        RIT_Qty_CaptionLbl: Label 'RIT Qty.';
        Main_WaregroupCaptionLbl: Label 'Main Waregroup';

    [Scope('OnPrem')]
    procedure CalcInventory(P_P: Integer; AnfDat_P: Date; EndDat_P: Date)
    begin
        // Anf.Bestand
        FashionStatistic_GT.SetFilter(ItemFT, Item."No.");
        FashionStatistic_GT.SetRange(DateFT);
        FashionStatistic_GT.SetFilter(DateFT, Format(CalcDate('<-1T>', AnfDat_P)));
        FashionStatistic_GT.CalcFields("Inventory Quantity", "Inventory Value (Cost)");

        AnfangsbestandME_G[P_P] := FashionStatistic_GT."Inventory Quantity" + AnfangsbestandME_G[P_P];
        AnfangsbestandEK_G[P_P] := FashionStatistic_GT."Inventory Value (Cost)" + AnfangsbestandEK_G[P_P];
        AnfangsbestandVKNetto_G[P_P] := (FashionStatistic_GT."Inventory Quantity" * NettoVk_G) + AnfangsbestandVKNetto_G[P_P];
        AnfangsbestandUVKNetto_G[P_P] := (FashionStatistic_GT."Inventory Quantity" * NettoUVK_G) + AnfangsbestandUVKNetto_G[P_P];

        // Endbestand
        FashionStatistic_GT.SetRange(DateFT);
        FashionStatistic_GT.SetRange(DateFT, EndDat_P);
        FashionStatistic_GT.CalcFields("Inventory Quantity", "Inventory Value (Cost)");
        EndbestandME_G[P_P] := FashionStatistic_GT."Inventory Quantity" + EndbestandME_G[P_P];
        EndbestandEK_G[P_P] := FashionStatistic_GT."Inventory Value (Cost)" + EndbestandEK_G[P_P];
        EndbestandVKNetto_G[P_P] := (FashionStatistic_GT."Inventory Quantity" * NettoVk_G) + EndbestandVKNetto_G[P_P];
        EndbestanduVKNetto_G[P_P] := (FashionStatistic_GT."Inventory Quantity" * NettoUVK_G) + EndbestanduVKNetto_G[P_P];

        // Durchschnitte berechnen
        DSBestandME_G[P_P] := (AnfangsbestandME_G[P_P] + EndbestandME_G[P_P]) / 2;
        DSBestandEK_G[P_P] := (AnfangsbestandEK_G[P_P] + EndbestandEK_G[P_P]) / 2;
        DSBestandVKNetto_G[P_P] := (AnfangsbestandVKNetto_G[P_P] + EndbestandVKNetto_G[P_P]) / 2;
        if DSBestandEK_G[P_P] <> 0 then
            "DSKalkWareneinsatz%_G"[P_P] := (DSBestandVKNetto_G[P_P] / DSBestandEK_G[P_P] * 100) - 100
        else
            "DSKalkWareneinsatz%_G"[P_P] := 0;

        if DSBestandVKNetto_G[P_P] <> 0 then
            DSKalk_G[P_P] := DSBestandEK_G[P_P] / DSBestandVKNetto_G[P_P] * 100
        else
            DSKalk_G[P_P] := 0;
    end;

    [Scope('OnPrem')]
    procedure CalcMonthValues(P_P: Integer; AnfDat_P: Date; EndDat_P: Date)
    begin
        Item.SetRange("Date Filter");
        Item.SetRange("Date Filter", AnfDat_P, EndDat_P);

        Item.CalcFields("Positive Adjmt. (Qty.)", "Negative Adjmt. (Qty.)",
        "Positive Adjmt. (LCY)", "Negative Adjmt. (LCY)", "Transferred (Qty.)", "Transferred (LCY)");

        FashionStatistic_GT.SetFilter(ItemFT, Item."No.");
        FashionStatistic_GT.SetRange(DateFT);
        FashionStatistic_GT.SetRange(DateFT, AnfDat_P, EndDat_P);
        FashionStatistic_GT.CalcFields("Sale Quantity", "Purchase Quantity", "Sale Value (Cost)", "Sale Value Net", "Purchase Value (Cost)");

        WareneingangME_G[P_P] := FashionStatistic_GT."Purchase Quantity" + Item."Positive Adjmt. (Qty.)" -
                           Item."Negative Adjmt. (Qty.)" + Item."Transferred (Qty.)" +
                           WareneingangME_G[P_P];
        WareneingangEK_G[P_P] := FashionStatistic_GT."Purchase Value (Cost)" + Item."Positive Adjmt. (LCY)" -
                             Item."Negative Adjmt. (LCY)" + Item."Transferred (LCY)" +
                             WareneingangEK_G[P_P];

        WareneingangVK_G[P_P] := ((FashionStatistic_GT."Purchase Quantity" + Item."Positive Adjmt. (Qty.)" -
                               Item."Negative Adjmt. (Qty.)" + Item."Transferred (Qty.)") *
                               NettoVk_G) + WareneingangVK_G[P_P];

        WareneinganguVK_G[P_P] := ((FashionStatistic_GT."Purchase Quantity" + Item."Positive Adjmt. (Qty.)" -
                               Item."Negative Adjmt. (Qty.)" + Item."Transferred (Qty.)") *
                               NettoUVK_G) + WareneinganguVK_G[P_P];

        VerkaufME_G[P_P] := FashionStatistic_GT."Sale Quantity" + VerkaufME_G[P_P];
        VerkaufEK_G[P_P] := FashionStatistic_GT."Sale Value (Cost)" + VerkaufEK_G[P_P];
        Verkauf_G[P_P] := FashionStatistic_GT."Sale Value Net" + Verkauf_G[P_P];

        if VerkaufEK_G[P_P] <> 0 then
            "ErzielteKalk%_G"[P_P] := Round(Verkauf_G[P_P] / VerkaufEK_G[P_P] * 100) - 100
        else
            "ErzielteKalk%_G"[P_P] := 0;

        if Verkauf_G[P_P] <> 0 then
            "ErzielterWareneins%_G"[P_P] := Round(VerkaufEK_G[P_P] / Verkauf_G[P_P] * 100)
        else
            "ErzielterWareneins%_G"[P_P] := 0;

        DeckungsbeitragDM[P_P] := Verkauf_G[P_P] - VerkaufEK_G[P_P];

        if (WareneingangME_G[P_P] + AnfangsbestandME_G[P_P]) <> 0 then
            "AbverkaufCount_G%"[P_P] := VerkaufME_G[P_P] / (WareneingangME_G[P_P] + AnfangsbestandME_G[P_P]) * 100
        else
            "AbverkaufCount_G%"[P_P] := 0;
        if (WareneingangEK_G[P_P] + AnfangsbestandEK_G[P_P]) <> 0 then
            "AbverkaufGesEK%_G"[P_P] := VerkaufEK_G[P_P] / (WareneingangEK_G[P_P] + AnfangsbestandEK_G[P_P]) * 100
        else
            "AbverkaufGesEK%_G"[P_P] := 0;
        if WareneingangEK_G[P_P] <> 0 then
            "Eingangskalk%_G"[P_P] := (WareneingangVK_G[P_P] / WareneingangEK_G[P_P] * 100) - 100
        else
            "Eingangskalk%_G"[P_P] := 0;

        if WareneingangEK_G[P_P] <> 0 then
            "EingangsUKalk%_G"[P_P] := (WareneinganguVK_G[P_P] / WareneingangEK_G[P_P] * 100) - 100
        else
            "EingangsUKalk%_G"[P_P] := 0;

        if DSBestandME_G[P_P] <> 0 then
            LUGME_G[P_P] := Round((VerkaufME_G[P_P] / Days_G * 364) / DSBestandME_G[P_P])
        else
            LUGME_G[P_P] := 0;

        // Reduzierte Werte errechnen
        ValueEntry_GT.SetCurrentKey("Item No.", "Item Ledger Entry Type", "Entry Type", "Item Charge No.",
                         "Location Code", "Variant Code", "Expected Cost", "Posting Date");
        ValueEntry_GT.SetRange("Item No.", Item."No.");
        ValueEntry_GT.SetRange("Item Ledger Entry Type", ValueEntry_GT."Item Ledger Entry Type"::Sale);
        ValueEntry_GT.SetRange("Posting Date", AnfDat_P, EndDat_P);
        ValueEntry_GT.SetFilter("Discount Amount", '<>%1', 0);
        if Item.GetFilter("Location Filter") <> '' then
            ValueEntry_GT.SetFilter("Location Code", Item.GetFilter("Location Filter"))
        else
            ValueEntry_GT.SetRange("Location Code");

        if ValueEntry_GT.Find('-') then
            repeat
                VerkaufREDME_G[P_P] := VerkaufREDME_G[P_P] + ValueEntry_GT."Invoiced Quantity" * -1;
                VerkaufRedEK_G[P_P] := VerkaufRedEK_G[P_P] + ValueEntry_GT."Cost Amount (Actual)" * -1;
                VerkaufRed_G[P_P] := VerkaufRed_G[P_P] + ValueEntry_GT."Sales Amount (Actual)";
                Red_G[P_P] := Red_G[P_P] + ValueEntry_GT."Discount Amount" * -1;
            until ValueEntry_GT.Next() = 0;

        if Verkauf_G[P_P] <> 0 then
            "Red%VonGes_G"[P_P] := Round(Red_G[P_P] / Verkauf_G[P_P] * 100)
        else
            "Red%VonGes_G"[P_P] := 0;
    end;

    [Scope('OnPrem')]
    procedure CalcSumValues()
    begin
        WareneingangME_G[7] := WareneingangME_G[1] + WareneingangME_G[2] + WareneingangME_G[3] +
                           WareneingangME_G[4] + WareneingangME_G[5] + WareneingangME_G[6];
        WareneingangEK_G[7] := WareneingangEK_G[1] + WareneingangEK_G[2] + WareneingangEK_G[3] +
                             WareneingangEK_G[4] + WareneingangEK_G[5] + WareneingangEK_G[6];
        WareneingangVK_G[7] := WareneingangVK_G[1] + WareneingangVK_G[2] + WareneingangVK_G[3] +
                             WareneingangVK_G[4] + WareneingangVK_G[5] + WareneingangVK_G[6];
        WareneinganguVK_G[7] := WareneinganguVK_G[1] + WareneinganguVK_G[2] + WareneinganguVK_G[3] +
                              WareneinganguVK_G[4] + WareneinganguVK_G[5] + WareneinganguVK_G[6];
        VerkaufME_G[7] := VerkaufME_G[1] + VerkaufME_G[2] + VerkaufME_G[3] +
                      VerkaufME_G[4] + VerkaufME_G[5] + VerkaufME_G[6];
        VerkaufREDME_G[7] := VerkaufREDME_G[1] + VerkaufREDME_G[2] + VerkaufREDME_G[3] +
                         VerkaufREDME_G[4] + VerkaufREDME_G[5] + VerkaufREDME_G[6];
        VerkaufEK_G[7] := VerkaufEK_G[1] + VerkaufEK_G[2] + VerkaufEK_G[3] +
                        VerkaufEK_G[4] + VerkaufEK_G[5] + VerkaufEK_G[6];
        VerkaufRedEK_G[7] := VerkaufRedEK_G[1] + VerkaufRedEK_G[2] + VerkaufRedEK_G[3] +
                           VerkaufRedEK_G[4] + VerkaufRedEK_G[5] + VerkaufRedEK_G[6];
        Verkauf_G[7] := Verkauf_G[1] + Verkauf_G[2] + Verkauf_G[3] +
                      Verkauf_G[4] + Verkauf_G[5] + Verkauf_G[6];
        VerkaufRed_G[7] := VerkaufRed_G[1] + VerkaufRed_G[2] + VerkaufRed_G[3] +
                         VerkaufRed_G[4] + VerkaufRed_G[5] + VerkaufRed_G[6];
        Red_G[7] := Red_G[1] + Red_G[2] + Red_G[3] +
                  Red_G[4] + Red_G[5] + Red_G[6];
        DeckungsbeitragDM[7] := DeckungsbeitragDM[1] + DeckungsbeitragDM[2] + DeckungsbeitragDM[3] +
                              DeckungsbeitragDM[4] + DeckungsbeitragDM[5] + DeckungsbeitragDM[6];

        if Verkauf_G[7] <> 0 then
            "Red%VonGes_G"[7] := Round(Red_G[7] / Verkauf_G[7] * 100)
        else
            "Red%VonGes_G"[7] := 0;

        if VerkaufEK_G[7] <> 0 then
            "ErzielteKalk%_G"[7] := Round(Verkauf_G[7] / VerkaufEK_G[7] * 100) - 100
        else
            "ErzielteKalk%_G"[7] := 0;

        if Verkauf_G[7] <> 0 then
            "ErzielterWareneins%_G"[7] := Round(VerkaufEK_G[7] / Verkauf_G[7] * 100)
        else
            "ErzielterWareneins%_G"[7] := 0;

        DeckungsbeitragDM[7] := Verkauf_G[7] - VerkaufEK_G[7];

        if (WareneingangME_G[7] + AnfangsbestandME_G[1] + AnfangsbestandME_G[2] +
            +AnfangsbestandME_G[3] + AnfangsbestandME_G[4] + AnfangsbestandME_G[5] + AnfangsbestandME_G[6]) <> 0
        then
            "AbverkaufCount_G%"[7] := (VerkaufME_G[7]) /
                                    (WareneingangME_G[7] + AnfangsbestandME_G[1] + AnfangsbestandME_G[2] +
                                     WareneingangME_G[3] + AnfangsbestandME_G[4] +
                                     AnfangsbestandME_G[5] + AnfangsbestandME_G[6]) * 100
        else
            "AbverkaufCount_G%"[7] := 0;

        if (WareneingangEK_G[7] + AnfangsbestandEK_G[1] + AnfangsbestandEK_G[2] + AnfangsbestandEK_G[3] +
            AnfangsbestandEK_G[4] + AnfangsbestandEK_G[5] + AnfangsbestandEK_G[6]) <> 0
        then
            "AbverkaufGesEK%_G"[7] := (VerkaufEK_G[7]) /
                                    (WareneingangEK_G[7] + AnfangsbestandEK_G[1] + AnfangsbestandEK_G[2] + AnfangsbestandEK_G[3] +
                                     AnfangsbestandEK_G[4] + AnfangsbestandEK_G[5] + AnfangsbestandEK_G[6]) * 100
        else
            "AbverkaufGesEK%_G"[7] := 0;

        if WareneingangEK_G[7] <> 0 then
            "Eingangskalk%_G"[7] := (WareneingangVK_G[7] / WareneingangEK_G[7] * 100) - 100
        else
            "Eingangskalk%_G"[7] := 0;

        if WareneingangEK_G[7] <> 0 then
            "EingangsUKalk%_G"[7] := (WareneinganguVK_G[7] / WareneingangEK_G[7] * 100) - 100
        else
            "EingangsUKalk%_G"[7] := 0;

        // Durchschnitte berechnen
        DSBestandME_G[7] := Round(((AnfangsbestandME_G[1] + EndbestandME_G[1]) / 2 +
                        (AnfangsbestandME_G[2] + EndbestandME_G[2]) / 2 +
                        (AnfangsbestandME_G[3] + EndbestandME_G[3]) / 2 +
                        (AnfangsbestandME_G[4] + EndbestandME_G[4]) / 2 +
                        (AnfangsbestandME_G[5] + EndbestandME_G[5]) / 2 +
                        (AnfangsbestandME_G[6] + EndbestandME_G[6]) / 2) / AnZWarenGr_G);
        DSBestandEK_G[7] := Round(((AnfangsbestandEK_G[1] + EndbestandEK_G[1]) / 2 +
                          (AnfangsbestandEK_G[2] + EndbestandEK_G[2]) / 2 +
                          (AnfangsbestandEK_G[3] + EndbestandEK_G[3]) / 2 +
                          (AnfangsbestandEK_G[4] + EndbestandEK_G[4]) / 2 +
                          (AnfangsbestandEK_G[5] + EndbestandEK_G[5]) / 2 +
                          (AnfangsbestandEK_G[6] + EndbestandEK_G[6]) / 2) / AnZWarenGr_G);

        DSBestandVKNetto_G[7] := Round(((AnfangsbestandVKNetto_G[1] + EndbestandVKNetto_G[1]) / 2 +
                             (AnfangsbestandVKNetto_G[2] + EndbestandVKNetto_G[2]) / 2 +
                             (AnfangsbestandVKNetto_G[3] + EndbestandVKNetto_G[3]) / 2 +
                             (AnfangsbestandVKNetto_G[4] + EndbestandVKNetto_G[4]) / 2 +
                             (AnfangsbestandVKNetto_G[5] + EndbestandVKNetto_G[5]) / 2 +
                             (AnfangsbestandVKNetto_G[6] + EndbestandVKNetto_G[6]) / 2) / AnZWarenGr_G);

        if DSBestandEK_G[7] <> 0 then
            "DSKalkWareneinsatz%_G"[7] := (DSBestandVKNetto_G[7] / DSBestandEK_G[7] * 100) - 100
        else
            "DSKalkWareneinsatz%_G"[7] := 0;

        if DSBestandVKNetto_G[7] <> 0 then
            DSKalk_G[7] := DSBestandEK_G[7] / DSBestandVKNetto_G[7] * 100
        else
            DSKalk_G[7] := 0;

        if DSBestandME_G[7] <> 0 then
            LUGME_G[7] := Round((VerkaufME_G[7] / Days_G * 364 / AnZWarenGr_G) / DSBestandME_G[7])
        else
            LUGME_G[7] := 0;
    end;

    [Scope('OnPrem')]
    procedure CalcValuesForSumList()
    var
        P_L: Integer;
    begin
        for P_L := 1 to 3 do begin
            if Verkauf_G[P_L] <> 0 then
                "Red%VonGes_G"[P_L] := Round(Red_G[P_L] / Verkauf_G[P_L] * 100)
            else
                "Red%VonGes_G"[P_L] := 0;

            if DSBestandME_G[P_L] <> 0 then
                LUGME_G[P_L] := Round((VerkaufME_G[P_L] / Days_G * 364) / DSBestandME_G[P_L])
            else
                LUGME_G[P_L] := 0;

            if WareneingangEK_G[P_L] <> 0 then
                "Eingangskalk%_G"[P_L] := (WareneingangVK_G[P_L] / WareneingangEK_G[P_L] * 100) - 100
            else
                "Eingangskalk%_G"[P_L] := 0;

            if WareneingangEK_G[P_L] <> 0 then
                "EingangsUKalk%_G"[P_L] := (WareneinganguVK_G[P_L] / WareneingangEK_G[P_L] * 100) - 100
            else
                "EingangsUKalk%_G"[P_L] := 0;

            if DSBestandEK_G[P_L] <> 0 then
                "DSKalkWareneinsatz%_G"[P_L] := (DSBestandVKNetto_G[P_L] / DSBestandEK_G[P_L] * 100) - 100
            else
                "DSKalkWareneinsatz%_G"[P_L] := 0;

            if VerkaufEK_G[P_L] <> 0 then
                "ErzielteKalk%_G"[P_L] := Round(Verkauf_G[P_L] / VerkaufEK_G[P_L] * 100) - 100
            else
                "ErzielteKalk%_G"[P_L] := 0;

            if Verkauf_G[P_L] <> 0 then
                "ErzielterWareneins%_G"[P_L] := Round(VerkaufEK_G[P_L] / Verkauf_G[P_L] * 100)
            else
                "ErzielterWareneins%_G"[P_L] := 0;

            if (WareneingangME_G[P_L] + AnfangsbestandME_G[P_L]) <> 0 then
                "AbverkaufCount_G%"[P_L] := VerkaufME_G[P_L] / (WareneingangME_G[P_L] + AnfangsbestandME_G[P_L]) * 100
            else
                "AbverkaufCount_G%"[P_L] := 0;

            if VerkaufEK_G[P_L] <> 0 then
                "AbverkaufGesEK%_G"[P_L] := VerkaufEK_G[P_L] / (WareneingangEK_G[P_L] + AnfangsbestandEK_G[P_L]) * 100
            else
                "AbverkaufGesEK%_G"[P_L] := 0;
        end;
    end;
}

