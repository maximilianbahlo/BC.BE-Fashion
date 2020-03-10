report 5079379 "Sales by Season,Vendor"
{
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/SalesbySeasonVendor.rdlc';
    Caption = 'Sales by Season,Vendor';

    dataset
    {
        dataitem("Integer"; "Integer")
        {
            DataItemTableView = SORTING(Number);
            column(Filter_______FilterDisplaytext_G; 'Filter : ' + FilterDisplaytext_G)
            {
            }
            column(FORMAT_Dataitem_G_; Format(Dataitem_G))
            {
            }
            column(USERID; UserId())
            {
            }
            column(SeasonFilter_G; SeasonFilter_G)
            {
            }
            column(FORMAT_FromDate_G____________FORMAT_ToDate_G_; Format(FromDate_G) + ' - ' + Format(ToDate_G))
            {
            }
            column(FORMAT_TODAY_0_4____________FORMAT_TIME_; Format(Today(), 0, 4) + ' / ' + Format(Time()))
            {
            }
            column(COMPANYNAME; CompanyName())
            {
            }
            column(LocationFilter; LocationFilter_G)
            {
            }
            column(KreditorFilter; KreditorFilter_G)
            {
            }
            column(LevelText; Leveltext_G)
            {
            }
            column(SaisVKKalk; SaisVKKalk_G)
            {
            }
            column(SaisVKvonWE; SaisVKvonWE_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(SaisVKErzielt; SaisVKErzielt_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaisVKMenge; SaisVKMenge_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaisWEvBest; SaisWEvBest_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(SaisWEEK; SaisWEEK_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaisWEMenge; SaisWEMenge_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaisRueckstand; SaisRückstand_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaisBestand; SaisBestand_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(GesBestand; GesBestand_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(GesVKKalk; GesVKKalk_G)
            {
            }
            column(GesVKErzielt; GesVKErzielt_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(GesVKMenge; GesVKMenge_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(Gesamtsumme_; 'Gesamtsumme')
            {
            }
            column("SaisRückstandProz_G"; SaisRückstandProz_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(SaisUmlMenge; SaisUmlMenge_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaisGesMenge; SaisGesMenge_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaisUmlEK; SaisUmlEK_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaisUmlvBest; SaisUmlvBest_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(SaisGesvBest; SaisGesvBest_G)
            {
                DecimalPlaces = 1 : 1;
            }
            column(SaisRueckstandEK; SaisRückstandEK_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaisRueckstandVK; SaisRückstandVK_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(Calc__Caption; Calc__CaptionLbl)
            {
            }
            column(Sale_fTCaption; Sale_fTCaptionLbl)
            {
            }
            column(Real_GSCaption; Real_GSCaptionLbl)
            {
            }
            column(Sale_QtyCaption; Sale_QtyCaptionLbl)
            {
            }
            column(Rec__fICaption; Rec__fICaptionLbl)
            {
            }
            column(Rec_CostCaption; Rec_CostCaptionLbl)
            {
            }
            column(Rec__Qty_Caption; Rec__Qty_CaptionLbl)
            {
            }
            column(Outst_Caption; Outst_CaptionLbl)
            {
            }
            column(InventoryCaption; InventoryCaptionLbl)
            {
            }
            column(InventoryCaption_Control1117300019; InventoryCaption_Control1117300019Lbl)
            {
            }
            column(Calc__Caption_Control1117300021; Calc__Caption_Control1117300021Lbl)
            {
            }
            column(Total_ValuesCaption; Total_ValuesCaptionLbl)
            {
            }
            column(Season_ValuesCaption; Season_ValuesCaptionLbl)
            {
            }
            column(Real_GSCaption_Control1117300025; Real_GSCaption_Control1117300025Lbl)
            {
            }
            column(Sale_QtyCaption_Control1117300027; Sale_QtyCaption_Control1117300027Lbl)
            {
            }
            column(VendorCaption; VendorCaptionLbl)
            {
            }
            column(Rep__Level__Caption; Rep__Level__CaptionLbl)
            {
            }
            column(Season_Filter_Caption; Season_Filter_CaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Period_from___to_Caption; Period_from___to_CaptionLbl)
            {
            }
            column(Sales_by_VendorCaption; Sales_by_VendorCaptionLbl)
            {
            }
            column(Location_Filter_Caption; Location_Filter_CaptionLbl)
            {
            }
            column(Vendor_Filter_Caption; Vendor_Filter_CaptionLbl)
            {
            }
            column(Outst__SPCaption; Outst__SPCaptionLbl)
            {
            }
            column(Outst___Caption; Outst___CaptionLbl)
            {
            }
            column(TRANF_Qty_Caption; TRANF_Qty_CaptionLbl)
            {
            }
            column(Trans__Purch__CostCaption; Trans__Purch__CostCaptionLbl)
            {
            }
            column(Rec__Total_Qty_Caption; Rec__Total_Qty_CaptionLbl)
            {
            }
            column(Tr__fICaption; Tr__fICaptionLbl)
            {
            }
            column(Total_fICaption; Total_fICaptionLbl)
            {
            }
            column(Outst__UCCaption; Outst__UCCaptionLbl)
            {
            }
            column(Integer_Number; Number)
            {
            }
            dataitem(Ebene1; "Item Category Vendor")
            {
                DataItemTableView = SORTING("Vendor No.");
                dataitem(Ebene2; Item)
                {
                    DataItemTableView = SORTING("No.");

                    trigger OnAfterGetRecord()
                    begin
                        if Dataitem2_G = Dataitem2_G::Artikel then begin
                            Lfd13_G := Lfd13_G + 1;
                            Window_G1.Update(5, "No.");
                            Window_G1.Update(6, Round(Lfd13_G / Ges13_G * 10000, 1));

                            TempItem_GT := Ebene2;

                            with FashionStat_GT do begin
                                SetRange(ItemFT, "No.");
                                SetRange(SeasonFT);
                                case HitsFlopsSorting1_G of
                                    HitsFlopsSorting1_G::Item:
                                        begin
                                            b_G += 1;
                                            TempItem_GT.Sorting := b_G;
                                        end;
                                    HitsFlopsSorting1_G::"Sale Qty.":
                                        begin
                                            CalcFields("Sale Quantity");
                                            TempItem_GT.Sorting := "Sale Quantity";
                                        end;
                                    HitsFlopsSorting1_G::"Real. GS":
                                        begin
                                            CalcFields("Sale Value incl. VAT");
                                            TempItem_GT.Sorting := "Sale Value incl. VAT";
                                        end;
                                    HitsFlopsSorting1_G::Inventory:
                                        begin
                                            CalcFields("Inventory Quantity");
                                            TempItem_GT.Sorting := "Inventory Quantity";
                                        end;
                                    HitsFlopsSorting1_G::"Season Inventory":
                                        begin
                                            SetFilter(SeasonFT, SeasonFilter_G);
                                            CalcFields("Inventory Quantity");
                                            TempItem_GT.Sorting := "Inventory Quantity";
                                        end;
                                    HitsFlopsSorting1_G::"Season Purch. Qty.":
                                        begin
                                            SetFilter(SeasonFT, SeasonFilter_G);
                                            CalcFields("Purchase Quantity");
                                            TempItem_GT.Sorting := "Purchase Quantity";
                                            if ZugangalsEinkauf_G then begin
                                                CalcFields("Pos Adjmt. Quantity");
                                                TempItem_GT.Sorting += "Pos Adjmt. Quantity";
                                            end;
                                        end;
                                    HitsFlopsSorting1_G::"Season Purch. cost":
                                        begin
                                            SetFilter(SeasonFT, SeasonFilter_G);
                                            CalcFields("Purchase Value (Cost)");
                                            TempItem_GT.Sorting := "Purchase Value (Cost)";
                                            if ZugangalsEinkauf_G then begin
                                                CalcFields("Pos Adjmt. Value (Cost)");
                                                TempItem_GT.Sorting += "Pos Adjmt. Value (Cost)";
                                            end;
                                        end;
                                    HitsFlopsSorting1_G::"Season Sale Qty.":
                                        begin
                                            SetFilter(SeasonFT, SeasonFilter_G);
                                            CalcFields("Sale Quantity");
                                            TempItem_GT.Sorting := "Sale Quantity";
                                        end;
                                    HitsFlopsSorting1_G::"Season real. GS":
                                        begin
                                            SetFilter(SeasonFT, SeasonFilter_G);
                                            CalcFields("Sale Value incl. VAT");
                                            TempItem_GT.Sorting := "Sale Value incl. VAT";
                                        end;
                                end;
                            end;
                            TempItem_GT.Insert();
                        end else
                            CurrReport.Skip();
                    end;

                    trigger OnPreDataItem()
                    begin
                        if Dataitem2_G = Dataitem2_G::Artikel then begin
                            Reset();
                            case Dataitem_G of
                                Dataitem_G::Abteilung:
                                    begin
                                        SetCurrentKey(Division);
                                        SetRange(Division, Division_GT.Code);
                                    end;
                                Dataitem_G::Hauptwarengruppen:
                                    begin
                                        SetCurrentKey("Main Waregroup");
                                        SetRange("Main Waregroup", MainWaregroup_GT.Code);
                                    end;
                                Dataitem_G::Warengruppen:
                                    begin
                                        SetCurrentKey("Item Category Code");
                                        SetRange("Item Category Code", ItemCat_GT.Code);
                                    end;
                            end;

                            case Dataitem2_G of
                                Dataitem2_G::Artikel:
                                    SetFilter("No.", Filtertext2_G);
                            end;

                            Ges13_G := Count();
                            Lfd13_G := 0;
                            b_G := 0;

                            TempItem_GT.DeleteAll();
                        end else
                            CurrReport.Break();
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    Vendor_GT.Get("Vendor No.");
                    Lfd12_G := Lfd12_G + 1;
                    Window_G1.Update(3, Vendor_GT."No.");
                    Window_G1.Update(4, Round(Lfd12_G / Ges12_G * 10000, 1));

                    if LastVendor_G = "Vendor No." then
                        CurrReport.Skip();

                    TempVendorItemCat_GT := Ebene1;

                    with FashionStat_GT do begin
                        SetRange(ItemFT);
                        SetRange(VendorFT, "Vendor No.");
                        SetRange(DateFT, FromDate_G, ToDate_G);
                        SetRange(SeasonFT);
                        case HitsFlopsSorting_G of
                            HitsFlopsSorting_G::Vendor:
                                begin
                                    a_G += 1;
                                    TempVendorItemCat_GT."Sort Field" := a_G;
                                end;
                            HitsFlopsSorting_G::"Sale Qty.":
                                begin
                                    CalcFields("Sale Quantity");
                                    TempVendorItemCat_GT."Sort Field" := "Sale Quantity";
                                end;
                            HitsFlopsSorting_G::"Real. GS":
                                begin
                                    CalcFields("Sale Value incl. VAT");
                                    TempVendorItemCat_GT."Sort Field" := "Sale Value incl. VAT";
                                end;
                            HitsFlopsSorting_G::Inventory:
                                begin
                                    CalcFields("Inventory Quantity");
                                    TempVendorItemCat_GT."Sort Field" := "Inventory Quantity";
                                end;

                            HitsFlopsSorting_G::"Season Inventory":
                                begin
                                    SetFilter(SeasonFT, SeasonFilter_G);
                                    CalcFields("Inventory Quantity");
                                    TempVendorItemCat_GT."Sort Field" := "Inventory Quantity";
                                end;
                            HitsFlopsSorting_G::"Season Purch. Qty.":
                                begin
                                    SetFilter(SeasonFT, SeasonFilter_G);
                                    CalcFields("Purchase Quantity");
                                    TempVendorItemCat_GT."Sort Field" := "Purchase Quantity";
                                    if ZugangalsEinkauf_G then begin
                                        CalcFields("Pos Adjmt. Quantity");
                                        TempVendorItemCat_GT."Sort Field" += "Pos Adjmt. Quantity";
                                    end;
                                end;
                            HitsFlopsSorting_G::"Season Purch. cost":
                                begin
                                    SetFilter(SeasonFT, SeasonFilter_G);
                                    CalcFields("Purchase Value (Cost)");
                                    TempVendorItemCat_GT."Sort Field" := "Purchase Value (Cost)";
                                    if ZugangalsEinkauf_G then begin
                                        CalcFields("Pos Adjmt. Value (Cost)");
                                        TempVendorItemCat_GT."Sort Field" += "Pos Adjmt. Value (Cost)";
                                    end;
                                end;
                            HitsFlopsSorting_G::"Season Sale Qty.":
                                begin
                                    SetFilter(SeasonFT, SeasonFilter_G);
                                    CalcFields("Sale Quantity");
                                    TempVendorItemCat_GT."Sort Field" := "Sale Quantity";
                                end;
                            HitsFlopsSorting_G::"Season real. GS":
                                begin
                                    SetFilter(SeasonFT, SeasonFilter_G);
                                    CalcFields("Sale Value incl. VAT");
                                    TempVendorItemCat_GT."Sort Field" := "Sale Value incl. VAT";
                                end;
                        end;
                    end;
                    TempVendorItemCat_GT.Insert();

                    LastVendor_G := "Vendor No.";
                end;

                trigger OnPostDataItem()
                begin
                    Window_G1.Close();
                end;

                trigger OnPreDataItem()
                begin
                    Reset();
                    case Dataitem_G of
                        Dataitem_G::Abteilung:
                            begin
                                SetCurrentKey(Division);
                                SetRange(Division, Division_GT.Code);
                            end;
                        Dataitem_G::Hauptwarengruppen:
                            begin
                                SetCurrentKey("Main Waregroup");
                                SetRange("Main Waregroup", MainWaregroup_GT.Code);
                            end;
                        Dataitem_G::Warengruppen:
                            begin
                                SetCurrentKey("Item Category Code");
                                SetRange("Item Category Code", ItemCat_GT.Code);
                            end;
                    end;

                    if KreditorFilter_G <> '' then
                        SetFilter("Vendor No.", KreditorFilter_G);

                    Ges12_G := Count();
                    Lfd12_G := 0;

                    LastVendor_G := '';
                    a_G := 0;

                    if Dataitem2_G = Dataitem2_G::Artikel then
                        Window_G1.Open('VORSORTIERUNG\' +
                                      CalculateLbl +
                                      '@2@@@@@@@@@@@@@@@@@@@@@@\' +
                                      '\' +
                                      VendorLbl +
                                      '@4@@@@@@@@@@@@@@@@@@@@@@\' +
                                      '\' +
                                      ItemLbl +
                                      '@6@@@@@@@@@@@@@@@@@@@@@@')
                    else
                        Window_G1.Open('VORSORTIERUG\' +
                                      CalculateLbl +
                                      '@2@@@@@@@@@@@@@@@@@@@@@@\' +
                                      '\' +
                                      VendorLbl +
                                      '@4@@@@@@@@@@@@@@@@@@@@@@');

                    TempVendorItemCat_GT.DeleteAll();
                end;
            }
            dataitem(AnzeigeEbene1; "Integer")
            {
                DataItemTableView = SORTING(Number);
                column(SaisVKKalk_G_Control1117300043; SaisVKKalk_G)
                {
                }
                column(SaisVKvonWE_G_Control1117300046; SaisVKvonWE_G)
                {
                    DecimalPlaces = 1 : 1;
                }
                column(SaisVKErzielt_G_Control1117300048; SaisVKErzielt_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaisVKMenge_G_Control1117300049; SaisVKMenge_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaisWEvBest_G_Control1117300051; SaisWEvBest_G)
                {
                    DecimalPlaces = 1 : 1;
                }
                column(SaisWEEK_G_Control1117300053; SaisWEEK_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaisWEMenge_G_Control1117300055; SaisWEMenge_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column("SaisRückstand_G_Control1117300057"; SaisRückstand_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaisBestand_G_Control1117300060; SaisBestand_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(GesBestand_G_Control1117300061; GesBestand_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(GesVKKalk_G_Control1117300063; GesVKKalk_G)
                {
                }
                column(GesVKErzielt_G_Control1117300066; GesVKErzielt_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(GesVKMenge_G_Control1117300067; GesVKMenge_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Anzeigetext_G; Anzeigetext_G)
                {
                }
                column("SaisRückstandVK_G_Control1117300077"; SaisRückstandVK_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column("SaisRückstandEK_G_Control1117300078"; SaisRückstandEK_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column("SaisRückstandProz_G_Control1117300079"; SaisRückstandProz_G)
                {
                    DecimalPlaces = 1 : 1;
                }
                column(SaisUmlMenge_G_Control1117300080; SaisUmlMenge_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaisGesMenge_G_Control1117300081; SaisGesMenge_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaisUmlEK_G_Control1117300082; SaisUmlEK_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaisUmlvBest_G_Control1117300083; SaisUmlvBest_G)
                {
                    DecimalPlaces = 1 : 1;
                }
                column(SaisGesvBest_G_Control1117300174; SaisGesvBest_G)
                {
                    DecimalPlaces = 1 : 1;
                }
                column(SaisVKKalk_G_Control1117300085; SaisVKKalk_G)
                {
                }
                column(SaisVKvonWE_G_Control1117300086; SaisVKvonWE_G)
                {
                    DecimalPlaces = 1 : 1;
                }
                column(SaisVKErzielt_G_Control1117300089; SaisVKErzielt_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaisVKMenge_G_Control1117300090; SaisVKMenge_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaisWEvBest_G_Control1117300093; SaisWEvBest_G)
                {
                    DecimalPlaces = 1 : 1;
                }
                column(SaisWEEK_G_Control1117300095; SaisWEEK_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaisWEMenge_G_Control1117300097; SaisWEMenge_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column("SaisRückstand_G_Control1117300099"; SaisRückstand_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaisBestand_G_Control1117300100; SaisBestand_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(GesBestand_G_Control1117300103; GesBestand_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(GesVKKalk_G_Control1117300104; GesVKKalk_G)
                {
                }
                column(GesVKErzielt_G_Control1117300107; GesVKErzielt_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(GesVKMenge_G_Control1117300109; GesVKMenge_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Summe_____Displaytext_G; 'Summe ' + Displaytext_G)
                {
                }
                column("SaisRückstandProz_G_Control1117300195"; SaisRückstandProz_G)
                {
                    DecimalPlaces = 1 : 1;
                }
                column(SaisUmlMenge_G_Control1117300196; SaisUmlMenge_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaisGesMenge_G_Control1117300204; SaisGesMenge_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaisUmlEK_G_Control1117300205; SaisUmlEK_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaisUmlvBest_G_Control1117300213; SaisUmlvBest_G)
                {
                    DecimalPlaces = 1 : 1;
                }
                column(SaisGesvBest_G_Control1117300214; SaisGesvBest_G)
                {
                    DecimalPlaces = 1 : 1;
                }
                column("SaisRückstandEK_G_Control1117300215"; SaisRückstandEK_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column("SaisRückstandVK_G_Control1117300230"; SaisRückstandVK_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AnzeigeEbene1_Number; Number)
                {
                }
                dataitem(AnzeigeEbene2; "Integer")
                {
                    DataItemTableView = SORTING(Number);
                    column(ASaisVKKalk_G; ASaisVKKalk_G)
                    {
                    }
                    column(ASaisVKvonWE_G; ASaisVKvonWE_G)
                    {
                        DecimalPlaces = 1 : 1;
                    }
                    column(ASaisVKErzielt_G; ASaisVKErzielt_G)
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(ASaisVKMenge_G; ASaisVKMenge_G)
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(ASaisWEvBest_G; ASaisWEvBest_G)
                    {
                        DecimalPlaces = 1 : 1;
                    }
                    column(ASaisWEEK_G; ASaisWEEK_G)
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(ASaisWEMenge_G; ASaisWEMenge_G)
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column("ASaisRückstand_G"; ASaisRückstand_G)
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(ASaisBestand_G; ASaisBestand_G)
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(AGesBestand_G; AGesBestand_G)
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(AGesVKKalk_G; AGesVKKalk_G)
                    {
                    }
                    column(AGesVKErzielt_G; AGesVKErzielt_G)
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(AGesVKMenge_G; AGesVKMenge_G)
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(AnzeigeText1_G; AnzeigeText1_G)
                    {
                    }
                    column("ASaisRückstandProz_G"; ASaisRückstandProz_G)
                    {
                        DecimalPlaces = 1 : 1;
                    }
                    column(ASaisUmlMenge_G; ASaisUmlMenge_G)
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(ASaisGesMenge_G; ASaisGesMenge_G)
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(ASaisUmlEK_G; ASaisUmlEK_G)
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(ASaisUmlvBest_G; ASaisUmlvBest_G)
                    {
                        DecimalPlaces = 1 : 1;
                    }
                    column(ASaisGesvBest_G; ASaisGesvBest_G)
                    {
                        DecimalPlaces = 1 : 1;
                    }
                    column("ASaisRückstandEK_G"; ASaisRückstandEK_G)
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column("ASaisRückstandVK_G"; ASaisRückstandVK_G)
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(AnzeigeEbene2_Number; Number)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        if Dataitem2_G = Dataitem2_G::Artikel then begin
                            Lfd_G3 := Lfd_G3 + 1;
                            Window_G.Update(5, TempItem_GT."No.");
                            Window_G.Update(6, Round(Lfd_G3 / Ges3_G * 10000, 1));

                            with FashionStat_GT do begin
                                SetRange(ItemFT, TempItem_GT."No.");
                                SetRange(SeasonFT);
                                CalcFields("Sale Quantity",
                                           "Sale Value (Cost)",
                                           "Sale Value incl. VAT",
                                           "Inventory Quantity");

                                AGesVKMenge_G := "Sale Quantity";
                                AGesVKErzielt_G := "Sale Value incl. VAT";
                                AGesVKWE_G := "Sale Value (Cost)";
                                if AGesVKWE_G <> 0 then
                                    AGesVKKalk_G := (AGesVKErzielt_G - AGesVKWE_G) / GesVKWE_G * 100
                                else
                                    AGesVKKalk_G := 0;
                                AGesBestand_G := "Inventory Quantity";
                                SetFilter(SeasonFT, SeasonFilter_G);
                                SetRange(DateFT);
                                CalcFields("Outst. Qty. in Purch. Order");
                                ASaisRückstand_G := "Outst. Qty. in Purch. Order";
                                SetRange(DateFT, FromDate_G, ToDate_G);
                                CalcFields("Sale Quantity",
                                           "Sale Value (Cost)",
                                           "Sale Value incl. VAT",
                                           "Purchase Quantity",
                                           "Purchase Value (Cost)",
                                           "Inventory Quantity");

                                ASaisWEMenge_G := "Purchase Quantity";
                                ASaisBestand_G := "Inventory Quantity";
                                ASaisWEEK_G := "Purchase Value (Cost)";
                                if ZugangalsEinkauf_G then begin
                                    CalcFields("Pos Adjmt. Quantity",
                                               "Pos Adjmt. Value (Cost)");
                                    ASaisWEMenge_G := ASaisWEMenge_G + "Pos Adjmt. Quantity";
                                    ASaisWEEK_G := ASaisWEEK_G + "Pos Adjmt. Value (Cost)";
                                end;
                                if (ASaisWEMenge_G + ASaisRückstand_G) <> 0 then
                                    ASaisWEvBest_G := ASaisWEMenge_G / (ASaisWEMenge_G + ASaisRückstand_G) * 100
                                else
                                    ASaisWEvBest_G := 0;
                                ASaisVKMenge_G := "Sale Quantity";
                                ASaisVKErzielt_G := "Sale Value incl. VAT";
                                ASaisVKWE_G := "Sale Value (Cost)";
                                if ASaisWEMenge_G <> 0 then
                                    ASaisVKvonWE_G := ASaisVKMenge_G / ASaisWEMenge_G * 100
                                else
                                    ASaisVKvonWE_G := 0;
                                if ASaisVKWE_G <> 0 then
                                    ASaisVKKalk_G := (ASaisVKErzielt_G - ASaisVKWE_G) / SaisVKWE_G * 100
                                else
                                    ASaisVKKalk_G := 0;

                                CalcFields("Outst. Amount Net Purch. Order",
                                           "Transfer Quantity",
                                           "Transfer Adjmt. Value (Cost)");

                                ASaisRückstandEK_G := "Outst. Amount Net Purch. Order";
                                if ASaisRückstandEK_G <> 0 then
                                    ASaisRückstandProz_G := Round((ASaisRückstandVK_G - ASaisRückstandEK_G) / ASaisRückstandEK_G * 100, 0.01)
                                else
                                    ASaisRückstandProz_G := 0;

                                ASaisUmlMenge_G := "Transfer Quantity";
                                ASaisGesMenge_G := ASaisUmlMenge_G + ASaisWEMenge_G;
                                ASaisUmlEK_G := "Transfer Adjmt. Value (Cost)";
                                if (ASaisUmlMenge_G + ASaisRückstand_G) <> 0 then
                                    ASaisUmlvBest_G := Round(ASaisUmlMenge_G / (ASaisUmlMenge_G + ASaisRückstand_G) * 100, 0.01)
                                else
                                    ASaisUmlvBest_G := 0;

                                if (ASaisWEMenge_G + ASaisUmlMenge_G + ASaisRückstand_G) <> 0 then
                                    ASaisGesvBest_G := Round((ASaisWEMenge_G + ASaisUmlMenge_G) / (ASaisWEMenge_G + ASaisUmlMenge_G + ASaisRückstand_G) * 100, 0.01)
                                else
                                    ASaisGesvBest_G := 0;
                            end;

                            AnzeigeText1_G := TempItem_GT."No." + ' ' + TempItem_GT.Description;
                            TempItem_GT.Next();

                        end else
                            CurrReport.Skip();
                    end;

                    trigger OnPreDataItem()
                    begin
                        if Dataitem2_G = Dataitem2_G::Artikel then begin
                            Reset();
                            if HitsFlops_G = HitsFlops_G::Hits then
                                TempItem_GT.Ascending(false)
                            else
                                TempItem_GT.Ascending(true);
                            TempItem_GT.SetFilter(Sorting, '<>0');

                            case Dataitem_G of
                                Dataitem_G::Abteilung:
                                    begin
                                        TempItem_GT.SetCurrentKey(Division);
                                        TempItem_GT.SetRange(Division, Division_GT.Code);
                                    end;
                                Dataitem_G::Hauptwarengruppen:
                                    begin
                                        TempItem_GT.SetCurrentKey("Main Waregroup");
                                        TempItem_GT.SetRange("Main Waregroup", MainWaregroup_GT.Code);
                                    end;
                                Dataitem_G::Warengruppen:
                                    begin
                                        TempItem_GT.SetCurrentKey("Item Category Code");
                                        TempItem_GT.SetRange("Item Category Code", ItemCat_GT.Code);
                                    end;
                            end;

                            case Dataitem2_G of
                                Dataitem2_G::Artikel:
                                    TempItem_GT.SetFilter("No.", Filtertext2_G);
                            end;

                            // CurrReport.CreateTotals(AGesVKMenge_G,
                            //                         AGesVKErzielt_G,
                            //                         AGesVKWE_G,
                            //                         AGesBestand_G,
                            //                         ASaisRückstand_G,
                            //                         ASaisWEMenge_G,
                            //                         ASaisWEEK_G,
                            //                         ASaisVKMenge_G,
                            //                         ASaisVKErzielt_G,
                            //                         ASaisVKWE_G);
                            // CurrReport.CreateTotals(ASaisBestand_G);

                            if (TempItem_GT.Count() < MaxAnz_G) or (MaxAnz_G = 0) then
                                Ges3_G := TempItem_GT.Count()
                            else
                                Ges3_G := MaxAnz_G;

                            Lfd_G3 := 0;
                        end else
                            CurrReport.Break();

                        if TempItem_GT.Find('-') then
                            if (TempItem_GT.Count() < MaxAnz_G) or (MaxAnz_G = 0) then
                                SetFilter(Number, '1..%1', TempItem_GT.Count())
                            else
                                SetFilter(Number, '1..%1', MaxAnz_G)
                        else
                            CurrReport.Break();
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    Vendor_GT.Get(TempVendorItemCat_GT."Vendor No.");
                    Lfd2_G := Lfd2_G + 1;
                    Window_G.Update(3, Vendor_GT."No.");
                    Window_G.Update(4, Round(Lfd2_G / Ges2_G * 10000, 1));

                    with FashionStat_GT do begin
                        SetRange(ItemFT);
                        SetRange(VendorFT, TempVendorItemCat_GT."Vendor No.");
                        SetRange(DateFT, FromDate_G, ToDate_G);
                        SetRange(SeasonFT);
                        CalcFields("Sale Quantity",
                                   "Sale Value (Cost)",
                                   "Sale Value incl. VAT",
                                   "Inventory Quantity");
                        GesVKMenge_G := "Sale Quantity";
                        GesVKErzielt_G := "Sale Value incl. VAT";
                        GesVKWE_G := "Sale Value (Cost)";
                        if GesVKWE_G <> 0 then
                            GesVKKalk_G := (GesVKErzielt_G - GesVKWE_G) / GesVKWE_G * 100
                        else
                            GesVKKalk_G := 0;
                        GesBestand_G := "Inventory Quantity";
                        SetFilter(SeasonFT, SeasonFilter_G);
                        SetRange(DateFT);
                        CalcFields("Outst. Qty. in Purch. Order");
                        SaisRückstand_G := "Outst. Qty. in Purch. Order";
                        SetRange(DateFT, FromDate_G, ToDate_G);
                        CalcFields("Sale Quantity",
                                   "Sale Value (Cost)",
                                   "Sale Value incl. VAT",
                                   "Purchase Quantity",
                                   "Purchase Value (Cost)",
                                   "Inventory Quantity");

                        SaisWEMenge_G := "Purchase Quantity";
                        SaisBestand_G := "Inventory Quantity";
                        SaisWEEK_G := "Purchase Value (Cost)";
                        if ZugangalsEinkauf_G then begin
                            CalcFields("Pos Adjmt. Quantity",
                                       "Pos Adjmt. Value (Cost)");
                            SaisWEMenge_G := SaisWEMenge_G + "Pos Adjmt. Quantity";
                            SaisWEEK_G := SaisWEEK_G + "Pos Adjmt. Value (Cost)";
                        end;
                        if (SaisWEMenge_G + SaisRückstand_G) <> 0 then
                            SaisWEvBest_G := SaisWEMenge_G / (SaisWEMenge_G + SaisRückstand_G) * 100
                        else
                            SaisWEvBest_G := 0;
                        SaisVKMenge_G := "Sale Quantity";
                        SaisVKErzielt_G := "Sale Value incl. VAT";
                        SaisVKWE_G := "Sale Value (Cost)";
                        if SaisWEMenge_G <> 0 then
                            SaisVKvonWE_G := SaisVKMenge_G / SaisWEMenge_G * 100
                        else
                            SaisVKvonWE_G := 0;
                        if SaisVKWE_G <> 0 then
                            SaisVKKalk_G := (SaisVKErzielt_G - SaisVKWE_G) / SaisVKWE_G * 100
                        else
                            SaisVKKalk_G := 0;

                        CalcFields("Outst. Amount Net Purch. Order",
                                   "Transfer Quantity",
                                   "Transfer Adjmt. Value (Cost)");

                        SaisRückstandEK_G := "Outst. Amount Net Purch. Order";
                        if SaisRückstandEK_G <> 0 then
                            SaisRückstandProz_G := Round((SaisRückstandVK_G - SaisRückstandEK_G) / SaisRückstandEK_G * 100, 0.01)
                        else
                            SaisRückstandProz_G := 0;

                        SaisUmlMenge_G := "Transfer Quantity";
                        SaisGesMenge_G := SaisUmlMenge_G + SaisWEMenge_G;
                        SaisUmlEK_G := "Transfer Adjmt. Value (Cost)";
                        if (SaisUmlMenge_G + SaisRückstand_G) <> 0 then
                            SaisUmlvBest_G := Round(SaisUmlMenge_G / (SaisUmlMenge_G + SaisRückstand_G) * 100, 0.01)
                        else
                            SaisUmlvBest_G := 0;

                        if (SaisWEMenge_G + SaisUmlMenge_G + SaisRückstand_G) <> 0 then
                            SaisGesvBest_G := Round((SaisWEMenge_G + SaisUmlMenge_G) / (SaisWEMenge_G + SaisUmlMenge_G + SaisRückstand_G) * 100, 0.01)
                        else
                            SaisGesvBest_G := 0;

                    end;

                    Anzeigetext_G := Vendor_GT."No." + ' ' + Vendor_GT.Name;

                    TempVendorItemCat_GT.Next();
                end;

                trigger OnPreDataItem()
                begin
                    Reset();
                    if HitsFlops_G = HitsFlops_G::Hits then
                        TempVendorItemCat_GT.Ascending(false)
                    else
                        TempVendorItemCat_GT.Ascending(true);

                    TempVendorItemCat_GT.SetFilter("Sort Field", '<>0');
                    case Dataitem_G of
                        Dataitem_G::Abteilung:
                            begin
                                TempVendorItemCat_GT.SetCurrentKey(Division, "Sort Field");
                                TempVendorItemCat_GT.SetRange(Division, Division_GT.Code);
                                SetRange(Number, TempVendorItemCat_GT.Count());
                                Find('-');
                            end;
                        Dataitem_G::Hauptwarengruppen:
                            begin
                                TempVendorItemCat_GT.SetCurrentKey("Main Waregroup", "Sort Field");
                                TempVendorItemCat_GT.SetRange("Main Waregroup", MainWaregroup_GT.Code);
                            end;
                        Dataitem_G::Warengruppen:
                            begin
                                TempVendorItemCat_GT.SetCurrentKey("Item Category Code", "Sort Field");
                                TempVendorItemCat_GT.SetRange("Item Category Code", ItemCat_GT.Code);
                            end;
                    end;

                    if KreditorFilter_G <> '' then
                        TempVendorItemCat_GT.SetFilter("Vendor No.", KreditorFilter_G);

                    // CurrReport.CreateTotals(GesVKMenge_G,
                    //                         GesVKErzielt_G,
                    //                         GesVKWE_G,
                    //                         GesBestand_G,
                    //                         SaisRückstand_G,
                    //                         SaisWEMenge_G,
                    //                         SaisWEEK_G,
                    //                         SaisVKMenge_G,
                    //                         SaisVKErzielt_G,
                    //                         SaisVKWE_G);
                    // CurrReport.CreateTotals(SaisBestand_G);

                    // CurrReport.CreateTotals(// GesVKKalk_G
                    //                         // SaisWEvBest_G,
                    //                         // SaisVKMenge_G,
                    //                         // SaisVKErzielt_G,
                    //                         SaisVKvonWE_G
                    //                         // SaisVKKalk_G
                    //                         );

                    // CurrReport.CreateTotals(SaisRückstandEK_G,
                    //                         SaisRückstandVK_G,
                    //                         SaisUmlMenge_G,
                    //                         SaisGesMenge_G,
                    //                         SaisUmlEK_G);


                    if (TempVendorItemCat_GT.Count() < MaxAnz_G) or (MaxAnz_G = 0) then
                        Ges2_G := TempVendorItemCat_GT.Count()
                    else
                        Ges2_G := MaxAnz_G;

                    Lfd2_G := 0;

                    if TempVendorItemCat_GT.Find('-') then
                        if (TempVendorItemCat_GT.Count() < MaxAnz_G) or (MaxAnz_G = 0) then
                            SetFilter(Number, '1..%1', TempVendorItemCat_GT.Count())
                        else
                            SetFilter(Number, '1..%1', MaxAnz_G)
                    else
                        CurrReport.Break();
                end;
            }

            trigger OnAfterGetRecord()
            begin
                if not FirstRecord_G then
                    case Dataitem_G of
                        Dataitem_G::Abteilung:
                            begin
                                Division_GT.Next();
                                SetFilterDivision(Division_GT.Code);
                            end;
                        Dataitem_G::Hauptwarengruppen:
                            begin
                                MainWaregroup_GT.Next();
                                SetFilterMainWaregroup(MainWaregroup_GT.Code);
                            end;
                        Dataitem_G::Warengruppen:
                            begin
                                ItemCat_GT.Next();
                                SetFilterItemCat(ItemCat_GT.Code);
                            end;
                    end
                else
                    FirstRecord_G := false;

                Lfd_G := Lfd_G + 1;
                Window_G.Update(1, Displaytext_G);
                Window_G.Update(2, Round(Lfd_G / Ges_G * 10000, 1));
            end;

            trigger OnPreDataItem()
            begin
                if not FashRepSetup_GT.Get(UserId()) then begin
                    FashRepSetup_GT.Init();
                    FashRepSetup_GT."User ID" := UserId();
                    FashRepSetup_GT.Insert();
                end;
                FashRepSetup_GT."From Date (Season List)" := FromDate_G;
                FashRepSetup_GT."To Date (Season List)" := ToDate_G;
                FashRepSetup_GT."Season Filter (Season List)" := SeasonFilter_G;
                FashRepSetup_GT."Dataitem (Season List)" := Dataitem_G;
                FashRepSetup_GT."Filter Text (Season List)" := Filtertext_G;
                FashRepSetup_GT."Location Filter (Season List)" := LocationFilter_G;
                FashRepSetup_GT."Pos. Adjustm. as Purchase (SL)" := ZugangalsEinkauf_G;
                FashRepSetup_GT."Vendor Filter (Season List)" := KreditorFilter_G;
                FashRepSetup_GT."Dataitem 2 (Season List)" := Dataitem2_G;
                FashRepSetup_GT."Filter Text2 (Season List)" := Filtertext2_G;
                FashRepSetup_GT."Hits/Flops Sorting" := HitsFlopsSorting_G;
                FashRepSetup_GT."Hits/Flops Sorting 2" := HitsFlopsSorting1_G;
                FashRepSetup_GT."Hits/Flops" := HitsFlops_G;
                FashRepSetup_GT."Maximum Nos. (Season List)" := MaxAnz_G;

                FashRepSetup_GT.Modify();
                Commit();
                if Dataitem2_G = Dataitem2_G::Artikel then
                    Window_G.Open(CalculateLbl +
                                 '@2@@@@@@@@@@@@@@@@@@@@@@\' +
                                 '\' +
                                 VendorLbl +
                                 '@4@@@@@@@@@@@@@@@@@@@@@@\' +
                                 '\' +
                                 ItemLbl +
                                 '@6@@@@@@@@@@@@@@@@@@@@@@')
                else
                    Window_G.Open(CalculateLbl +
                                 '@2@@@@@@@@@@@@@@@@@@@@@@\' +
                                 '\' +
                                 VendorLbl +
                                 '@4@@@@@@@@@@@@@@@@@@@@@@');
                FashionStat_GT.Reset();
                case Dataitem_G of
                    Dataitem_G::Abteilung:
                        with Division_GT do begin
                            Reset();
                            if Filtertext_G <> '' then
                                SetFilter(Code, Filtertext_G);
                            if Find('-') then
                                Integer.SetRange(Number, 1, Count())
                            else
                                CurrReport.Break();
                            SetFilterDivision(Code);
                        end;
                    Dataitem_G::Hauptwarengruppen:
                        with MainWaregroup_GT do begin
                            Reset();
                            if Filtertext_G <> '' then
                                SetFilter(Code, Filtertext_G);
                            if Find('-') then
                                Integer.SetRange(Number, 1, Count())
                            else
                                CurrReport.Break();
                            SetFilterMainWaregroup(Code);
                        end;
                    Dataitem_G::Warengruppen:
                        with ItemCat_GT do begin
                            Reset();
                            if Filtertext_G <> '' then
                                SetFilter(Code, Filtertext_G);
                            if Find('-') then
                                Integer.SetRange(Number, 1, Count())
                            else
                                CurrReport.Break();
                            SetFilterItemCat(Code);
                        end;
                    Dataitem_G::" ":
                        CurrReport.Break();
                end;
                // -----------------------------------------------------
                Ges_G := GetRangeMax(Number);
                FirstRecord_G := true;
                Lfd_G := 0;
                // CurrReport.CreateTotals(GesVKMenge_G,
                //                         GesVKErzielt_G,
                //                         GesVKWE_G,
                //                         GesBestand_G,
                //                         SaisRückstand_G,
                //                         SaisWEMenge_G,
                //                         SaisWEEK_G,
                //                         SaisVKMenge_G,
                //                         SaisVKErzielt_G,
                //                         SaisVKWE_G);
                // CurrReport.CreateTotals(SaisRückstandVK_G,
                //                         SaisRückstandEK_G,
                //                         SaisUmlMenge_G,
                //                         SaisGesMenge_G,
                //                         SaisUmlEK_G);

                FilterDisplaytext_G := Filtertext_G;
                if LocationFilter_G <> '' then begin
                    FashionStat_GT.SetFilter(LocFT, LocationFilter_G);
                    if FilterDisplaytext_G <> '' then
                        FilterDisplaytext_G := FilterDisplaytext_G + '; Lagerortfilter: ' + LocationFilter_G
                    else
                        FilterDisplaytext_G := 'Lagerortfilter: ' + LocationFilter_G;
                end;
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
                    field("Filter Season"; SeasonFilter_G)
                    {
                        Caption = 'Filter Season';
                        TableRelation = Season;
                    }
                    field("Reporting Level"; Dataitem_G)
                    {
                        Caption = 'Reporting Level';

                        trigger OnValidate()
                        begin
                            Filtertext_G := '';
                        end;
                    }
                    field("Grouping Level 1"; Dataitem1_G)
                    {
                        Caption = 'Grouping Level 1';

                        trigger OnValidate()
                        begin
                            KreditorFilter_G := '';
                        end;
                    }
                    field("Grouping Level 2"; Dataitem2_G)
                    {
                        Caption = 'Grouping Level 2';

                        trigger OnValidate()
                        begin
                            Filtertext2_G := '';
                        end;
                    }
                    field("Location Filter"; LocationFilter_G)
                    {
                        Caption = 'Location Filter';
                        TableRelation = Location;
                    }
                    field("Pos. Adj. as Purchase"; ZugangalsEinkauf_G)
                    {
                        Caption = 'Pos. Adjustm. as Purchase';
                    }
                    field("Hits-Flops-List"; HitsFlops_G)
                    {
                        Caption = 'Hits-Flops-List';
                    }
                    field("Max. Number to Print"; MaxAnz_G)
                    {
                        Caption = 'Maximum Number to print';
                    }
                    field("Filter"; Filtertext_G)
                    {
                        Caption = 'Filter';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            case Dataitem_G of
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
                                Dataitem_G::Warengruppen:
                                    begin
                                        ItemCat_GT.Reset();
                                        if Page.RunModal(Page::"Item Categories", ItemCat_GT) = Action::LookupOK then
                                            Filtertext_G := ItemCat_GT.Code;
                                    end;
                            end;
                        end;
                    }
                    field("Vendor Filter"; KreditorFilter_G)
                    {
                        Caption = 'Filter';
                        TableRelation = Vendor;
                    }
                    field("Filter 2"; Filtertext2_G)
                    {
                        Caption = 'Filter';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            case Dataitem2_G of
                                Dataitem2_G::Artikel:
                                    begin
                                        Item_GT.Reset();
                                        if Page.RunModal(0, Item_GT) = Action::LookupOK then
                                            Filtertext2_G := Item_GT."No.";
                                    end;
                            end;
                        end;
                    }
                    field("Hits-Flops-Sorting 1"; HitsFlopsSorting_G)
                    {
                        Caption = 'Sorting';
                    }
                    field("Hits-Flops-Sorting 2"; HitsFlopsSorting1_G)
                    {
                        Caption = 'Sorting';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            if FashRepSetup_GT.Get(UserId()) then begin
                FromDate_G := FashRepSetup_GT."From Date (Season List)";
                ToDate_G := FashRepSetup_GT."To Date (Season List)";
                SeasonFilter_G := FashRepSetup_GT."Season Filter (Season List)";
                Dataitem_G := FashRepSetup_GT."Dataitem (Season List)";
                Filtertext_G := FashRepSetup_GT."Filter Text (Season List)";
                LocationFilter_G := FashRepSetup_GT."Location Filter (Season List)";
                ZugangalsEinkauf_G := FashRepSetup_GT."Pos. Adjustm. as Purchase (SL)";
                KreditorFilter_G := FashRepSetup_GT."Vendor Filter (Season List)";
                Dataitem2_G := FashRepSetup_GT."Dataitem 2 (Season List)";
                Filtertext2_G := FashRepSetup_GT."Filter Text2 (Season List)";
                HitsFlops_G := FashRepSetup_GT."Hits/Flops";
                HitsFlopsSorting_G := FashRepSetup_GT."Hits/Flops Sorting";
                HitsFlopsSorting1_G := FashRepSetup_GT."Hits/Flops Sorting 2";
                MaxAnz_G := FashRepSetup_GT."Maximum Nos. (Season List)";
            end;
        end;
    }

    labels
    {
    }

    var
        FashionStat_GT: Record "Fashion Statistic";
        FashRepSetup_GT: Record "Fashion Reporting Setup";
        Vendor_GT: Record Vendor;
        Division_GT: Record Division;
        MainWaregroup_GT: Record "Main Waregroup";
        ItemCat_GT: Record "Item Category";
        TempVendorItemCat_GT: Record "Item Category Vendor" temporary;
        TempItem_GT: Record Item temporary;
        Item_GT: Record Item;
        Window_G: Dialog;
        FromDate_G: Date;
        ToDate_G: Date;
        SeasonFilter_G: Code[100];
        Ges_G: Integer;
        Lfd_G: Integer;
        Ges2_G: Integer;
        Lfd2_G: Integer;
        GesVKMenge_G: Decimal;
        GesVKErzielt_G: Decimal;
        GesVKWE_G: Decimal;
        GesVKKalk_G: Decimal;
        GesBestand_G: Decimal;
        "SaisRückstand_G": Decimal;
        SaisWEMenge_G: Decimal;
        SaisWEEK_G: Decimal;
        SaisWEvBest_G: Decimal;
        SaisVKMenge_G: Decimal;
        SaisVKErzielt_G: Decimal;
        SaisVKWE_G: Decimal;
        SaisVKvonWE_G: Decimal;
        SaisVKKalk_G: Decimal;
        SaisBestand_G: Decimal;
        Dataitem_G: Option " ",Abteilung,Hauptwarengruppen,Warengruppen;
        Filtertext_G: Text[250];
        FilterDisplaytext_G: Text[250];
        Leveltext_G: Text[250];
        Displaytext_G: Text[250];
        LocationFilter_G: Text[250];
        FirstRecord_G: Boolean;
        ZugangalsEinkauf_G: Boolean;
        LastVendor_G: Code[20];
        KreditorFilter_G: Text[250];
        Dataitem1_G: Option Kreditor;
        Dataitem2_G: Option " ",Artikel;
        Filtertext2_G: Text[250];
        Ges3_G: Integer;
        Lfd_G3: Integer;
        AGesVKMenge_G: Decimal;
        AGesVKErzielt_G: Decimal;
        AGesVKWE_G: Decimal;
        AGesVKKalk_G: Decimal;
        AGesBestand_G: Decimal;
        "ASaisRückstand_G": Decimal;
        ASaisWEMenge_G: Decimal;
        ASaisWEEK_G: Decimal;
        ASaisWEvBest_G: Decimal;
        ASaisVKMenge_G: Decimal;
        ASaisVKErzielt_G: Decimal;
        ASaisVKWE_G: Decimal;
        ASaisVKvonWE_G: Decimal;
        ASaisVKKalk_G: Decimal;
        ASaisBestand_G: Decimal;
        HitsFlops_G: Option Hits,Flops;
        HitsFlopsSorting_G: Option Vendor,"Sale Qty.","Real. GS",Inventory,"Season Inventory","Season Purch. Qty.","Season Purch. cost","Season Sale Qty.","Season real. GS";
        HitsFlopsSorting1_G: Option Item,"Sale Qty.","Real. GS",Inventory,"Season Inventory","Season Purch. Qty.","Season Purch. cost","Season Sale Qty.","Season real. GS";
        MaxAnz_G: Integer;
        Ges12_G: Integer;
        Lfd12_G: Integer;
        Ges13_G: Integer;
        Lfd13_G: Integer;
        Window_G1: Dialog;
        a_G: Integer;
        b_G: Integer;
        Anzeigetext_G: Text[250];
        AnzeigeText1_G: Text[250];
        "SaisRückstandVK_G": Decimal;
        "ASaisRückstandVK_G": Decimal;
        "SaisRückstandEK_G": Decimal;
        "ASaisRückstandEK_G": Decimal;
        "SaisRückstandProz_G": Decimal;
        "ASaisRückstandProz_G": Decimal;
        SaisUmlMenge_G: Decimal;
        ASaisUmlMenge_G: Decimal;
        SaisGesMenge_G: Decimal;
        ASaisGesMenge_G: Decimal;
        SaisUmlEK_G: Decimal;
        ASaisUmlEK_G: Decimal;
        SaisUmlvBest_G: Decimal;
        ASaisUmlvBest_G: Decimal;
        SaisGesvBest_G: Decimal;
        ASaisGesvBest_G: Decimal;
        CalculateLbl: Label 'Calculate  #1############\';
        VendorLbl: Label 'Vendor     #3############\';
        ItemLbl: Label 'Item       #5############\';
        Calc__CaptionLbl: Label 'Calc %';
        Sale_fTCaptionLbl: Label 'Sale fT';
        Real_GSCaptionLbl: Label 'Real GS';
        Sale_QtyCaptionLbl: Label 'Sale Qty';
        Rec__fICaptionLbl: Label 'Rec. fI';
        Rec_CostCaptionLbl: Label 'Rec.Cost';
        Rec__Qty_CaptionLbl: Label 'Rec. Qty.';
        Outst_CaptionLbl: Label 'Outst.';
        InventoryCaptionLbl: Label 'Inventory';
        InventoryCaption_Control1117300019Lbl: Label 'Inventory';
        Calc__Caption_Control1117300021Lbl: Label 'Calc %';
        Total_ValuesCaptionLbl: Label 'Total Values';
        Season_ValuesCaptionLbl: Label 'Season Values';
        Real_GSCaption_Control1117300025Lbl: Label 'Real GS';
        Sale_QtyCaption_Control1117300027Lbl: Label 'Sale Qty';
        VendorCaptionLbl: Label 'Vendor';
        Rep__Level__CaptionLbl: Label 'Rep. Level :';
        Season_Filter_CaptionLbl: Label 'Season Filter:';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Period_from___to_CaptionLbl: Label 'Period from - to:';
        Sales_by_VendorCaptionLbl: Label 'Sales by Vendor';
        Location_Filter_CaptionLbl: Label 'Location Filter:';
        Vendor_Filter_CaptionLbl: Label 'Vendor Filter:';
        Outst__SPCaptionLbl: Label 'Outst. SP';
        Outst___CaptionLbl: Label 'Outst. %';
        TRANF_Qty_CaptionLbl: Label 'TRANF Qty.';
        Trans__Purch__CostCaptionLbl: Label 'Trans. Purch. Cost';
        Rec__Total_Qty_CaptionLbl: Label 'Rec. Total Qty.';
        Tr__fICaptionLbl: Label 'Tr. fI';
        Total_fICaptionLbl: Label 'Total fI';
        Outst__UCCaptionLbl: Label 'Outst. UC';

    [Scope('OnPrem')]
    procedure SetFilterDivision(Code_P: Code[10])
    var
        Division_LT: Record Division;
    begin
        FashionStat_GT.SetRange(DivisFT, Code_P);
        Displaytext_G := 'Abteilung ' + Code_P;
        if Division_LT.Get(Code_P) then
            Leveltext_G := 'Abteilung ' + Code_P + ' ' + Division_LT.Description;
    end;

    [Scope('OnPrem')]
    procedure SetFilterMainWaregroup(Code_P: Code[10])
    var
        MWG_LT: Record "Main Waregroup";
    begin
        FashionStat_GT.SetRange(MainWGFT, Code_P);
        Displaytext_G := 'HWG ' + Code_P;
        if MWG_LT.Get(Code_P) then
            Leveltext_G := 'HWG ' + Code_P + ' ' + MWG_LT.Description;
    end;

    [Scope('OnPrem')]
    procedure SetFilterItemCat(Code_P: Code[10])
    var
        ItemCat_LT: Record "Item Category";
    begin
        FashionStat_GT.SetRange(ItemCatFT, Code_P);
        Displaytext_G := 'WG ' + Code_P;
        if ItemCat_LT.Get(Code_P) then
            Leveltext_G := 'WG ' + Code_P + ' ' + ItemCat_LT.Description;
    end;
}

