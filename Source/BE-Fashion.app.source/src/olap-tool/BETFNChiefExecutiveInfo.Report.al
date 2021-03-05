/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
report 5407616 "BET FN Chief Executive Info"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/ChiefExecutiveInfo.rdlc';
    Caption = 'Chief Executive Info';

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
            column(ShowOldGoods_G; ShowOldGoods_G)
            {
            }
            column(ShowSizeMatrix_G; ShowSizeMatrix_G)
            {
            }
        }
        dataitem("Param. Chief Executive Info"; "BET FN Param Chief Exectv Info")
        {
            DataItemTableView = SORTING("Request ID");
            column(ItemFilterText_Parameter; "Param. Chief Executive Info"."Item Filter Text")
            {
            }
            column(BrandFilterText_Parameter; "Param. Chief Executive Info"."Brand Filter Text")
            {
            }
            column(LocationFilterText_Parameter; "Param. Chief Executive Info"."Location Filter Text")
            {
            }
            column(SeasonFilterText_Parameter; "Param. Chief Executive Info"."Season Filter Text")
            {
            }
            column(ItemCategoryFilterText_Parameter; "Param. Chief Executive Info"."Item Category Filter Text")
            {
            }
            column(MainWaregroupFilterText_Parameter; "Param. Chief Executive Info"."Main Waregroup Filter Text")
            {
            }
            column(DivisionFilterText_Parameter; "Param. Chief Executive Info"."Division Filter Text")
            {
            }
            column(VendorFilterText_Parameter; "Param. Chief Executive Info"."Vendor Filter Text")
            {
            }
            column(CustomerFilterText_Parameter; "Param. Chief Executive Info"."Customer Filter Text")
            {
            }
            column(OrderTypeFilterText_Parameter; "Param. Chief Executive Info"."Order Type Filter Text")
            {
            }
            column(AgentFilterText_Parameter; "Param. Chief Executive Info"."Agent Filter Text")
            {
            }
            column(StartDate_Parameter; "Param. Chief Executive Info"."Start Date")
            {
            }
            column(EndDate_Parameter; "Param. Chief Executive Info"."End Date")
            {
            }
            dataitem(Results; "BET FN Rslts Chief Exectv Info")
            {
                DataItemTableView = SORTING("Rec ID");
                column(RecID_Results; Results."Rec ID")
                {
                }
                column(RequestID_Results; Results."Request ID")
                {
                }
                column(ItemCategory_Results; Results."Item Category")
                {
                }
                column(ItemCatDescription_Results; ItemCatDescription_G)
                {
                }
                column(VendorNo_Results; Results."Vendor No.")
                {
                }
                column(VendorName_Results; VendorName_G)
                {
                }
                column(LineType_Results; Results."Line Type")
                {
                }
                column(ItemNo_Results; Results."Item No.")
                {
                }
                column(ItemDescription_Results; ItemDescription_G)
                {
                }
                column(StartDate_Results; Results."Start Date")
                {
                }
                column(EndDate_Results; Results."End Date")
                {
                }
                column(Quantity_Results; Results.Quantity)
                {
                }
                column(CostAmount_Results; CostAmount_G)
                {
                }
                column(CostAmountNew_Results; Results."Cost Amount New")
                {
                }
                column(CostAmountOld_Results; Results."Cost Amount Old")
                {
                }
                column(GrossSalesAmount_Results; GrossSalesAmount_G)
                {
                }
                column(GrossSalesAmountNew_Results; Results."Gross Sales Amount New")
                {
                }
                column(GrossSalesAmountOld_Results; Results."Gross Sales Amount Old")
                {
                }
                column(Margin_Results; Margin_G)
                {
                }
                column(AverageGrossSalesPrice_Results; Results."Average Gross Sales Price")
                {
                }
                column(GrossProfit_Results; Results."Gross Profit")
                {
                }
                column(LUG_Results; Results.LUG)
                {
                }
                column(SuccessFigure_Results; Results."Success Figure")
                {
                }
                column(Size1_Results; Results."Size 1")
                {
                }
                column(Size2_Results; Results."Size 2")
                {
                }
                column(Size3_Results; Results."Size 3")
                {
                }
                column(Size4_Results; Results."Size 4")
                {
                }
                column(Size5_Results; Results."Size 5")
                {
                }
                column(Size6_Results; Results."Size 6")
                {
                }
                column(Size7_Results; Results."Size 7")
                {
                }
                column(Size8_Results; Results."Size 8")
                {
                }
                column(Size9_Results; Results."Size 9")
                {
                }
                column(Size10_Results; Results."Size 10")
                {
                }
                column(Size11_Results; Results."Size 11")
                {
                }
                column(Size12_Results; Results."Size 12")
                {
                }
                column(Size13_Results; Results."Size 13")
                {
                }
                column(Size14_Results; Results."Size 14")
                {
                }
                column(Size15_Results; Results."Size 15")
                {
                }
                column(Size16_Results; Results."Size 16")
                {
                }
                column(Size17_Results; Results."Size 17")
                {
                }
                column(Size18_Results; Results."Size 18")
                {
                }
                column(Size19_Results; Results."Size 19")
                {
                }
                column(Size20_Results; Results."Size 20")
                {
                }
                column(QuantityTotal_Results; Results."Quantity Total")
                {
                }
                column(Quantity1_Results; Results."Quantity 1")
                {
                }
                column(Quantity2_Results; Results."Quantity 2")
                {
                }
                column(Quantity3_Results; Results."Quantity 3")
                {
                }
                column(Quantity4_Results; Results."Quantity 4")
                {
                }
                column(Quantity5_Results; Results."Quantity 5")
                {
                }
                column(Quantity6_Results; Results."Quantity 6")
                {
                }
                column(Quantity7_Results; Results."Quantity 7")
                {
                }
                column(Quantity8_Results; Results."Quantity 8")
                {
                }
                column(Quantity9_Results; Results."Quantity 9")
                {
                }
                column(Quantity10_Results; Results."Quantity 10")
                {
                }
                column(Quantity11_Results; Results."Quantity 11")
                {
                }
                column(Quantity12_Results; Results."Quantity 12")
                {
                }
                column(Quantity13_Results; Results."Quantity 13")
                {
                }
                column(Quantity14_Results; Results."Quantity 14")
                {
                }
                column(Quantity15_Results; Results."Quantity 15")
                {
                }
                column(Quantity16_Results; Results."Quantity 16")
                {
                }
                column(Quantity17_Results; Results."Quantity 17")
                {
                }
                column(Quantity18_Results; Results."Quantity 18")
                {
                }
                column(Quantity19_Results; Results."Quantity 19")
                {
                }
                column(Quantity20_Results; Results."Quantity 20")
                {
                }
                column(ItemCatSalesQty_G; ItemCatSalesQty_G)
                {
                }
                column(ItemCatSalesCostAmount_G; ItemCatSalesCostAmount_G)
                {
                }
                column(ItemCatSalesCostAmountOld_G; ItemCatSalesCostAmountOld_G)
                {
                }
                column(ItemCatSalesCostAmountNew_G; ItemCatSalesCostAmountNew_G)
                {
                }
                column(ItemCatSalesGrossAmount_G; ItemCatSalesGrossAmount_G)
                {
                }
                column(ItemCatSalesGrossAmountOld_G; ItemCatSalesGrossAmountOld_G)
                {
                }
                column(ItemCatSalesGrossAmountNew_G; ItemCatSalesGrossAmountNew_G)
                {
                }
                column(ItemCatSalesAverageSalesPrice_G; ItemCatSalesAverageSalesPrice_G)
                {
                }
                column(ItemCatSalesMargin_G; ItemCatSalesMargin_G)
                {
                }
                column(ItemCatSalesRate_G; ItemCatSalesRate_G)
                {
                }
                column(ItemCatSalesOld_G; ItemCatSalesOld_G)
                {
                }
                column(ItemCatPurchQty_G; ItemCatPurchQty_G)
                {
                }
                column(ItemCatPurchCostAmount_G; ItemCatPurchCostAmount_G)
                {
                }
                column(ItemCatPurchGrossAmount_G; ItemCatPurchGrossAmount_G)
                {
                }
                column(ItemCatPurchMargin_G; ItemCatPurchMargin_G)
                {
                }
                column(ItemCatInvtQty_G; ItemCatInvtQty_G)
                {
                }
                column(ItemCatInvtCostAmount_G; ItemCatInvtCostAmount_G)
                {
                }
                column(ItemCatInvtCostAmountOld_G; ItemCatInvtCostAmountOld_G)
                {
                }
                column(ItemCatInvtCostAmountNew_G; ItemCatInvtCostAmountNew_G)
                {
                }
                column(ItemCatInvtMargin_G; ItemCatInvtMargin_G)
                {
                }
                column(ItemCatInvtOld_G; ItemCatInvtOld_G)
                {
                }
                column(ItemCatOrderQty_G; ItemCatOrderQty_G)
                {
                }
                column(ItemCatOrderCostAmount_G; ItemCatOrderCostAmount_G)
                {
                }
                column(ItemCatProfitGrossProfit_G; ItemCatProfitGrossProfit_G)
                {
                }
                column(ItemCatProfitGrossProfitRate_G; ItemCatProfitGrossProfitRate_G)
                {
                }
                column(ItemCatProfitLUG_G; ItemCatProfitLUG_G)
                {
                }
                column(ItemCatProfitSuccessFigure_G; ItemCatProfitSuccessFigure_G)
                {
                }
                column(ItemSalesQty_G; ItemSalesQty_G)
                {
                }
                column(ItemSalesCostAmount_G; ItemSalesCostAmount_G)
                {
                }
                column(ItemSalesCostAmountOld_G; ItemSalesCostAmountOld_G)
                {
                }
                column(ItemSalesCostAmountNew_G; ItemSalesCostAmountNew_G)
                {
                }
                column(ItemSalesGrossAmount_G; ItemSalesGrossAmount_G)
                {
                }
                column(ItemSalesGrossAmountOld_G; ItemSalesGrossAmountOld_G)
                {
                }
                column(ItemSalesGrossAmountNew_G; ItemSalesGrossAmountNew_G)
                {
                }
                column(ItemSalesAverageSalesPrice_G; ItemSalesAverageSalesPrice_G)
                {
                }
                column(ItemSalesMargin_G; ItemSalesMargin_G)
                {
                }
                column(ItemSalesRate_G; ItemSalesRate_G)
                {
                }
                column(ItemSalesOld_G; ItemSalesOld_G)
                {
                }
                column(ItemPurchQty_G; ItemPurchQty_G)
                {
                }
                column(ItemPurchCostAmount_G; ItemPurchCostAmount_G)
                {
                }
                column(ItemPurchGrossAmount_G; ItemPurchGrossAmount_G)
                {
                }
                column(ItemPurchMargin_G; ItemPurchMargin_G)
                {
                }
                column(ItemInvtQty_G; ItemInvtQty_G)
                {
                }
                column(ItemInvtCostAmount_G; ItemInvtCostAmount_G)
                {
                }
                column(ItemInvtCostAmountOld_G; ItemInvtCostAmountOld_G)
                {
                }
                column(ItemInvtCostAmountNew_G; ItemInvtCostAmountNew_G)
                {
                }
                column(ItemInvtMargin_G; ItemInvtMargin_G)
                {
                }
                column(ItemInvtOld_G; ItemInvtOld_G)
                {
                }
                column(ItemOrderCostAmount_G; ItemOrderCostAmount_G)
                {
                }
                column(ItemOrderQty_G; ItemOrderQty_G)
                {
                }
                column(ItemProfitGrossProfit_G; ItemProfitGrossProfit_G)
                {
                }
                column(ItemProfitGrossProfitRate_G; ItemProfitGrossProfitRate_G)
                {
                }
                column(ItemProfitLUG_G; ItemProfitLUG_G)
                {
                }
                column(ItemProfitSuccessFigure_G; ItemProfitSuccessFigure_G)
                {
                }
                column(VendorSalesQty_G; VendorSalesQty_G)
                {
                }
                column(VendorSalesQtyOld_G; VendorSalesQtyOld_G)
                {
                }
                column(VendorSalesGrossAmount_G; VendorSalesGrossAmount_G)
                {
                }
                column(VendorSalesGrossAmountOld_G; VendorSalesGrossAmountOld_G)
                {
                }
                column(VendorSalesGrossAmountNew_G; VendorSalesGrossAmountNew_G)
                {
                }
                column(VendorSalesCostAmount_G; VendorSalesCostAmount_G)
                {
                }
                column(VendorSalesCostAmountOld_G; VendorSalesCostAmountOld_G)
                {
                }
                column(VendorSalesCostAmountNew_G; VendorSalesCostAmountNew_G)
                {
                }
                column(VendorSalesAverageSalesPrice_G; VendorSalesAverageSalesPrice_G)
                {
                }
                column(VendorSalesMargin_G; VendorSalesMargin_G)
                {
                }
                column(VendorSalesRate_G; VendorSalesRate_G)
                {
                }
                column(VendorSalesOld_G; VendorSalesOld_G)
                {
                }
                column(VendorPurchQty_G; VendorPurchQty_G)
                {
                }
                column(VendorPurchCostAmount_G; VendorPurchCostAmount_G)
                {
                }
                column(VendorPurchGrossAmount_G; VendorPurchGrossAmount_G)
                {
                }
                column(VendorPurchMargin_G; VendorPurchMargin_G)
                {
                }
                column(VendorInvtQty_G; VendorInvtQty_G)
                {
                }
                column(VendorInvtCostAmount_G; VendorInvtCostAmount_G)
                {
                }
                column(VendorInvtCostAmountOld_G; VendorInvtCostAmountOld_G)
                {
                }
                column(VendorInvtCostAmountNew_G; VendorInvtCostAmountNew_G)
                {
                }
                column(VendorInvtGrossAmount_G; VendorInvtGrossAmount_G)
                {
                }
                column(VendorInvtGrossAmountOld_G; VendorInvtGrossAmountOld_G)
                {
                }
                column(VendorInvtGrossAmountNew_G; VendorInvtGrossAmountNew_G)
                {
                }
                column(VendorInvtMargin_G; VendorInvtMargin_G)
                {
                }
                column(VendorInvtOld_G; VendorInvtOld_G)
                {
                }
                column(VendorOrderQty_G; VendorOrderQty_G)
                {
                }
                column(VendorOrderCostAmount_G; VendorOrderCostAmount_G)
                {
                }
                column(VendorProfitGrossProfit_G; VendorProfitGrossProfit_G)
                {
                }
                column(VendorProfitGrossProfitRate_G; VendorProfitGrossProfitRate_G)
                {
                }
                column(VendorProfitLUG_G; VendorProfitLUG_G)
                {
                }
                column(VendorProfitSuccessFigure_G; VendorProfitSuccessFigure_G)
                {
                }

                trigger OnAfterGetRecord()
                var
                    Item_LT: Record Item;
                    ItemCategory_LT: Record "Item Category";
                    Vendor_LT: Record Vendor;
                    Date_LT: Record Date;
                begin
                    //Artikelkategorie
                    if ItemCategory_LT.Get("Item Category") then
                        ItemCatDescription_G := ItemCategory_LT.Description
                    else
                        ItemCatDescription_G := '';

                    //Artikel
                    if Item_LT.Get("Item No.") then
                        ItemDescription_G := Item_LT.Description
                    else
                        ItemDescription_G := '';

                    //Kreditor
                    if Vendor_LT.Get("Vendor No.") then
                        VendorName_G := Vendor_LT.Name
                    else
                        VendorName_G := '';

                    //Datum
                    if Date_LT.Get(Date_LT."Period Type"::Month, EndDate_G) then
                        Month_G := Date_LT."Period Name";

                    //Wert EK und Wert VK
                    CostAmount_G := "Cost Amount New" + "Cost Amount Old";
                    GrossSalesAmount_G := "Gross Sales Amount New" + "Gross Sales Amount Old";

                    //Spanne
                    if (CostAmount_G <> 0) and (GrossSalesAmount_G <> 0) then
                        Margin_G := Round((GrossSalesAmount_G - CostAmount_G) / GrossSalesAmount_G, 0.0001)
                    else
                        Margin_G := 0;

                    //Summen
                    if ItemCat_G <> "Item Category" then begin
                        ClearItemCatSums();
                        ItemCat_G := "Item Category";
                    end;

                    if ItemNo_G <> "Item No." then begin
                        ClearItemSums();
                        ItemNo_G := "Item No.";
                    end;

                    if VendorNo_G <> "Vendor No." then begin
                        ClearVendorSums();
                        VendorNo_G := "Vendor No.";
                    end;

                    case "Line Type" of
                        "Line Type"::Sales:
                            begin
                                ItemCatSalesQty_G := ItemCatSalesQty_G + Quantity;
                                ItemSalesQty_G := ItemSalesQty_G + Quantity;
                                VendorSalesQty_G := VendorSalesQty_G + Quantity;

                                ItemCatSalesQtyOld_G := ItemCatSalesQtyOld_G + "Quantity Old";
                                ItemSalesQtyOld_G := ItemSalesQtyOld_G + "Quantity Old";
                                VendorSalesQtyOld_G := VendorSalesQtyOld_G + "Quantity Old";

                                ItemCatSalesCostAmountNew_G := ItemCatSalesCostAmountNew_G + "Cost Amount New";
                                ItemSalesCostAmountNew_G := ItemSalesCostAmountNew_G + "Cost Amount New";
                                VendorSalesCostAmountNew_G := VendorSalesCostAmountNew_G + "Cost Amount New";

                                ItemCatSalesCostAmountOld_G := ItemCatSalesCostAmountOld_G + "Cost Amount Old";
                                ItemSalesCostAmountOld_G := ItemSalesCostAmountOld_G + "Cost Amount Old";
                                VendorSalesCostAmountOld_G := VendorSalesCostAmountOld_G + "Cost Amount Old";

                                ItemCatSalesGrossAmountNew_G := ItemCatSalesGrossAmountNew_G + "Gross Sales Amount New";
                                ItemSalesGrossAmountNew_G := ItemSalesGrossAmountNew_G + "Gross Sales Amount New";
                                VendorSalesGrossAmountNew_G := VendorSalesGrossAmountNew_G + "Gross Sales Amount New";

                                ItemCatSalesGrossAmountOld_G := ItemCatSalesGrossAmountOld_G + "Gross Sales Amount Old";
                                ItemSalesGrossAmountOld_G := ItemSalesGrossAmountOld_G + "Gross Sales Amount Old";
                                VendorSalesGrossAmountOld_G := VendorSalesGrossAmountOld_G + "Gross Sales Amount Old";

                                ItemCatSalesCostAmount_G := ItemCatSalesCostAmountOld_G + ItemCatSalesCostAmountNew_G;
                                ItemSalesCostAmount_G := ItemSalesCostAmountOld_G + ItemSalesCostAmountNew_G;
                                VendorSalesCostAmount_G := VendorSalesCostAmountOld_G + VendorSalesCostAmountNew_G;

                                ItemCatSalesGrossAmount_G := ItemCatSalesGrossAmountOld_G + ItemCatSalesGrossAmountNew_G;
                                ItemSalesGrossAmount_G := ItemSalesGrossAmountOld_G + ItemSalesGrossAmountNew_G;
                                VendorSalesGrossAmount_G := VendorSalesGrossAmountOld_G + VendorSalesGrossAmountNew_G;

                                ItemCatSalesAverageSalesPrice_G := Round(ItemCatSalesGrossAmount_G / ItemCatSalesQty_G);
                                ItemSalesAverageSalesPrice_G := Round(ItemSalesGrossAmount_G / ItemSalesQty_G);
                                VendorSalesAverageSalesPrice_G := Round(VendorSalesGrossAmount_G / VendorSalesQty_G);

                                ItemCatSalesMargin_G := (ItemCatSalesGrossAmount_G - ItemCatSalesCostAmount_G) / ItemCatSalesGrossAmount_G * 100;
                                ItemSalesMargin_G := (ItemSalesGrossAmount_G - ItemSalesCostAmount_G) / ItemSalesGrossAmount_G * 100;
                                VendorSalesMargin_G := (VendorSalesGrossAmount_G - VendorSalesCostAmount_G) / VendorSalesGrossAmount_G * 100;

                                ItemCatSalesOld_G := 100 / ItemCatSalesQty_G * ItemCatSalesQtyOld_G;
                                ItemSalesOld_G := 100 / ItemSalesQty_G * ItemSalesQtyOld_G;
                                VendorSalesOld_G := 100 / VendorSalesQty_G * VendorSalesQtyOld_G;

                                ItemCatProfitGrossProfit_G := ItemCatSalesGrossAmount_G - ItemCatSalesCostAmount_G;
                                ItemProfitGrossProfit_G := ItemSalesGrossAmount_G - ItemSalesCostAmount_G;
                                VendorProfitGrossProfit_G := VendorSalesGrossAmount_G - VendorSalesCostAmount_G;

                                ItemCatProfitGrossProfitRate_G := ItemCatProfitGrossProfit_G * 100 / ItemCatSalesCostAmount_G;
                                ItemProfitGrossProfitRate_G := ItemProfitGrossProfit_G * 100 / ItemSalesCostAmount_G;
                                VendorProfitGrossProfitRate_G := VendorProfitGrossProfit_G * 100 / VendorSalesCostAmount_G;
                            end;

                        "Line Type"::Purchase:
                            begin
                                ItemCatPurchQty_G := ItemCatPurchQty_G + Quantity;
                                ItemPurchQty_G := ItemPurchQty_G + Quantity;
                                VendorPurchQty_G := VendorPurchQty_G + Quantity;

                                ItemCatPurchCostAmount_G := ItemCatPurchCostAmount_G + "Cost Amount New" + "Cost Amount Old";
                                ItemPurchCostAmount_G := ItemPurchCostAmount_G + "Cost Amount New" + "Cost Amount Old";
                                VendorPurchCostAmount_G := VendorPurchCostAmount_G + "Cost Amount New" + "Cost Amount Old";

                                ItemCatPurchGrossAmount_G := ItemCatPurchGrossAmount_G + "Gross Sales Amount New" + "Gross Sales Amount Old";
                                ItemPurchGrossAmount_G := ItemPurchGrossAmount_G + "Gross Sales Amount New" + "Gross Sales Amount Old";
                                VendorPurchGrossAmount_G := VendorPurchGrossAmount_G + "Gross Sales Amount New" + "Gross Sales Amount Old";

                                ItemCatPurchMargin_G := (ItemCatPurchGrossAmount_G - ItemCatPurchCostAmount_G) / ItemCatPurchGrossAmount_G * 100;
                                ItemPurchMargin_G := (ItemPurchGrossAmount_G - ItemPurchCostAmount_G) / ItemPurchGrossAmount_G * 100;
                                VendorPurchMargin_G := (VendorPurchGrossAmount_G - VendorPurchCostAmount_G) / VendorPurchGrossAmount_G * 100;
                            end;

                        "Line Type"::Inventory:
                            begin
                                ItemCatInvtQty_G := ItemCatInvtQty_G + Quantity;
                                ItemInvtQty_G := ItemInvtQty_G + Quantity;
                                VendorInvtQty_G := VendorInvtQty_G + Quantity;

                                ItemCatInvtQtyOld_G := ItemCatInvtQtyOld_G + "Quantity Old";
                                ItemInvtQtyOld_G := ItemInvtQtyOld_G + "Quantity Old";
                                VendorInvtQtyOld_G := VendorInvtQtyOld_G + "Quantity Old";

                                ItemCatInvtCostAmountNew_G := ItemCatInvtCostAmountNew_G + "Cost Amount New";
                                ItemInvtCostAmountNew_G := ItemInvtCostAmountNew_G + "Cost Amount New";
                                VendorInvtCostAmountNew_G := VendorInvtCostAmountNew_G + "Cost Amount New";

                                ItemCatInvtCostAmountOld_G := ItemCatInvtCostAmountOld_G + "Cost Amount Old";
                                ItemInvtCostAmountOld_G := ItemInvtCostAmountOld_G + "Cost Amount Old";
                                VendorInvtCostAmountOld_G := VendorInvtCostAmountOld_G + "Cost Amount Old";

                                ItemCatInvtGrossAmountNew_G := ItemCatInvtGrossAmountNew_G + "Gross Sales Amount New";
                                ItemInvtGrossAmountNew_G := ItemInvtGrossAmountNew_G + "Gross Sales Amount New";
                                VendorInvtGrossAmountNew_G := VendorInvtGrossAmountNew_G + "Gross Sales Amount New";

                                ItemCatInvtGrossAmountOld_G := ItemCatInvtGrossAmountOld_G + "Gross Sales Amount Old";
                                ItemInvtGrossAmountOld_G := ItemInvtGrossAmountOld_G + "Gross Sales Amount Old";
                                VendorInvtGrossAmountOld_G := VendorInvtGrossAmountOld_G + "Gross Sales Amount Old";

                                ItemCatInvtCostAmount_G := ItemCatInvtCostAmountOld_G + ItemCatInvtCostAmountNew_G;
                                ItemInvtCostAmount_G := ItemInvtCostAmountOld_G + ItemInvtCostAmountNew_G;
                                VendorInvtCostAmount_G := VendorInvtCostAmountOld_G + VendorInvtCostAmountNew_G;

                                ItemCatInvtGrossAmount_G := ItemCatInvtGrossAmountOld_G + ItemCatInvtGrossAmountNew_G;
                                ItemInvtGrossAmount_G := ItemInvtGrossAmountOld_G + ItemInvtGrossAmountNew_G;
                                VendorInvtGrossAmount_G := VendorInvtGrossAmountOld_G + VendorInvtGrossAmountNew_G;

                                ItemCatInvtMargin_G := (ItemCatInvtGrossAmount_G - ItemCatInvtCostAmount_G) / ItemCatInvtGrossAmount_G * 100;
                                ItemInvtMargin_G := (ItemInvtGrossAmount_G - ItemInvtCostAmount_G) / ItemInvtGrossAmount_G * 100;
                                VendorInvtMargin_G := (VendorInvtGrossAmount_G - VendorInvtCostAmount_G) / VendorInvtGrossAmount_G * 100;

                                ItemCatInvtOld_G := 100 / ItemCatInvtQty_G * ItemCatInvtQtyOld_G;
                                ItemInvtOld_G := 100 / ItemInvtQty_G * ItemInvtQtyOld_G;
                                VendorInvtOld_G := 100 / VendorInvtQty_G * VendorInvtQtyOld_G;
                            end;

                        "Line Type"::Order:
                            begin
                                ItemCatOrderQty_G := ItemCatOrderQty_G + Quantity;
                                ItemOrderQty_G := ItemOrderQty_G + Quantity;
                                VendorOrderQty_G := VendorOrderQty_G + Quantity;

                                ItemCatOrderCostAmount_G := ItemCatOrderCostAmount_G + "Cost Amount New" + "Cost Amount Old";
                                ItemOrderCostAmount_G := ItemOrderCostAmount_G + "Cost Amount New" + "Cost Amount Old";
                                VendorOrderCostAmount_G := VendorOrderCostAmount_G + "Cost Amount New" + "Cost Amount Old";
                            end;

                        "Line Type"::Profitability:
                            begin
                                //ItemCatProfitLUG_G := //später
                                //ItemProfitLUG_G := //später
                                //ItemCatProfitSuccessFigure_G := //später
                                //ItemProfitSuccessFigure_G := //später
                            end;
                    end;

                    //Verkaufsrate
                    if (ItemCatPurchQty_G <> 0) and (ItemCatSalesQty_G <> 0) then
                        ItemCatSalesRate_G := 100 / ItemCatPurchQty_G * ItemCatSalesQty_G
                    else
                        ItemCatSalesRate_G := 0;

                    if (ItemPurchQty_G <> 0) and (ItemSalesQty_G <> 0) then
                        ItemSalesRate_G := 100 / ItemPurchQty_G * ItemSalesQty_G
                    else
                        ItemSalesRate_G := 0;
                    if (VendorPurchQty_G <> 0) and (VendorSalesQty_G <> 0) then
                        VendorSalesRate_G := 100 / VendorPurchQty_G * VendorSalesQty_G
                    else
                        VendorSalesRate_G := 0;
                end;

                trigger OnPreDataItem()
                begin
                    Reset();
                    SetRange("Request ID", ParamChiefExecutiveInfo_GT."Request ID");

                    Clear(ItemCat_G);
                    ClearItemCatSums();
                    ClearItemSums();
                    ClearVendorSums();
                end;
            }

            trigger OnPreDataItem()
            begin
                Reset();
                SetRange("Request ID", ParamChiefExecutiveInfo_GT."Request ID");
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
                    field(From; StartDate_G)
                    {
                        ApplicationArea = All;
                        Caption = 'From';
                        NotBlank = true;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckStartDate(StartDate_G);
                        end;
                    }
                    field("To"; EndDate_G)
                    {
                        ApplicationArea = All;
                        Caption = 'To';
                        NotBlank = true;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckEndDate(StartDate_G, EndDate_G);
                        end;
                    }
                }
                group("Filter")
                {
                    Caption = 'Filter';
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
                    field(Agent; AgentFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Agent';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            AgentList_LP: Page "BET FN Agent List";
                        begin
                            AgentList_LP.LookupMode(true);
                            if AgentList_LP.RunModal() = Action::LookupOK then begin
                                Text := AgentList_LP.GetSelectionFilter_FN();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckAgentFilter(AgentFilterText_G);
                        end;
                    }
                    field(Customer; CustomerFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Customer';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            CustomerList_LP: Page "Customer List";
                        begin
                            CustomerList_LP.LookupMode(true);
                            if CustomerList_LP.RunModal() = Action::LookupOK then begin
                                Text := CustomerList_LP.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckCustomerFilter(CustomerFilterText_G);
                        end;
                    }
                    field("Order Type"; OrderTypeFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Order Type';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            OrderTypes_LP: Page "BET FN Order Types";
                        begin
                            OrderTypes_LP.LookupMode(true);
                            if OrderTypes_LP.RunModal() = Action::LookupOK then begin
                                Text := OrderTypes_LP.GetSelectionFilter_FN();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckOrderTypeFilter(OrderTypeFilterText_G);
                        end;
                    }
                }
                group(Options)
                {
                    Caption = 'Options';
                    field("Show Size Matrix"; ShowSizeMatrix_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Size Matrix';
                    }
                    field("Show Old Goods"; ShowOldGoods_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Old Goods';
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
        AgentFilter_Lbl = 'Vertreterfilter';
        AverageSalesPrice_Lbl = 'ASP';
        BrandFilter_Lbl = 'Brand Filter';
        CostAmount_Lbl = 'Cost Amount';
        Customer_Lbl = 'Customer';
        CustomerFilter_Lbl = 'Customer Filter';
        DivisionFilter_Lbl = 'Division Filter';
        EvaluationPeriod_Lbl = 'Evaluation Period';
        GrossAmount_Lbl = 'Gross Amount';
        GrossProfit_Lbl = 'Gross Profit';
        GrossProfitPctg_Lbl = 'GP%';
        Inventory_Lbl = 'Inventory';
        InventoryCostAmountNew_Lbl = 'Invt. Cost Amt. New';
        InventoryCostAmountOld_Lbl = 'Invt. Cost Amt. Old';
        InventoryCostAmountOldPctg_Lbl = 'Invt. Cost Amt. Old %';
        Item_Lbl = 'Item';
        ItemCategory_Lbl = 'Item Category';
        ItemCategoryFilter_Lbl = 'Item Category Filter';
        ItemFilter_Lbl = 'Item Filter';
        LocationFilter_Lbl = 'Location Filter';
        LUG_Lbl = 'LUG';
        MainWaregroupFilter_Lbl = 'Main Waregroup Filter';
        Margin_Lbl = 'Margin';
        New_Lbl = 'old';
        Of_Lbl = 'of';
        Old_Lbl = 'old';
        OldGoods_Lbl = 'Old Goods';
        OldPctg_Lbl = 'Old %';
        Order_Lbl = 'Order';
        OrderTypeFilter_Lbl = 'Auftragsartenfilter';
        Overall_Lbl = 'Overall';
        Page_Lbl = 'Page';
        Period_Lbl = 'Period';
        Purchase_Lbl = 'Purchase';
        Quantity_Lbl = 'Quantity';
        ReturnOnInvestment_Lbl = 'Return On Investment';
        SalePctg_Lbl = 'Sale %';
        Sales_Lbl = 'Sales';
        SalesCostAmountNew_Lbl = 'Sales Cost Amount New';
        SalesCostAmountOld_Lbl = 'Sales Cost Amt. Old';
        SalesCostAmountOldPctg_Lbl = 'Sales Cost Amt. Old %';
        SeasonFilter_Lbl = 'Season Filter';
        Share_Lbl = 'Share';
        Size_Lbl = 'Size';
        SuccessFigure_Lbl = 'Succ. Fig.';
        Vendor_Lbl = 'Vendor';
        VendorFilter_Lbl = 'Vendor Filter';
    }

    trigger OnPostReport()
    begin
        //ResultsChiefExecutiveInfo_GT.SetRange("Request ID",ParamChiefExecutiveInfo_GT."Request ID");
        //ResultsChiefExecutiveInfo_GT.DeleteAll();
    end;

    trigger OnPreReport()
    var
        OLAPManagement_LC: Codeunit "BET FN OLAP Mgt";
        CompanyLbl: Label 'Company';
    begin
        RequestID_G := 0;
        ReportName_G := DelStr(CurrReport.ObjectId(), 1, 7);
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

        //neuen Datensatz in Parametertabelle anlegen
        ParamChiefExecutiveInfo_GT.Reset();
        ParamChiefExecutiveInfo_GT.LockTable();
        if ParamChiefExecutiveInfo_GT.FindLast() then
            RequestID_G := ParamChiefExecutiveInfo_GT."Request ID";
        RequestID_G := RequestID_G + 1;

        ParamChiefExecutiveInfo_GT.Init();
        ParamChiefExecutiveInfo_GT."Request ID" := RequestID_G;
        ParamChiefExecutiveInfo_GT."List ID" := ListID_G;
        ParamChiefExecutiveInfo_GT."Start Date" := StartDate_G;
        ParamChiefExecutiveInfo_GT."End Date" := EndDate_G;
        ParamChiefExecutiveInfo_GT."Show Size Matrix" := ShowSizeMatrix_G;
        ParamChiefExecutiveInfo_GT."Sort Order" := SortOrder_G;
        ParamChiefExecutiveInfo_GT."Sort Key" := SortKey_G;
        ParamChiefExecutiveInfo_GT."Brand Filter Text" := DelChr(BrandFilterText_G, '=', Format(Apostrophe_G));
        ParamChiefExecutiveInfo_GT."Division Filter Text" := DelChr(DivisionFilterText_G, '=', Format(Apostrophe_G));
        ParamChiefExecutiveInfo_GT."Item Filter Text" := DelChr(ItemFilterText_G, '=', Format(Apostrophe_G));
        ParamChiefExecutiveInfo_GT."Item Category Filter Text" := DelChr(ItemCategoryFilterText_G, '=', Format(Apostrophe_G));
        ParamChiefExecutiveInfo_GT."Location Filter Text" := DelChr(LocationFilterText_G, '=', Format(Apostrophe_G));
        ParamChiefExecutiveInfo_GT."Main Waregroup Filter Text" := DelChr(MainWaregroupFilterText_G, '=', Format(Apostrophe_G));
        ParamChiefExecutiveInfo_GT."Season Filter Text" := DelChr(SeasonFilterText_G, '=', Format(Apostrophe_G));
        ParamChiefExecutiveInfo_GT."Vendor Filter Text" := DelChr(VendorFilterText_G, '=', Format(Apostrophe_G));
        ParamChiefExecutiveInfo_GT."Order Type Filter Text" := DelChr(OrderTypeFilterText_G, '=', Format(Apostrophe_G));
        ParamChiefExecutiveInfo_GT."Agent Filter Text" := DelChr(AgentFilterText_G, '=', Format(Apostrophe_G));
        ParamChiefExecutiveInfo_GT."Customer Filter Text" := DelChr(CustomerFilterText_G, '=', Format(Apostrophe_G));
        ParamChiefExecutiveInfo_GT.Insert();

        //Trigger ansteuern
        ParamChiefExecutiveInfo_GT.Processed := true;
        ParamChiefExecutiveInfo_GT.Modify();

        //TEST --> wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!
        OLAPManagement_LC.FillTable5407648WithRandomValues(RequestID_G);
        //TEST --> wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!
    end;

    var
        ParamChiefExecutiveInfo_GT: Record "BET FN Param Chief Exectv Info";
        OLAPSetup_GT: Record "BET FN OLAP Setup";
        OLAPManagement_GC: Codeunit "BET FN OLAP Mgt";
        Apostrophe_G: Char;
        ListID_G: Integer;
        RequestID_G: Integer;
        AgentFilterText_G: Text;
        BrandFilterText_G: Text;
        CustomerFilterText_G: Text;
        DivisionFilterText_G: Text;
        ItemFilterText_G: Text;
        ItemCategoryFilterText_G: Text;
        LocationFilterText_G: Text;
        MainWaregroupFilterText_G: Text;
        OrderTypeFilterText_G: Text;
        SeasonFilterText_G: Text;
        VendorFilterText_G: Text;
        ReportName_G: Text;
        ServerName_G: Text;
        CompanyName_G: Text;
        SortOrder_G: Option "ascending","descending";
        SortKey_G: Option "Item No.",Description,"Sales Quantity","Sales Value","Inventory Quantity","Inventory Value","Sales Quote",Margin,"Inventory Turnover";
        EndDate_G: Date;
        StartDate_G: Date;
        Month_G: Text;
        VendorName_G: Text;
        ShowSizeMatrix_G: Boolean;
        CostAmount_G: Decimal;
        GrossSalesAmount_G: Decimal;
        Margin_G: Decimal;
        ShowOldGoods_G: Boolean;
        ItemCatDescription_G: Text;
        ItemDescription_G: Text;
        ItemCatSalesQty_G: Decimal;
        ItemCatSalesQtyOld_G: Decimal;
        ItemCatSalesGrossAmount_G: Decimal;
        ItemCatSalesGrossAmountOld_G: Decimal;
        ItemCatSalesGrossAmountNew_G: Decimal;
        ItemCatSalesCostAmount_G: Decimal;
        ItemCatSalesCostAmountOld_G: Decimal;
        ItemCatSalesCostAmountNew_G: Decimal;
        ItemCatSalesAverageSalesPrice_G: Decimal;
        ItemCatSalesMargin_G: Decimal;
        ItemCatSalesRate_G: Decimal;
        ItemCatSalesOld_G: Decimal;
        ItemCatPurchQty_G: Decimal;
        ItemCatPurchCostAmount_G: Decimal;
        ItemCatPurchGrossAmount_G: Decimal;
        ItemCatPurchMargin_G: Decimal;
        ItemCatInvtQty_G: Decimal;
        ItemCatInvtQtyOld_G: Decimal;
        ItemCatInvtCostAmount_G: Decimal;
        ItemCatInvtCostAmountOld_G: Decimal;
        ItemCatInvtCostAmountNew_G: Decimal;
        ItemCatInvtGrossAmount_G: Decimal;
        ItemCatInvtGrossAmountOld_G: Decimal;
        ItemCatInvtGrossAmountNew_G: Decimal;
        ItemCatInvtMargin_G: Decimal;
        ItemCatInvtOld_G: Decimal;
        ItemCatOrderQty_G: Decimal;
        ItemCatOrderCostAmount_G: Decimal;
        ItemCatProfitGrossProfit_G: Decimal;
        ItemCatProfitGrossProfitRate_G: Decimal;
        ItemCatProfitLUG_G: Decimal;
        ItemCatProfitSuccessFigure_G: Decimal;
        ItemSalesQty_G: Decimal;
        ItemSalesQtyOld_G: Decimal;
        ItemSalesGrossAmount_G: Decimal;
        ItemSalesGrossAmountOld_G: Decimal;
        ItemSalesGrossAmountNew_G: Decimal;
        ItemSalesCostAmount_G: Decimal;
        ItemSalesCostAmountOld_G: Decimal;
        ItemSalesCostAmountNew_G: Decimal;
        ItemSalesAverageSalesPrice_G: Decimal;
        ItemSalesMargin_G: Decimal;
        ItemSalesRate_G: Decimal;
        ItemSalesOld_G: Decimal;
        ItemPurchQty_G: Decimal;
        ItemPurchCostAmount_G: Decimal;
        ItemPurchGrossAmount_G: Decimal;
        ItemPurchMargin_G: Decimal;
        ItemInvtQty_G: Decimal;
        ItemInvtQtyOld_G: Decimal;
        ItemInvtCostAmount_G: Decimal;
        ItemInvtCostAmountOld_G: Decimal;
        ItemInvtCostAmountNew_G: Decimal;
        ItemInvtGrossAmount_G: Decimal;
        ItemInvtGrossAmountOld_G: Decimal;
        ItemInvtGrossAmountNew_G: Decimal;
        ItemInvtMargin_G: Decimal;
        ItemInvtOld_G: Decimal;
        ItemOrderQty_G: Decimal;
        ItemOrderCostAmount_G: Decimal;
        ItemProfitGrossProfit_G: Decimal;
        ItemProfitGrossProfitRate_G: Decimal;
        ItemProfitLUG_G: Decimal;
        ItemProfitSuccessFigure_G: Decimal;
        VendorSalesQty_G: Decimal;
        VendorSalesQtyOld_G: Decimal;
        VendorSalesGrossAmount_G: Decimal;
        VendorSalesGrossAmountOld_G: Decimal;
        VendorSalesGrossAmountNew_G: Decimal;
        VendorSalesCostAmount_G: Decimal;
        VendorSalesCostAmountOld_G: Decimal;
        VendorSalesCostAmountNew_G: Decimal;
        VendorSalesAverageSalesPrice_G: Decimal;
        VendorSalesMargin_G: Decimal;
        VendorSalesRate_G: Decimal;
        VendorSalesOld_G: Decimal;
        VendorPurchQty_G: Decimal;
        VendorPurchCostAmount_G: Decimal;
        VendorPurchGrossAmount_G: Decimal;
        VendorPurchMargin_G: Decimal;
        VendorInvtQty_G: Decimal;
        VendorInvtQtyOld_G: Decimal;
        VendorInvtCostAmount_G: Decimal;
        VendorInvtCostAmountOld_G: Decimal;
        VendorInvtCostAmountNew_G: Decimal;
        VendorInvtGrossAmount_G: Decimal;
        VendorInvtGrossAmountOld_G: Decimal;
        VendorInvtGrossAmountNew_G: Decimal;
        VendorInvtMargin_G: Decimal;
        VendorInvtOld_G: Decimal;
        VendorOrderQty_G: Decimal;
        VendorOrderCostAmount_G: Decimal;
        VendorProfitGrossProfit_G: Decimal;
        VendorProfitGrossProfitRate_G: Decimal;
        VendorProfitLUG_G: Decimal;
        VendorProfitSuccessFigure_G: Decimal;
        ItemCat_G: Code[10];
        ItemNo_G: Code[20];
        VendorNo_G: Code[10];

    [Scope('OnPrem')]
    procedure SetListID(ListID_P: Integer)
    begin
        ListID_G := ListID_P;
    end;

    local procedure ClearItemCatSums()
    begin
        ItemCatSalesQty_G := 0;
        ItemCatSalesCostAmount_G := 0;
        ItemCatSalesCostAmountOld_G := 0;
        ItemCatSalesCostAmountNew_G := 0;
        ItemCatSalesGrossAmount_G := 0;
        ItemCatSalesGrossAmountOld_G := 0;
        ItemCatSalesGrossAmountNew_G := 0;
        ItemCatSalesAverageSalesPrice_G := 0;
        ItemCatSalesMargin_G := 0;
        ItemCatSalesRate_G := 0;
        ItemCatSalesOld_G := 0;
        ItemCatPurchQty_G := 0;
        ItemCatPurchCostAmount_G := 0;
        ItemCatPurchGrossAmount_G := 0;
        ItemCatPurchMargin_G := 0;
        ItemCatInvtQty_G := 0;
        ItemCatInvtCostAmount_G := 0;
        ItemCatInvtCostAmountOld_G := 0;
        ItemCatInvtCostAmountNew_G := 0;
        ItemCatInvtMargin_G := 0;
        ItemCatInvtOld_G := 0;
        ItemCatOrderQty_G := 0;
        ItemCatOrderCostAmount_G := 0;
        ItemCatProfitGrossProfit_G := 0;
        ItemCatProfitGrossProfitRate_G := 0;
        ItemCatProfitLUG_G := 0;
        ItemCatProfitSuccessFigure_G := 0;
    end;

    local procedure ClearItemSums()
    begin
        ItemSalesQty_G := 0;
        ItemSalesCostAmount_G := 0;
        ItemSalesCostAmountOld_G := 0;
        ItemSalesCostAmountNew_G := 0;
        ItemSalesGrossAmount_G := 0;
        ItemSalesGrossAmountOld_G := 0;
        ItemSalesGrossAmountNew_G := 0;
        ItemSalesAverageSalesPrice_G := 0;
        ItemSalesMargin_G := 0;
        ItemSalesRate_G := 0;
        ItemSalesOld_G := 0;
        ItemPurchQty_G := 0;
        ItemPurchCostAmount_G := 0;
        ItemPurchGrossAmount_G := 0;
        ItemPurchMargin_G := 0;
        ItemInvtQty_G := 0;
        ItemInvtCostAmount_G := 0;
        ItemInvtCostAmountOld_G := 0;
        ItemInvtCostAmountNew_G := 0;
        ItemInvtMargin_G := 0;
        ItemInvtOld_G := 0;
        ItemOrderQty_G := 0;
        ItemOrderCostAmount_G := 0;
        ItemProfitGrossProfit_G := 0;
        ItemProfitGrossProfitRate_G := 0;
        ItemProfitLUG_G := 0;
        ItemProfitSuccessFigure_G := 0;
    end;

    local procedure ClearVendorSums()
    begin
        VendorSalesQty_G := 0;
        VendorSalesCostAmount_G := 0;
        VendorSalesCostAmountOld_G := 0;
        VendorSalesCostAmountNew_G := 0;
        VendorSalesGrossAmount_G := 0;
        VendorSalesGrossAmountOld_G := 0;
        VendorSalesGrossAmountNew_G := 0;
        VendorSalesAverageSalesPrice_G := 0;
        VendorSalesMargin_G := 0;
        VendorSalesRate_G := 0;
        VendorSalesOld_G := 0;
        VendorPurchQty_G := 0;
        VendorPurchCostAmount_G := 0;
        VendorPurchGrossAmount_G := 0;
        VendorPurchMargin_G := 0;
        VendorInvtQty_G := 0;
        VendorInvtCostAmount_G := 0;
        VendorInvtCostAmountOld_G := 0;
        VendorInvtCostAmountNew_G := 0;
        VendorInvtMargin_G := 0;
        VendorInvtOld_G := 0;
        VendorOrderQty_G := 0;
        VendorOrderCostAmount_G := 0;
        VendorProfitGrossProfit_G := 0;
        VendorProfitGrossProfitRate_G := 0;
        VendorProfitLUG_G := 0;
        VendorProfitSuccessFigure_G := 0;
    end;
}

