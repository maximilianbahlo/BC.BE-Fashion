report 5079363 "Main Waregroup KER"
{
    // "Netto VK" anhand des "Lagerwert VK" pro Artikel berechnet
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/MainWaregroupKER.rdlc';

    Caption = 'Item Category KER';

    dataset
    {
        dataitem(Hauptwarengruppen; "Main Waregroup")
        {
            DataItemTableView = SORTING(Code);
            RequestFilterFields = "Code";
            dataitem(Item; Item)
            {
                DataItemLink = "Main Waregroup" = FIELD(Code);
                RequestFilterFields = "No.", "Vendor No.", "Location Filter";

                trigger OnAfterGetRecord()
                begin
                    z_G += 1;
                    Window_G.Update(2, Item."No.");
                    Window_G.Update(7, Round(z_G / Count_G * 10000, 1));

                    // Netto VK berechnen
                    if Item."Price Includes VAT" then begin
                        if VATPostSetup_GT.Get(Item."VAT Bus. Posting Gr. (Price)", Item."VAT Prod. Posting Group") then begin
                            UnitPrice_G := Item."Unit Price" / (1 + VATPostSetup_GT."VAT %" / 100);
                            OriginalUnitPrice_G := UnitPrice_G;
                        end else
                            UnitPrice_G := Item."Unit Price" / (1 + 19 / 100);
                        OriginalUnitPrice_G := UnitPrice_G;
                    end else begin
                        UnitPrice_G := Item."Unit Price";
                        OriginalUnitPrice_G := UnitPrice_G;
                    end;

                    Days_G := EndDate_G - StartDate_G;
                    CalcInventory(i_G, StartDate_G, EndDate_G);
                    CalcMonthValue(i_G, StartDate_G, EndDate_G);
                end;

                trigger OnPreDataItem()
                begin
                    Count_G := Count();
                end;
            }

            trigger OnAfterGetRecord()
            begin
                Clear(z_G);
                Window_G.Update(1, Hauptwarengruppen.Code);
                i_G += 1;
                MWGText_G[i_G] := Hauptwarengruppen.Code + ' ' + Hauptwarengruppen.Description;
                if i_G > 3 then CurrReport.Break();
            end;

            trigger OnPreDataItem()
            begin
                Clear(i_G);
                Clear(OriginalUnitPrice_G);
                Clear(InitInventoryOriginalUnitPrice);
                Clear(EndInventoryOriginalUnitPrice_);
                Clear(PurchaseOriginalUnitPrice_G);
                Clear(PurchaseOriginalCalcPercent_G);
                Clear(UnitPrice_G);
                Clear(PurchaseQuantity);
                Clear(PurchaseValueCost_G);
                Clear(PurchaseUnitPrice_G);
                Clear(PurchasecalcPercent_G);
                Clear(CalcCostOfSalesPerc_G);
                Clear(InitInventoryQuantity_G);
                Clear(InitInventoryUnitPrice_G);
                Clear(InitInventoryValueCost_G);
                Clear(EndInventoryQuantity_G);
                Clear(EndInventoryValueCost_G);
                Clear(EndInventoryUnitPrice_G);
                Clear(AverageInventoryQty_G);
                Clear(AverageInventoryValCost_G);
                Clear(AverageInventoryUnitPrice_G);
                Clear(AverageCalcCostOfSalesPerc_G);
                Clear(AverageCalc_G);
                Clear(PartReductionInventoryPerc_G);
                Clear(LUGQty_G);
                Clear(SaleQuantity_G);
                Clear(SaleDiscQuantity_G);
                Clear(SaleValueCost_G);
                Clear(SaleDiscValueCost_G);
                Clear(SaleAmount_G);
                Clear(SaleDiscAmount_G);
                Clear(DiscAmount_G);
                Clear(DiscFromTotalPerc_G);
                Clear(RealCalcPerc_G);
                Clear(RealCostOfSalesPerc_G);
                Clear(ContributionMargin_G);
                Clear(ContributionMarginPerc_G);
                Clear(SaleDownQtyPercent_G);
                Clear(SaleDownValueCostPerc_G);
                Clear(SaleDownUnitPricePerc_G);

                Clear(SaleDiscQuantity_G);
                Clear(SaleDiscValueCost_G);
                Clear(SaleDiscAmount_G);
                Clear(DiscAmount_G);

                // This function will be deprecated in a future update and we recommend that you do not use it.
                // CurrReport.CreateTotals(PurchaseQuantity, PurchaseValueCost_G, PurchaseUnitPrice_G, InitInventoryQuantity_G, InitInventoryUnitPrice_G,
                //                         InitInventoryValueCost_G, EndInventoryQuantity_G, EndInventoryValueCost_G, EndInventoryUnitPrice_G);
                // CurrReport.CreateTotals(SaleQuantity_G, SaleDiscQuantity_G, SaleValueCost_G, SaleDiscValueCost_G, SaleAmount_G, SaleDiscAmount_G,
                //                         DiscAmount_G, ContributionMargin_G);
                // CurrReport.CreateTotals(PurchasecalcPercent_G, AverageInventoryQty_G, AverageInventoryValCost_G, AverageInventoryUnitPrice_G,
                //                         OriginalUnitPrice_G, InitInventoryOriginalUnitPrice,
                //                         EndInventoryOriginalUnitPrice_, PurchaseOriginalUnitPrice_G, PurchaseOriginalCalcPercent_G);

                Window_G.Open('Errechne Werte für Warengruppe      #1#####\' +
                              'Artikelnummer    #2########################\' +
                              '@7@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@');

                NumberOfItemcat_G := Count();

                if NumberOfItemcat_G > 6 then
                    NumberOfItemcat_G := 6;
            end;
        }
        dataitem("Integer"; "Integer")
        {
            DataItemTableView = SORTING(Number);
            MaxIteration = 1;
            column(FORMAT_WORKDATE_0_4_; Format(WorkDate(), 0, 4))
            {
            }
            column(COMPANYNAME; CompanyName())
            {
            }
            column(USERID; UserId())
            {
            }
            column(Item_GETFILTERS; Item.GetFilters())
            {
            }
            column(PurchaseQuantity_1_; PurchaseQuantity[1])
            {
            }
            column(PurchaseQuantity_2_; PurchaseQuantity[2])
            {
            }
            column(PurchaseQuantity_3_; PurchaseQuantity[3])
            {
            }
            column(PurchaseQuantity_7_; PurchaseQuantity[7])
            {
            }
            column(PurchaseValueCost_G_1_; PurchaseValueCost_G[1])
            {
            }
            column(PurchaseValueCost_G_2_; PurchaseValueCost_G[2])
            {
            }
            column(PurchaseValueCost_G_3_; PurchaseValueCost_G[3])
            {
            }
            column(PurchaseValueCost_G_7_; PurchaseValueCost_G[7])
            {
            }
            column(PurchaseUnitPrice_G_1_; PurchaseUnitPrice_G[1])
            {
            }
            column(PurchaseUnitPrice_G_2_; PurchaseUnitPrice_G[2])
            {
            }
            column(PurchaseUnitPrice_G_3_; PurchaseUnitPrice_G[3])
            {
            }
            column(PurchaseUnitPrice_G_7_; PurchaseUnitPrice_G[7])
            {
            }
            column(PurchasecalcPercent_G_1_; PurchasecalcPercent_G[1])
            {
            }
            column(PurchasecalcPercent_G_2_; PurchasecalcPercent_G[2])
            {
            }
            column(PurchasecalcPercent_G_3_; PurchasecalcPercent_G[3])
            {
            }
            column(PurchasecalcPercent_G_7_; PurchasecalcPercent_G[7])
            {
            }
            column(PurchaseOriginalUnitPrice_G_1_; PurchaseOriginalUnitPrice_G[1])
            {
            }
            column(PurchaseOriginalUnitPrice_G_2_; PurchaseOriginalUnitPrice_G[2])
            {
            }
            column(PurchaseOriginalUnitPrice_G_3_; PurchaseOriginalUnitPrice_G[3])
            {
            }
            column(PurchaseOriginalUnitPrice_G_7_; PurchaseOriginalUnitPrice_G[7])
            {
            }
            column(PurchaseOriginalCalcPercent_G_1_; PurchaseOriginalCalcPercent_G[1])
            {
            }
            column(PurchaseOriginalCalcPercent_G_2_; PurchaseOriginalCalcPercent_G[2])
            {
            }
            column(PurchaseOriginalCalcPercent_G_3_; PurchaseOriginalCalcPercent_G[3])
            {
            }
            column(PurchaseOriginalCalcPercent_G_7_; PurchaseOriginalCalcPercent_G[7])
            {
            }
            column(InitInventoryQuantity_G_1_; InitInventoryQuantity_G[1])
            {
            }
            column(InitInventoryQuantity_G_2_; InitInventoryQuantity_G[2])
            {
            }
            column(InitInventoryQuantity_G_3_; InitInventoryQuantity_G[3])
            {
            }
            column(InitInventoryValueCost_G_1_; InitInventoryValueCost_G[1])
            {
            }
            column(InitInventoryValueCost_G_2_; InitInventoryValueCost_G[2])
            {
            }
            column(InitInventoryValueCost_G_3_; InitInventoryValueCost_G[3])
            {
            }
            column(InitInventoryUnitPrice_G_1_; InitInventoryUnitPrice_G[1])
            {
            }
            column(InitInventoryUnitPrice_G_2_; InitInventoryUnitPrice_G[2])
            {
            }
            column(InitInventoryUnitPrice_G_3_; InitInventoryUnitPrice_G[3])
            {
            }
            column(EndInventoryQuantity_G_1_; EndInventoryQuantity_G[1])
            {
            }
            column(EndInventoryValueCost_G_1_; EndInventoryValueCost_G[1])
            {
            }
            column(EndInventoryQuantity_G_2_; EndInventoryQuantity_G[2])
            {
            }
            column(EndInventoryValueCost_G_2_; EndInventoryValueCost_G[2])
            {
            }
            column(EndInventoryQuantity_G_3_; EndInventoryQuantity_G[3])
            {
            }
            column(EndInventoryValueCost_G_3_; EndInventoryValueCost_G[3])
            {
            }
            column(EndInventoryUnitPrice_G_1_; EndInventoryUnitPrice_G[1])
            {
            }
            column(EndInventoryUnitPrice_G_2_; EndInventoryUnitPrice_G[2])
            {
            }
            column(EndInventoryUnitPrice_G_3_; EndInventoryUnitPrice_G[3])
            {
            }
            column(AverageInventoryQty_G_1_; AverageInventoryQty_G[1])
            {
            }
            column(AverageInventoryQty_G_2_; AverageInventoryQty_G[2])
            {
            }
            column(AverageInventoryQty_G_3_; AverageInventoryQty_G[3])
            {
            }
            column(AverageInventoryQty_G_7_; AverageInventoryQty_G[7])
            {
            }
            column(AverageInventoryValCost_G_1_; AverageInventoryValCost_G[1])
            {
            }
            column(AverageInventoryValCost_G_2_; AverageInventoryValCost_G[2])
            {
            }
            column(AverageInventoryValCost_G_3_; AverageInventoryValCost_G[3])
            {
            }
            column(AverageInventoryValCost_G_7_; AverageInventoryValCost_G[7])
            {
            }
            column(AverageInventoryUnitPrice_G_1_; AverageInventoryUnitPrice_G[1])
            {
            }
            column(AverageInventoryUnitPrice_G_2_; AverageInventoryUnitPrice_G[2])
            {
            }
            column(AverageInventoryUnitPrice_G_3_; AverageInventoryUnitPrice_G[3])
            {
            }
            column(AverageInventoryUnitPrice_G_7_; AverageInventoryUnitPrice_G[7])
            {
            }
            column(AverageCalcCostOfSalesPerc_G_1_; AverageCalcCostOfSalesPerc_G[1])
            {
            }
            column(AverageCalcCostOfSalesPerc_G_2_; AverageCalcCostOfSalesPerc_G[2])
            {
            }
            column(AverageCalcCostOfSalesPerc_G_3_; AverageCalcCostOfSalesPerc_G[3])
            {
            }
            column(AverageCalcCostOfSalesPerc_G_7_; AverageCalcCostOfSalesPerc_G[7])
            {
            }
            column(SaleQuantity_G_1_; SaleQuantity_G[1])
            {
            }
            column(SaleQuantity_G_2_; SaleQuantity_G[2])
            {
            }
            column(SaleQuantity_G_3_; SaleQuantity_G[3])
            {
            }
            column(SaleQuantity_G_7_; SaleQuantity_G[7])
            {
            }
            column(SaleDiscQuantity_G_1_; SaleDiscQuantity_G[1])
            {
            }
            column(SaleDiscQuantity_G_2_; SaleDiscQuantity_G[2])
            {
            }
            column(SaleDiscQuantity_G_3_; SaleDiscQuantity_G[3])
            {
            }
            column(SaleDiscQuantity_G_7_; SaleDiscQuantity_G[7])
            {
            }
            column(SaleValueCost_G_1_; SaleValueCost_G[1])
            {
            }
            column(SaleValueCost_G_2_; SaleValueCost_G[2])
            {
            }
            column(SaleValueCost_G_3_; SaleValueCost_G[3])
            {
            }
            column(SaleValueCost_G_7_; SaleValueCost_G[7])
            {
            }
            column(SaleDiscValueCost_G_1_; SaleDiscValueCost_G[1])
            {
            }
            column(SaleDiscValueCost_G_2_; SaleDiscValueCost_G[2])
            {
            }
            column(SaleDiscValueCost_G_3_; SaleDiscValueCost_G[3])
            {
            }
            column(SaleDiscValueCost_G_7_; SaleDiscValueCost_G[7])
            {
            }
            column(SaleAmount_G_1_; SaleAmount_G[1])
            {
            }
            column(SaleAmount_G_2_; SaleAmount_G[2])
            {
            }
            column(SaleAmount_G_3_; SaleAmount_G[3])
            {
            }
            column(SaleAmount_G_7_; SaleAmount_G[7])
            {
            }
            column(SaleDiscAmount_G_1_; SaleDiscAmount_G[1])
            {
            }
            column(SaleDiscAmount_G_2_; SaleDiscAmount_G[2])
            {
            }
            column(SaleDiscAmount_G_3_; SaleDiscAmount_G[3])
            {
            }
            column(SaleDiscAmount_G_7_; SaleDiscAmount_G[7])
            {
            }
            column(DiscAmount_G_1_; DiscAmount_G[1])
            {
            }
            column(DiscAmount_G_2_; DiscAmount_G[2])
            {
            }
            column(DiscAmount_G_3_; DiscAmount_G[3])
            {
            }
            column(DiscAmount_G_7_; DiscAmount_G[7])
            {
            }
            column(DiscFromTotalPerc_G_1_; DiscFromTotalPerc_G[1])
            {
            }
            column(DiscFromTotalPerc_G_2_; DiscFromTotalPerc_G[2])
            {
            }
            column(DiscFromTotalPerc_G_3_; DiscFromTotalPerc_G[3])
            {
            }
            column(DiscFromTotalPerc_G_7_; DiscFromTotalPerc_G[7])
            {
            }
            column(ContributionMargin_G_1_; ContributionMargin_G[1])
            {
            }
            column(ContributionMargin_G_2_; ContributionMargin_G[2])
            {
            }
            column(ContributionMargin_G_3_; ContributionMargin_G[3])
            {
            }
            column(ContributionMargin_G_7_; ContributionMargin_G[7])
            {
            }
            column(RealCalcPerc_G_1_; RealCalcPerc_G[1])
            {
            }
            column(RealCalcPerc_G_2_; RealCalcPerc_G[2])
            {
            }
            column(RealCalcPerc_G_3_; RealCalcPerc_G[3])
            {
            }
            column(RealCalcPerc_G_7_; RealCalcPerc_G[7])
            {
            }
            column(RealCostOfSalesPerc_G_1_; RealCostOfSalesPerc_G[1])
            {
            }
            column(RealCostOfSalesPerc_G_2_; RealCostOfSalesPerc_G[2])
            {
            }
            column(RealCostOfSalesPerc_G_3_; RealCostOfSalesPerc_G[3])
            {
            }
            column(RealCostOfSalesPerc_G_7_; RealCostOfSalesPerc_G[7])
            {
            }
            column(SaleDownQtyPercent_G_1_; SaleDownQtyPercent_G[1])
            {
            }
            column(SaleDownQtyPercent_G_2_; SaleDownQtyPercent_G[2])
            {
            }
            column(SaleDownQtyPercent_G_3_; SaleDownQtyPercent_G[3])
            {
            }
            column(SaleDownQtyPercent_G_7_; SaleDownQtyPercent_G[7])
            {
            }
            column(SaleDownValueCostPerc_G_1_; SaleDownValueCostPerc_G[1])
            {
            }
            column(SaleDownValueCostPerc_G_2_; SaleDownValueCostPerc_G[2])
            {
            }
            column(SaleDownValueCostPerc_G_3_; SaleDownValueCostPerc_G[3])
            {
            }
            column(SaleDownValueCostPerc_G_7_; SaleDownValueCostPerc_G[7])
            {
            }
            column(LUGQty_G_1_; LUGQty_G[1])
            {
            }
            column(LUGQty_G_2_; LUGQty_G[2])
            {
            }
            column(LUGQty_G_3_; LUGQty_G[3])
            {
            }
            column(LUGQty_G_7_; LUGQty_G[7])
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
            column(about_a_selectable_period_Caption; about_a_selectable_period_CaptionLbl)
            {
            }
            column(Main_Waregroup_Evaluation_over_all_IndicatorCaption; Main_Waregroup_Evaluation_over_all_IndicatorCaptionLbl)
            {
            }
            column(Example_EvaluationCaption; Example_EvaluationCaptionLbl)
            {
            }
            column(BEDAV_Microsoft_Dynamics_NAV_FashionCaption; BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl)
            {
            }
            column(Main_Waregroups_KERCaption; Main_Waregroups_KERCaptionLbl)
            {
            }
            column(Item_Category_KERCaption; Item_Category_KERCaptionLbl)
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
            column(Purchase_Value__Cost_Caption; Purchase_Value__Cost_CaptionLbl)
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
            column(Sale_disc__Value_CostCaption; Sale_disc__Value_CostCaptionLbl)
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
            column(Gross_ProftCaption; Gross_ProftCaptionLbl)
            {
            }
            column(real__Calc__Caption; real__Calc__CaptionLbl)
            {
            }
            column(real__Cost_of_Sales__Caption; real__Cost_of_Sales__CaptionLbl)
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
            column(Main_Waregroups_Caption; Main_Waregroups_CaptionLbl)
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
        NumberOfItemcat_G: Integer;
        Days_G: Integer;
        Window_G: Dialog;
        Count_G: Integer;
        z_G: Integer;
        MWGText_G: array[7] of Text[100];
        EndDate_G: Date;
        PurchaseOriginalCalcPercent_G: array[7] of Decimal;
        OriginalUnitPrice_G: Decimal;
        i_G: Integer;
        UnitPrice_G: Decimal;
        StartDate_G: Date;
        PurchaseQuantity: array[7] of Decimal;
        PurchaseValueCost_G: array[7] of Decimal;
        PurchaseUnitPrice_G: array[7] of Decimal;
        PurchaseOriginalUnitPrice_G: array[7] of Decimal;
        PurchasecalcPercent_G: array[7] of Decimal;
        CalcCostOfSalesPerc_G: array[7] of Decimal;
        InitInventoryQuantity_G: array[7] of Decimal;
        InitInventoryUnitPrice_G: array[7] of Decimal;
        InitInventoryOriginalUnitPrice: array[7] of Decimal;
        InitInventoryValueCost_G: array[7] of Decimal;
        EndInventoryQuantity_G: array[7] of Decimal;
        EndInventoryValueCost_G: array[7] of Decimal;
        EndInventoryUnitPrice_G: array[7] of Decimal;
        EndInventoryOriginalUnitPrice_: array[7] of Decimal;
        AverageInventoryQty_G: array[7] of Decimal;
        AverageInventoryValCost_G: array[7] of Decimal;
        AverageInventoryUnitPrice_G: array[7] of Decimal;
        AverageCalcCostOfSalesPerc_G: array[7] of Decimal;
        AverageCalc_G: array[7] of Decimal;
        PartReductionInventoryPerc_G: array[7] of Decimal;
        LUGQty_G: array[7] of Decimal;
        SaleQuantity_G: array[7] of Decimal;
        SaleDiscQuantity_G: array[7] of Decimal;
        SaleValueCost_G: array[7] of Decimal;
        SaleDiscValueCost_G: array[7] of Decimal;
        SaleAmount_G: array[7] of Decimal;
        SaleDiscAmount_G: array[7] of Decimal;
        DiscAmount_G: array[7] of Decimal;
        DiscFromTotalPerc_G: array[7] of Decimal;
        RealCalcPerc_G: array[7] of Decimal;
        RealCostOfSalesPerc_G: array[7] of Decimal;
        ContributionMargin_G: array[7] of Decimal;
        ContributionMarginPerc_G: array[7] of Decimal;
        SaleDownQtyPercent_G: array[7] of Decimal;
        SaleDownValueCostPerc_G: array[7] of Decimal;
        SaleDownUnitPricePerc_G: array[7] of Decimal;
        about_a_selectable_period_CaptionLbl: Label 'about a selectable period.';
        Main_Waregroup_Evaluation_over_all_IndicatorCaptionLbl: Label 'Main Waregroup Evaluation over all Indicator';
        Example_EvaluationCaptionLbl: Label 'Example Evaluation';
        BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl: Label 'BEDAV Microsoft Dynamics NAV Fashion';
        Main_Waregroups_KERCaptionLbl: Label 'Main Waregroups KER';
        Item_Category_KERCaptionLbl: Label 'Item Category KER';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        FilterCaptionLbl: Label 'Filter';
        TotalCaptionLbl: Label 'Total';
        Purchase_Qty_CaptionLbl: Label 'Purchase Qty.';
        Purchase_Value__Cost_CaptionLbl: Label 'Purchase Value (Cost)';
        Purchase_Value_NetCaptionLbl: Label 'Purchase Value Net';
        Purch__Calc___CaptionLbl: Label 'Purch. Calc. %';
        Purch__Orig__Value_NetCaptionLbl: Label 'Purch. Orig. Value Net';
        Orig__Purch__CalcCaptionLbl: Label 'Orig. Purch.-Calc';
        Init__Inventory_Qty_CaptionLbl: Label 'Init. Inventory Qty:';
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
        Sale_disc__Value_CostCaptionLbl: Label 'Sale disc. Value Cost';
        Sale_ValueCaptionLbl: Label 'Sale Value';
        Sale_disc__ValueCaptionLbl: Label 'Sale disc. Value';
        Discount_AmountCaptionLbl: Label 'Discount Amount';
        Discount__CaptionLbl: Label 'Discount %';
        Gross_ProftCaptionLbl: Label 'Gross Proft';
        real__Calc__CaptionLbl: Label 'real. Calc %';
        real__Cost_of_Sales__CaptionLbl: Label 'real. Cost of Sales %';
        Sale_Down__CaptionLbl: Label 'Sale Down %';
        Sale_Down_Value__Cost___CaptionLbl: Label 'Sale Down Value (Cost) %';
        RIT_Qty_CaptionLbl: Label 'RIT Qty.';
        Main_Waregroups_CaptionLbl: Label 'Main Waregroups:';

    [Scope('OnPrem')]
    procedure CalcInventory(P_P: Integer; StartDate_P: Date; EndDate_P: Date)
    begin
        // Anf.Bestand
        FashionStatistic_GT.SetFilter(ItemFT, Item."No.");
        FashionStatistic_GT.SetRange(DateFT);
        FashionStatistic_GT.SetFilter(DateFT, Format(CalcDate('<-1T>', StartDate_P)));
        FashionStatistic_GT.CalcFields("Inventory Quantity", "Inventory Value (Cost)");
        InitInventoryQuantity_G[P_P] := FashionStatistic_GT."Inventory Quantity" + InitInventoryQuantity_G[P_P];
        InitInventoryValueCost_G[P_P] := FashionStatistic_GT."Inventory Value (Cost)" + InitInventoryValueCost_G[P_P];
        InitInventoryUnitPrice_G[P_P] := (FashionStatistic_GT."Inventory Quantity" * UnitPrice_G) + InitInventoryUnitPrice_G[P_P];
        InitInventoryOriginalUnitPrice[P_P] := (FashionStatistic_GT."Inventory Quantity" * OriginalUnitPrice_G) +
        InitInventoryOriginalUnitPrice[P_P];

        // Endbestand
        FashionStatistic_GT.SetRange(DateFT);
        FashionStatistic_GT.SetRange(DateFT, EndDate_P);
        FashionStatistic_GT.CalcFields("Inventory Quantity", "Inventory Value (Cost)");
        EndInventoryQuantity_G[P_P] := FashionStatistic_GT."Inventory Quantity" + EndInventoryQuantity_G[P_P];
        EndInventoryValueCost_G[P_P] := FashionStatistic_GT."Inventory Value (Cost)" + EndInventoryValueCost_G[P_P];
        EndInventoryUnitPrice_G[P_P] := (FashionStatistic_GT."Inventory Quantity" * UnitPrice_G) + EndInventoryUnitPrice_G[P_P];
        EndInventoryOriginalUnitPrice_[P_P] := (FashionStatistic_GT."Inventory Quantity" * OriginalUnitPrice_G) +
        EndInventoryOriginalUnitPrice_[P_P];

        // Durchschnitte berechnen
        AverageInventoryQty_G[P_P] := (InitInventoryQuantity_G[P_P] + EndInventoryQuantity_G[P_P]) / 2;
        AverageInventoryValCost_G[P_P] := (InitInventoryValueCost_G[P_P] + EndInventoryValueCost_G[P_P]) / 2;
        AverageInventoryUnitPrice_G[P_P] := (InitInventoryUnitPrice_G[P_P] + EndInventoryUnitPrice_G[P_P]) / 2;
        if AverageInventoryValCost_G[P_P] <> 0 then
            AverageCalcCostOfSalesPerc_G[P_P] := (AverageInventoryUnitPrice_G[P_P] / AverageInventoryValCost_G[P_P] * 100) - 100
        else
            AverageCalcCostOfSalesPerc_G[P_P] := 0;

        if AverageInventoryUnitPrice_G[P_P] <> 0 then
            AverageCalc_G[P_P] := AverageInventoryValCost_G[P_P] / AverageInventoryUnitPrice_G[P_P] * 100
        else
            AverageCalc_G[P_P] := 0;
    end;

    [Scope('OnPrem')]
    procedure CalcMonthValue(P_P: Integer; StartDate_P: Date; EndDate_P: Date)
    begin
        Item.SetRange("Date Filter");
        Item.SetRange("Date Filter", StartDate_P, EndDate_P);
        Item.CalcFields("Positive Adjmt. (Qty.)", "Negative Adjmt. (Qty.)", "Purchases (LCY)", "Sales (LCY)",
                        "Positive Adjmt. (LCY)", "Negative Adjmt. (LCY)", "Transferred (Qty.)", "Transferred (LCY)");

        FashionStatistic_GT.SetFilter(ItemFT, Item."No.");
        FashionStatistic_GT.SetRange(DateFT);
        FashionStatistic_GT.SetRange(DateFT, StartDate_P, EndDate_P);
        FashionStatistic_GT.CalcFields("Sale Quantity", "Purchase Quantity", "Sale Value (Cost)",
                                       "Sale Value Net", "Purchase Value (Cost)");

        PurchaseQuantity[P_P] := FashionStatistic_GT."Purchase Quantity" + Item."Positive Adjmt. (Qty.)" -
                                 Item."Negative Adjmt. (Qty.)" + Item."Transferred (Qty.)" +
                                 PurchaseQuantity[P_P];
        PurchaseValueCost_G[P_P] := FashionStatistic_GT."Purchase Value (Cost)" + Item."Positive Adjmt. (LCY)" -
                                     Item."Negative Adjmt. (LCY)" + Item."Transferred (LCY)" +
                                     PurchaseValueCost_G[P_P];
        PurchaseUnitPrice_G[P_P] := ((FashionStatistic_GT."Purchase Quantity" + Item."Positive Adjmt. (Qty.)" -
                                      Item."Negative Adjmt. (Qty.)" + Item."Transferred (Qty.)") *
                                      UnitPrice_G) + PurchaseUnitPrice_G[P_P];

        PurchaseOriginalUnitPrice_G[P_P] := ((FashionStatistic_GT."Purchase Quantity" + Item."Positive Adjmt. (Qty.)" -
                                              Item."Negative Adjmt. (Qty.)" + Item."Transferred (Qty.)") *
                                              OriginalUnitPrice_G) + PurchaseOriginalUnitPrice_G[P_P];

        SaleQuantity_G[P_P] := FashionStatistic_GT."Sale Quantity" + SaleQuantity_G[P_P];
        SaleValueCost_G[P_P] := FashionStatistic_GT."Sale Value (Cost)" + SaleValueCost_G[P_P];
        SaleAmount_G[P_P] := FashionStatistic_GT."Sale Value Net" + SaleAmount_G[P_P];

        if SaleValueCost_G[P_P] <> 0 then
            RealCalcPerc_G[P_P] := Round(SaleAmount_G[P_P] / SaleValueCost_G[P_P] * 100) - 100
        else
            RealCalcPerc_G[P_P] := 0;

        if SaleAmount_G[P_P] <> 0 then
            RealCostOfSalesPerc_G[P_P] := Round(SaleValueCost_G[P_P] / SaleAmount_G[P_P] * 100)
        else
            RealCostOfSalesPerc_G[P_P] := 0;

        ContributionMargin_G[P_P] := SaleAmount_G[P_P] - SaleValueCost_G[P_P];

        if (PurchaseQuantity[P_P] + InitInventoryQuantity_G[P_P]) <> 0 then
            SaleDownQtyPercent_G[P_P] := SaleQuantity_G[P_P] / (PurchaseQuantity[P_P] + InitInventoryQuantity_G[P_P]) * 100
        else
            SaleDownQtyPercent_G[P_P] := 0;
        if (PurchaseValueCost_G[P_P] + InitInventoryValueCost_G[P_P]) <> 0 then
            SaleDownValueCostPerc_G[P_P] := SaleValueCost_G[P_P] / (PurchaseValueCost_G[P_P] + InitInventoryValueCost_G[P_P]) * 100
        else
            SaleDownValueCostPerc_G[P_P] := 0;
        if PurchaseValueCost_G[P_P] <> 0 then
            PurchasecalcPercent_G[P_P] := (PurchaseUnitPrice_G[P_P] / PurchaseValueCost_G[P_P] * 100) - 100
        else
            PurchasecalcPercent_G[P_P] := 0;

        if PurchaseValueCost_G[P_P] <> 0 then
            PurchaseOriginalCalcPercent_G[P_P] := (PurchaseOriginalUnitPrice_G[P_P] / PurchaseValueCost_G[P_P] * 100) - 100
        else
            PurchaseOriginalCalcPercent_G[P_P] := 0;

        if AverageInventoryQty_G[P_P] <> 0 then
            LUGQty_G[P_P] := Round((SaleQuantity_G[P_P] / Days_G * 364) / AverageInventoryQty_G[P_P])
        else
            LUGQty_G[P_P] := 0;

        // Reduzierte Werte errechnen
        ValueEntry_GT.SetCurrentKey("Item No.", "Item Ledger Entry Type", "Entry Type", "Item Charge No.",
          "Location Code", "Variant Code", "Expected Cost", "Posting Date");
        ValueEntry_GT.SetRange("Item No.", Item."No.");
        ValueEntry_GT.SetRange("Item Ledger Entry Type", ValueEntry_GT."Item Ledger Entry Type"::Sale);
        ValueEntry_GT.SetRange("Posting Date", StartDate_P, EndDate_P);
        ValueEntry_GT.SetFilter("Discount Amount", '<>%1', 0);
        if Item.GetFilter("Location Filter") <> '' then
            ValueEntry_GT.SetFilter("Location Code", Item.GetFilter("Location Filter"))
        else
            ValueEntry_GT.SetRange("Location Code");

        if ValueEntry_GT.Find('-') then
            repeat
                SaleDiscQuantity_G[P_P] := SaleDiscQuantity_G[P_P] + ValueEntry_GT."Invoiced Quantity" * -1;
                SaleDiscValueCost_G[P_P] := SaleDiscValueCost_G[P_P] + ValueEntry_GT."Cost Amount (Actual)" * -1;
                SaleDiscAmount_G[P_P] := SaleDiscAmount_G[P_P] + ValueEntry_GT."Sales Amount (Actual)";
                DiscAmount_G[P_P] := DiscAmount_G[P_P] + ValueEntry_GT."Discount Amount" * -1;
            until ValueEntry_GT.Next() = 0;

        if SaleAmount_G[P_P] <> 0 then
            DiscFromTotalPerc_G[P_P] := Round(DiscAmount_G[P_P] / SaleAmount_G[P_P] * 100)
        else
            DiscFromTotalPerc_G[P_P] := 0;
    end;

    [Scope('OnPrem')]
    procedure CalcSumValues()
    begin
        PurchaseQuantity[7] := PurchaseQuantity[1] + PurchaseQuantity[2] + PurchaseQuantity[3] +
                              PurchaseQuantity[4] + PurchaseQuantity[5] + PurchaseQuantity[6];
        PurchaseValueCost_G[7] := PurchaseValueCost_G[1] + PurchaseValueCost_G[2] + PurchaseValueCost_G[3] +
                                  PurchaseValueCost_G[4] + PurchaseValueCost_G[5] + PurchaseValueCost_G[6];
        PurchaseUnitPrice_G[7] := PurchaseUnitPrice_G[1] + PurchaseUnitPrice_G[2] + PurchaseUnitPrice_G[3] +
                                  PurchaseUnitPrice_G[4] + PurchaseUnitPrice_G[5] + PurchaseUnitPrice_G[6];
        PurchaseOriginalUnitPrice_G[7] := PurchaseOriginalUnitPrice_G[1] + PurchaseOriginalUnitPrice_G[2] + PurchaseOriginalUnitPrice_G[3] +
                                          PurchaseOriginalUnitPrice_G[4] + PurchaseOriginalUnitPrice_G[5] + PurchaseOriginalUnitPrice_G[6];
        SaleQuantity_G[7] := SaleQuantity_G[1] + SaleQuantity_G[2] + SaleQuantity_G[3] +
                             SaleQuantity_G[4] + SaleQuantity_G[5] + SaleQuantity_G[6];
        SaleDiscQuantity_G[7] := SaleDiscQuantity_G[1] + SaleDiscQuantity_G[2] + SaleDiscQuantity_G[3] +
                                 SaleDiscQuantity_G[4] + SaleDiscQuantity_G[5] + SaleDiscQuantity_G[6];
        SaleValueCost_G[7] := SaleValueCost_G[1] + SaleValueCost_G[2] + SaleValueCost_G[3] +
                              SaleValueCost_G[4] + SaleValueCost_G[5] + SaleValueCost_G[6];
        SaleDiscValueCost_G[7] := SaleDiscValueCost_G[1] + SaleDiscValueCost_G[2] + SaleDiscValueCost_G[3] +
                                  SaleDiscValueCost_G[4] + SaleDiscValueCost_G[5] + SaleDiscValueCost_G[6];
        SaleAmount_G[7] := SaleAmount_G[1] + SaleAmount_G[2] + SaleAmount_G[3] +
                           SaleAmount_G[4] + SaleAmount_G[5] + SaleAmount_G[6];
        SaleDiscAmount_G[7] := SaleDiscAmount_G[1] + SaleDiscAmount_G[2] + SaleDiscAmount_G[3] +
                               SaleDiscAmount_G[4] + SaleDiscAmount_G[5] + SaleDiscAmount_G[6];
        DiscAmount_G[7] := DiscAmount_G[1] + DiscAmount_G[2] + DiscAmount_G[3] +
                           DiscAmount_G[4] + DiscAmount_G[5] + DiscAmount_G[6];
        ContributionMargin_G[7] := ContributionMargin_G[1] + ContributionMargin_G[2] + ContributionMargin_G[3] +
                                   ContributionMargin_G[4] + ContributionMargin_G[5] + ContributionMargin_G[6];
        if SaleAmount_G[7] <> 0 then
            DiscFromTotalPerc_G[7] := Round(DiscAmount_G[7] / SaleAmount_G[7] * 100)
        else
            DiscFromTotalPerc_G[7] := 0;

        if SaleValueCost_G[7] <> 0 then
            RealCalcPerc_G[7] := Round(SaleAmount_G[7] / SaleValueCost_G[7] * 100) - 100
        else
            RealCalcPerc_G[7] := 0;

        if SaleAmount_G[7] <> 0 then
            RealCostOfSalesPerc_G[7] := Round(SaleValueCost_G[7] / SaleAmount_G[7] * 100)
        else
            RealCostOfSalesPerc_G[7] := 0;

        ContributionMargin_G[7] := SaleAmount_G[7] - SaleValueCost_G[7];

        if (PurchaseQuantity[7] + InitInventoryQuantity_G[1] + InitInventoryQuantity_G[2] +
            +InitInventoryQuantity_G[3] + InitInventoryQuantity_G[4] + InitInventoryQuantity_G[5] + InitInventoryQuantity_G[6]) <> 0
        then
            SaleDownQtyPercent_G[7] := (SaleQuantity_G[7]) /
                                        (PurchaseQuantity[7] + InitInventoryQuantity_G[1] + InitInventoryQuantity_G[2] +
                                         PurchaseQuantity[3] + InitInventoryQuantity_G[4] +
                                         InitInventoryQuantity_G[5] + InitInventoryQuantity_G[6]) * 100
        else
            SaleDownQtyPercent_G[7] := 0;

        if (PurchaseValueCost_G[7] + InitInventoryValueCost_G[1] + InitInventoryValueCost_G[2] + InitInventoryValueCost_G[3] +
            InitInventoryValueCost_G[4] + InitInventoryValueCost_G[5] + InitInventoryValueCost_G[6]) <> 0
        then
            SaleDownValueCostPerc_G[7] := (SaleValueCost_G[7]) /
                                         (PurchaseValueCost_G[7] + InitInventoryValueCost_G[1] + InitInventoryValueCost_G[2] +
                                          InitInventoryValueCost_G[3] + InitInventoryValueCost_G[4] + InitInventoryValueCost_G[5] +
                                          InitInventoryValueCost_G[6]) * 100
        else
            SaleDownValueCostPerc_G[7] := 0;

        if PurchaseValueCost_G[7] <> 0 then
            PurchasecalcPercent_G[7] := (PurchaseUnitPrice_G[7] / PurchaseValueCost_G[7] * 100) - 100
        else
            PurchasecalcPercent_G[7] := 0;

        if PurchaseValueCost_G[7] <> 0 then
            PurchaseOriginalCalcPercent_G[7] := (PurchaseOriginalUnitPrice_G[7] / PurchaseValueCost_G[7] * 100) - 100
        else
            PurchaseOriginalCalcPercent_G[7] := 0;

        // Durchschnitte berechnen
        AverageInventoryQty_G[7] := Round(((InitInventoryQuantity_G[1] + EndInventoryQuantity_G[1]) / 2 +
                        (InitInventoryQuantity_G[2] + EndInventoryQuantity_G[2]) / 2 +
                        (InitInventoryQuantity_G[3] + EndInventoryQuantity_G[3]) / 2 +
                        (InitInventoryQuantity_G[4] + EndInventoryQuantity_G[4]) / 2 +
                        (InitInventoryQuantity_G[5] + EndInventoryQuantity_G[5]) / 2 +
                        (InitInventoryQuantity_G[6] + EndInventoryQuantity_G[6]) / 2) / NumberOfItemcat_G);
        AverageInventoryValCost_G[7] := Round(((InitInventoryValueCost_G[1] + EndInventoryValueCost_G[1]) / 2 +
                          (InitInventoryValueCost_G[2] + EndInventoryValueCost_G[2]) / 2 +
                          (InitInventoryValueCost_G[3] + EndInventoryValueCost_G[3]) / 2 +
                          (InitInventoryValueCost_G[4] + EndInventoryValueCost_G[4]) / 2 +
                          (InitInventoryValueCost_G[5] + EndInventoryValueCost_G[5]) / 2 +
                          (InitInventoryValueCost_G[6] + EndInventoryValueCost_G[6]) / 2) / NumberOfItemcat_G);

        AverageInventoryUnitPrice_G[7] := Round(((InitInventoryUnitPrice_G[1] + EndInventoryUnitPrice_G[1]) / 2 +
                             (InitInventoryUnitPrice_G[2] + EndInventoryUnitPrice_G[2]) / 2 +
                             (InitInventoryUnitPrice_G[3] + EndInventoryUnitPrice_G[3]) / 2 +
                             (InitInventoryUnitPrice_G[4] + EndInventoryUnitPrice_G[4]) / 2 +
                             (InitInventoryUnitPrice_G[5] + EndInventoryUnitPrice_G[5]) / 2 +
                             (InitInventoryUnitPrice_G[6] + EndInventoryUnitPrice_G[6]) / 2) / NumberOfItemcat_G);

        if AverageInventoryValCost_G[7] <> 0 then
            AverageCalcCostOfSalesPerc_G[7] := (AverageInventoryUnitPrice_G[7] / AverageInventoryValCost_G[7] * 100) - 100
        else
            AverageCalcCostOfSalesPerc_G[7] := 0;

        if AverageInventoryUnitPrice_G[7] <> 0 then
            AverageCalc_G[7] := AverageInventoryValCost_G[7] / AverageInventoryUnitPrice_G[7] * 100
        else
            AverageCalc_G[7] := 0;

        if AverageInventoryQty_G[7] <> 0 then
            LUGQty_G[7] := Round((SaleQuantity_G[7] / Days_G * 364 / NumberOfItemcat_G) / AverageInventoryQty_G[7])
        else
            LUGQty_G[7] := 0;
    end;

    [Scope('OnPrem')]
    procedure ValuesForSumList()
    var
        P_L: Integer;
    begin
        for P_L := 1 to 3 do begin
            if SaleAmount_G[P_L] <> 0 then
                DiscFromTotalPerc_G[P_L] := Round(DiscAmount_G[P_L] / SaleAmount_G[P_L] * 100)
            else
                DiscFromTotalPerc_G[P_L] := 0;

            if AverageInventoryQty_G[P_L] <> 0 then
                LUGQty_G[P_L] := Round((SaleQuantity_G[P_L] / Days_G * 364) / AverageInventoryQty_G[P_L])
            else
                LUGQty_G[P_L] := 0;

            if PurchaseValueCost_G[P_L] <> 0 then
                PurchasecalcPercent_G[P_L] := (PurchaseUnitPrice_G[P_L] / PurchaseValueCost_G[P_L] * 100) - 100
            else
                PurchasecalcPercent_G[P_L] := 0;
            if PurchaseValueCost_G[P_L] <> 0 then
                PurchaseOriginalCalcPercent_G[P_L] := (PurchaseOriginalUnitPrice_G[P_L] / PurchaseValueCost_G[P_L] * 100) - 100
            else
                PurchaseOriginalCalcPercent_G[P_L] := 0;

            if AverageInventoryValCost_G[P_L] <> 0 then
                AverageCalcCostOfSalesPerc_G[P_L] := (AverageInventoryUnitPrice_G[P_L] / AverageInventoryValCost_G[P_L] * 100) - 100
            else
                AverageCalcCostOfSalesPerc_G[P_L] := 0;

            if SaleValueCost_G[P_L] <> 0 then
                RealCalcPerc_G[P_L] := Round(SaleAmount_G[P_L] / SaleValueCost_G[P_L] * 100) - 100
            else
                RealCalcPerc_G[P_L] := 0;

            if SaleAmount_G[P_L] <> 0 then
                RealCostOfSalesPerc_G[P_L] := Round(SaleValueCost_G[P_L] / SaleAmount_G[P_L] * 100)
            else
                RealCostOfSalesPerc_G[P_L] := 0;

            if (PurchaseQuantity[P_L] + InitInventoryQuantity_G[P_L]) <> 0 then
                SaleDownQtyPercent_G[P_L] := SaleQuantity_G[P_L] / (PurchaseQuantity[P_L] + InitInventoryQuantity_G[P_L]) * 100
            else
                SaleDownQtyPercent_G[P_L] := 0;

            if SaleValueCost_G[P_L] <> 0 then
                SaleDownValueCostPerc_G[P_L] := SaleValueCost_G[P_L] / (PurchaseValueCost_G[P_L] + InitInventoryValueCost_G[P_L]) * 100
            else
                SaleDownValueCostPerc_G[P_L] := 0;
        end;
    end;
}

