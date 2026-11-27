/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
report 5407616 "BET FN Chief Executive Info"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    ApplicationArea = All;
    UsageCategory = None;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/ChiefExecutiveInfo.rdlc';
    Caption = 'Chief Executive Info';
    Extensible = true;
    Permissions = tabledata "BET FN OLAP Setup" = r,
        tabledata "BET FN Param Chief Exectv Info" = rmi,
        tabledata "Date" = r,
        tabledata "Item" = r,
        tabledata "Item Category" = r,
        tabledata "Vendor" = r;

    dataset
    {
        dataitem("Integer"; "Integer")
        {
            DataItemTableView = sorting(Number);
            MaxIteration = 1;
            column(ReportName; ReportName)
            {
            }
            column(ServerName; ServerName)
            {
            }
            column(CompanyName; CompanyName)
            {
            }
            column(ShowOldGoods; ShowOldGoods)
            {
            }
            column(ShowSizeMatrix; ShowSizeMatrix)
            {
            }
        }
        dataitem("Param. Chief Executive Info"; "BET FN Param Chief Exectv Info")
        {
            DataItemTableView = sorting("Request ID");
            column(ItemFilterTextParameter; "Param. Chief Executive Info"."Item Filter Text")
            {
            }
            column(BrandFilterTextParameter; "Param. Chief Executive Info"."Brand Filter Text")
            {
            }
            column(LocationFilterTextParameter; "Param. Chief Executive Info"."Location Filter Text")
            {
            }
            column(SeasonFilterTextParameter; "Param. Chief Executive Info"."Season Filter Text")
            {
            }
            column(ItemCategoryFilterTextParameter; "Param. Chief Executive Info"."Item Category Filter Text")
            {
            }
            column(MainWaregroupFilterTextParameter; "Param. Chief Executive Info"."Main Waregroup Filter Text")
            {
            }
            column(DivisionFilterTextParameter; "Param. Chief Executive Info"."Division Filter Text")
            {
            }
            column(VendorFilterTextParameter; "Param. Chief Executive Info"."Vendor Filter Text")
            {
            }
            column(CustomerFilterTextParameter; "Param. Chief Executive Info"."Customer Filter Text")
            {
            }
            column(OrderTypeFilterTextParameter; "Param. Chief Executive Info"."Order Type Filter Text")
            {
            }
            column(AgentFilterTextParameter; "Param. Chief Executive Info"."Agent Filter Text")
            {
            }
            column(StartDateParameter; "Param. Chief Executive Info"."Start Date")
            {
            }
            column(EndDateParameter; "Param. Chief Executive Info"."End Date")
            {
            }
            dataitem(Results; "BET FN Rslts Chief Exectv Info")
            {
                DataItemTableView = sorting("Rec ID");
                column(RecIDResults; Results."Rec ID")
                {
                }
                column(RequestIDResults; Results."Request ID")
                {
                }
                column(ItemCategoryResults; Results."Item Category")
                {
                }
                column(ItemCatDescriptionResults; ItemCatDescription)
                {
                }
                column(VendorNoResults; Results."Vendor No.")
                {
                }
                column(VendorNameResults; VendorName)
                {
                }
                column(LineTypeResults; Results."Line Type")
                {
                }
                column(ItemNoResults; Results."Item No.")
                {
                }
                column(ItemDescriptionResults; ItemDescription)
                {
                }
                column(StartDateResults; Results."Start Date")
                {
                }
                column(EndDateResults; Results."End Date")
                {
                }
                column(QuantityResults; Results.Quantity)
                {
                }
                column(CostAmountResults; CostAmount)
                {
                }
                column(CostAmountNewResults; Results."Cost Amount New")
                {
                }
                column(CostAmountOldResults; Results."Cost Amount Old")
                {
                }
                column(GrossSalesAmountResults; GrossSalesAmount)
                {
                }
                column(GrossSalesAmountNewResults; Results."Gross Sales Amount New")
                {
                }
                column(GrossSalesAmountOldResults; Results."Gross Sales Amount Old")
                {
                }
                column(MarginResults; MarginDecimal)
                {
                }
                column(AverageGrossSalesPriceResults; Results."Average Gross Sales Price")
                {
                }
                column(GrossProfitResults; Results."Gross Profit")
                {
                }
                column(LUGResults; Results.LUG)
                {
                }
                column(SuccessFigureResults; Results."Success Figure")
                {
                }
                column(Size1Results; Results."Size 1")
                {
                }
                column(Size2Results; Results."Size 2")
                {
                }
                column(Size3Results; Results."Size 3")
                {
                }
                column(Size4Results; Results."Size 4")
                {
                }
                column(Size5Results; Results."Size 5")
                {
                }
                column(Size6Results; Results."Size 6")
                {
                }
                column(Size7Results; Results."Size 7")
                {
                }
                column(Size8Results; Results."Size 8")
                {
                }
                column(Size9Results; Results."Size 9")
                {
                }
                column(Size10Results; Results."Size 10")
                {
                }
                column(Size11Results; Results."Size 11")
                {
                }
                column(Size12Results; Results."Size 12")
                {
                }
                column(Size13Results; Results."Size 13")
                {
                }
                column(Size14Results; Results."Size 14")
                {
                }
                column(Size15Results; Results."Size 15")
                {
                }
                column(Size16Results; Results."Size 16")
                {
                }
                column(Size17Results; Results."Size 17")
                {
                }
                column(Size18Results; Results."Size 18")
                {
                }
                column(Size19Results; Results."Size 19")
                {
                }
                column(Size20Results; Results."Size 20")
                {
                }
                column(QuantityTotalResults; Results."Quantity Total")
                {
                }
                column(Quantity1Results; Results."Quantity 1")
                {
                }
                column(Quantity2Results; Results."Quantity 2")
                {
                }
                column(Quantity3Results; Results."Quantity 3")
                {
                }
                column(Quantity4Results; Results."Quantity 4")
                {
                }
                column(Quantity5Results; Results."Quantity 5")
                {
                }
                column(Quantity6Results; Results."Quantity 6")
                {
                }
                column(Quantity7Results; Results."Quantity 7")
                {
                }
                column(Quantity8Results; Results."Quantity 8")
                {
                }
                column(Quantity9Results; Results."Quantity 9")
                {
                }
                column(Quantity10Results; Results."Quantity 10")
                {
                }
                column(Quantity11Results; Results."Quantity 11")
                {
                }
                column(Quantity12Results; Results."Quantity 12")
                {
                }
                column(Quantity13Results; Results."Quantity 13")
                {
                }
                column(Quantity14Results; Results."Quantity 14")
                {
                }
                column(Quantity15Results; Results."Quantity 15")
                {
                }
                column(Quantity16Results; Results."Quantity 16")
                {
                }
                column(Quantity17Results; Results."Quantity 17")
                {
                }
                column(Quantity18Results; Results."Quantity 18")
                {
                }
                column(Quantity19Results; Results."Quantity 19")
                {
                }
                column(Quantity20Results; Results."Quantity 20")
                {
                }
                column(ItemCatSalesQty; ItemCatSalesQty)
                {
                }
                column(ItemCatSalesCostAmount; ItemCatSalesCostAmount)
                {
                }
                column(ItemCatSalesCostAmountOld; ItemCatSalesCostAmountOld)
                {
                }
                column(ItemCatSalesCostAmountNew; ItemCatSalesCostAmountNew)
                {
                }
                column(ItemCatSalesGrossAmount; ItemCatSalesGrossAmount)
                {
                }
                column(ItemCatSalesGrossAmountOld; ItemCatSalesGrossAmountOld)
                {
                }
                column(ItemCatSalesGrossAmountNew; ItemCatSalesGrossAmountNew)
                {
                }
                column(ItemCatSalesAverageSalesPrice; ItemCatSalesAverageSalesPrice)
                {
                }
                column(ItemCatSalesMargin; ItemCatSalesMargin)
                {
                }
                column(ItemCatSalesRate; ItemCatSalesRate)
                {
                }
                column(ItemCatSalesOld; ItemCatSalesOld)
                {
                }
                column(ItemCatPurchQty; ItemCatPurchQty)
                {
                }
                column(ItemCatPurchCostAmount; ItemCatPurchCostAmount)
                {
                }
                column(ItemCatPurchGrossAmount; ItemCatPurchGrossAmount)
                {
                }
                column(ItemCatPurchMargin; ItemCatPurchMargin)
                {
                }
                column(ItemCatInvtQty; ItemCatInvtQty)
                {
                }
                column(ItemCatInvtCostAmount; ItemCatInvtCostAmount)
                {
                }
                column(ItemCatInvtCostAmountOld; ItemCatInvtCostAmountOld)
                {
                }
                column(ItemCatInvtCostAmountNew; ItemCatInvtCostAmountNew)
                {
                }
                column(ItemCatInvtMargin; ItemCatInvtMargin)
                {
                }
                column(ItemCatInvtOld; ItemCatInvtOld)
                {
                }
                column(ItemCatOrderQty; ItemCatOrderQty)
                {
                }
                column(ItemCatOrderCostAmount; ItemCatOrderCostAmount)
                {
                }
                column(ItemCatProfitGrossProfit; ItemCatProfitGrossProfit)
                {
                }
                column(ItemCatProfitGrossProfitRate; ItemCatProfitGrossProfitRate)
                {
                }
                column(ItemCatProfitLUG; ItemCatProfitLUG)
                {
                }
                column(ItemCatProfitSuccessFigure; ItemCatProfitSuccessFigure)
                {
                }
                column(ItemSalesQty; ItemSalesQty)
                {
                }
                column(ItemSalesCostAmount; ItemSalesCostAmount)
                {
                }
                column(ItemSalesCostAmountOld; ItemSalesCostAmountOld)
                {
                }
                column(ItemSalesCostAmountNew; ItemSalesCostAmountNew)
                {
                }
                column(ItemSalesGrossAmount; ItemSalesGrossAmount)
                {
                }
                column(ItemSalesGrossAmountOld; ItemSalesGrossAmountOld)
                {
                }
                column(ItemSalesGrossAmountNew; ItemSalesGrossAmountNew)
                {
                }
                column(ItemSalesAverageSalesPrice; ItemSalesAverageSalesPrice)
                {
                }
                column(ItemSalesMargin; ItemSalesMargin)
                {
                }
                column(ItemSalesRate; ItemSalesRate)
                {
                }
                column(ItemSalesOld; ItemSalesOld)
                {
                }
                column(ItemPurchQty; ItemPurchQty)
                {
                }
                column(ItemPurchCostAmount; ItemPurchCostAmount)
                {
                }
                column(ItemPurchGrossAmount; ItemPurchGrossAmount)
                {
                }
                column(ItemPurchMargin; ItemPurchMargin)
                {
                }
                column(ItemInvtQty; ItemInvtQty)
                {
                }
                column(ItemInvtCostAmount; ItemInvtCostAmount)
                {
                }
                column(ItemInvtCostAmountOld; ItemInvtCostAmountOld)
                {
                }
                column(ItemInvtCostAmountNew; ItemInvtCostAmountNew)
                {
                }
                column(ItemInvtMargin; ItemInvtMargin)
                {
                }
                column(ItemInvtOld; ItemInvtOld)
                {
                }
                column(ItemOrderCostAmount; ItemOrderCostAmount)
                {
                }
                column(ItemOrderQty; ItemOrderQty)
                {
                }
                column(ItemProfitGrossProfit; ItemProfitGrossProfit)
                {
                }
                column(ItemProfitGrossProfitRate; ItemProfitGrossProfitRate)
                {
                }
                column(ItemProfitLUG; ItemProfitLUG)
                {
                }
                column(ItemProfitSuccessFigure; ItemProfitSuccessFigure)
                {
                }
                column(VendorSalesQty; VendorSalesQty)
                {
                }
                column(VendorSalesQtyOld; VendorSalesQtyOld)
                {
                }
                column(VendorSalesGrossAmount; VendorSalesGrossAmount)
                {
                }
                column(VendorSalesGrossAmountOld; VendorSalesGrossAmountOld)
                {
                }
                column(VendorSalesGrossAmountNew; VendorSalesGrossAmountNew)
                {
                }
                column(VendorSalesCostAmount; VendorSalesCostAmount)
                {
                }
                column(VendorSalesCostAmountOld; VendorSalesCostAmountOld)
                {
                }
                column(VendorSalesCostAmountNew; VendorSalesCostAmountNew)
                {
                }
                column(VendorSalesAverageSalesPrice; VendorSalesAverageSalesPrice)
                {
                }
                column(VendorSalesMargin; VendorSalesMargin)
                {
                }
                column(VendorSalesRate; VendorSalesRate)
                {
                }
                column(VendorSalesOld; VendorSalesOld)
                {
                }
                column(VendorPurchQty; VendorPurchQty)
                {
                }
                column(VendorPurchCostAmount; VendorPurchCostAmount)
                {
                }
                column(VendorPurchGrossAmount; VendorPurchGrossAmount)
                {
                }
                column(VendorPurchMargin; VendorPurchMargin)
                {
                }
                column(VendorInvtQty; VendorInvtQty)
                {
                }
                column(VendorInvtCostAmount; VendorInvtCostAmount)
                {
                }
                column(VendorInvtCostAmountOld; VendorInvtCostAmountOld)
                {
                }
                column(VendorInvtCostAmountNew; VendorInvtCostAmountNew)
                {
                }
                column(VendorInvtGrossAmount; VendorInvtGrossAmount)
                {
                }
                column(VendorInvtGrossAmountOld; VendorInvtGrossAmountOld)
                {
                }
                column(VendorInvtGrossAmountNew; VendorInvtGrossAmountNew)
                {
                }
                column(VendorInvtMargin; VendorInvtMargin)
                {
                }
                column(VendorInvtOld; VendorInvtOld)
                {
                }
                column(VendorOrderQty; VendorOrderQty)
                {
                }
                column(VendorOrderCostAmount; VendorOrderCostAmount)
                {
                }
                column(VendorProfitGrossProfit; VendorProfitGrossProfit)
                {
                }
                column(VendorProfitGrossProfitRate; VendorProfitGrossProfitRate)
                {
                }
                column(VendorProfitLUG; VendorProfitLUG)
                {
                }
                column(VendorProfitSuccessFigure; VendorProfitSuccessFigure)
                {
                }

                trigger OnAfterGetRecord()
                var
                    Date: Record Date;
                    Item: Record Item;
                    ItemCategory: Record "Item Category";
                    Vendor: Record Vendor;
                begin
                    //Item Category
                    if ItemCategory.Get("Item Category") then
                        ItemCatDescription := ItemCategory.Description
                    else
                        ItemCatDescription := '';

                    //Article
                    if Item.Get("Item No.") then
                        ItemDescription := Item.Description
                    else
                        ItemDescription := '';

                    //Vendor
                    if Vendor.Get("Vendor No.") then
                        VendorName := Vendor.Name
                    else
                        VendorName := '';

                    //Date
                    if Date.Get(Date."Period Type"::Month, EndDate) then
                        Month := Date."Period Name";

                    //Value EK and Value VK
                    CostAmount := "Cost Amount New" + "Cost Amount Old";
                    GrossSalesAmount := "Gross Sales Amount New" + "Gross Sales Amount Old";

                    //Span
                    if (CostAmount <> 0) and (GrossSalesAmount <> 0) then
                        MarginDecimal := Round((GrossSalesAmount - CostAmount) / GrossSalesAmount, 0.0001)
                    else
                        MarginDecimal := 0;

                    //Sum
                    if ItemCat <> "Item Category" then begin
                        ClearItemCatSums();
                        ItemCat := "Item Category";
                    end;

                    if ItemNo <> "Item No." then begin
                        ClearItemSums();
                        ItemNo := "Item No.";
                    end;

                    if VendorNo <> "Vendor No." then begin
                        ClearVendorSums();
                        VendorNo := "Vendor No.";
                    end;

                    case "Line Type" of
                        "Line Type"::Sales:
                            begin
                                ItemCatSalesQty := ItemCatSalesQty + Quantity;
                                ItemSalesQty := ItemSalesQty + Quantity;
                                VendorSalesQty := VendorSalesQty + Quantity;

                                ItemCatSalesQtyOld := ItemCatSalesQtyOld + "Quantity Old";
                                ItemSalesQtyOld := ItemSalesQtyOld + "Quantity Old";
                                VendorSalesQtyOld := VendorSalesQtyOld + "Quantity Old";

                                ItemCatSalesCostAmountNew := ItemCatSalesCostAmountNew + "Cost Amount New";
                                ItemSalesCostAmountNew := ItemSalesCostAmountNew + "Cost Amount New";
                                VendorSalesCostAmountNew := VendorSalesCostAmountNew + "Cost Amount New";

                                ItemCatSalesCostAmountOld := ItemCatSalesCostAmountOld + "Cost Amount Old";
                                ItemSalesCostAmountOld := ItemSalesCostAmountOld + "Cost Amount Old";
                                VendorSalesCostAmountOld := VendorSalesCostAmountOld + "Cost Amount Old";

                                ItemCatSalesGrossAmountNew := ItemCatSalesGrossAmountNew + "Gross Sales Amount New";
                                ItemSalesGrossAmountNew := ItemSalesGrossAmountNew + "Gross Sales Amount New";
                                VendorSalesGrossAmountNew := VendorSalesGrossAmountNew + "Gross Sales Amount New";

                                ItemCatSalesGrossAmountOld := ItemCatSalesGrossAmountOld + "Gross Sales Amount Old";
                                ItemSalesGrossAmountOld := ItemSalesGrossAmountOld + "Gross Sales Amount Old";
                                VendorSalesGrossAmountOld := VendorSalesGrossAmountOld + "Gross Sales Amount Old";

                                ItemCatSalesCostAmount := ItemCatSalesCostAmountOld + ItemCatSalesCostAmountNew;
                                ItemSalesCostAmount := ItemSalesCostAmountOld + ItemSalesCostAmountNew;
                                VendorSalesCostAmount := VendorSalesCostAmountOld + VendorSalesCostAmountNew;

                                ItemCatSalesGrossAmount := ItemCatSalesGrossAmountOld + ItemCatSalesGrossAmountNew;
                                ItemSalesGrossAmount := ItemSalesGrossAmountOld + ItemSalesGrossAmountNew;
                                VendorSalesGrossAmount := VendorSalesGrossAmountOld + VendorSalesGrossAmountNew;

                                ItemCatSalesAverageSalesPrice := Round(ItemCatSalesGrossAmount / ItemCatSalesQty);
                                ItemSalesAverageSalesPrice := Round(ItemSalesGrossAmount / ItemSalesQty);
                                VendorSalesAverageSalesPrice := Round(VendorSalesGrossAmount / VendorSalesQty);

                                ItemCatSalesMargin := (ItemCatSalesGrossAmount - ItemCatSalesCostAmount) / ItemCatSalesGrossAmount * 100;
                                ItemSalesMargin := (ItemSalesGrossAmount - ItemSalesCostAmount) / ItemSalesGrossAmount * 100;
                                VendorSalesMargin := (VendorSalesGrossAmount - VendorSalesCostAmount) / VendorSalesGrossAmount * 100;

                                ItemCatSalesOld := 100 / ItemCatSalesQty * ItemCatSalesQtyOld;
                                ItemSalesOld := 100 / ItemSalesQty * ItemSalesQtyOld;
                                VendorSalesOld := 100 / VendorSalesQty * VendorSalesQtyOld;

                                ItemCatProfitGrossProfit := ItemCatSalesGrossAmount - ItemCatSalesCostAmount;
                                ItemProfitGrossProfit := ItemSalesGrossAmount - ItemSalesCostAmount;
                                VendorProfitGrossProfit := VendorSalesGrossAmount - VendorSalesCostAmount;

                                ItemCatProfitGrossProfitRate := ItemCatProfitGrossProfit * 100 / ItemCatSalesCostAmount;
                                ItemProfitGrossProfitRate := ItemProfitGrossProfit * 100 / ItemSalesCostAmount;
                                VendorProfitGrossProfitRate := VendorProfitGrossProfit * 100 / VendorSalesCostAmount;
                            end;

                        "Line Type"::Purchase:
                            begin
                                ItemCatPurchQty := ItemCatPurchQty + Quantity;
                                ItemPurchQty := ItemPurchQty + Quantity;
                                VendorPurchQty := VendorPurchQty + Quantity;

                                ItemCatPurchCostAmount := ItemCatPurchCostAmount + "Cost Amount New" + "Cost Amount Old";
                                ItemPurchCostAmount := ItemPurchCostAmount + "Cost Amount New" + "Cost Amount Old";
                                VendorPurchCostAmount := VendorPurchCostAmount + "Cost Amount New" + "Cost Amount Old";

                                ItemCatPurchGrossAmount := ItemCatPurchGrossAmount + "Gross Sales Amount New" + "Gross Sales Amount Old";
                                ItemPurchGrossAmount := ItemPurchGrossAmount + "Gross Sales Amount New" + "Gross Sales Amount Old";
                                VendorPurchGrossAmount := VendorPurchGrossAmount + "Gross Sales Amount New" + "Gross Sales Amount Old";

                                ItemCatPurchMargin := (ItemCatPurchGrossAmount - ItemCatPurchCostAmount) / ItemCatPurchGrossAmount * 100;
                                ItemPurchMargin := (ItemPurchGrossAmount - ItemPurchCostAmount) / ItemPurchGrossAmount * 100;
                                VendorPurchMargin := (VendorPurchGrossAmount - VendorPurchCostAmount) / VendorPurchGrossAmount * 100;
                            end;

                        "Line Type"::Inventory:
                            begin
                                ItemCatInvtQty := ItemCatInvtQty + Quantity;
                                ItemInvtQty := ItemInvtQty + Quantity;
                                VendorInvtQty := VendorInvtQty + Quantity;

                                ItemCatInvtQtyOld := ItemCatInvtQtyOld + "Quantity Old";
                                ItemInvtQtyOld := ItemInvtQtyOld + "Quantity Old";
                                VendorInvtQtyOld := VendorInvtQtyOld + "Quantity Old";

                                ItemCatInvtCostAmountNew := ItemCatInvtCostAmountNew + "Cost Amount New";
                                ItemInvtCostAmountNew := ItemInvtCostAmountNew + "Cost Amount New";
                                VendorInvtCostAmountNew := VendorInvtCostAmountNew + "Cost Amount New";

                                ItemCatInvtCostAmountOld := ItemCatInvtCostAmountOld + "Cost Amount Old";
                                ItemInvtCostAmountOld := ItemInvtCostAmountOld + "Cost Amount Old";
                                VendorInvtCostAmountOld := VendorInvtCostAmountOld + "Cost Amount Old";

                                ItemCatInvtGrossAmountNew := ItemCatInvtGrossAmountNew + "Gross Sales Amount New";
                                ItemInvtGrossAmountNew := ItemInvtGrossAmountNew + "Gross Sales Amount New";
                                VendorInvtGrossAmountNew := VendorInvtGrossAmountNew + "Gross Sales Amount New";

                                ItemCatInvtGrossAmountOld := ItemCatInvtGrossAmountOld + "Gross Sales Amount Old";
                                ItemInvtGrossAmountOld := ItemInvtGrossAmountOld + "Gross Sales Amount Old";
                                VendorInvtGrossAmountOld := VendorInvtGrossAmountOld + "Gross Sales Amount Old";

                                ItemCatInvtCostAmount := ItemCatInvtCostAmountOld + ItemCatInvtCostAmountNew;
                                ItemInvtCostAmount := ItemInvtCostAmountOld + ItemInvtCostAmountNew;
                                VendorInvtCostAmount := VendorInvtCostAmountOld + VendorInvtCostAmountNew;

                                ItemCatInvtGrossAmount := ItemCatInvtGrossAmountOld + ItemCatInvtGrossAmountNew;
                                ItemInvtGrossAmount := ItemInvtGrossAmountOld + ItemInvtGrossAmountNew;
                                VendorInvtGrossAmount := VendorInvtGrossAmountOld + VendorInvtGrossAmountNew;

                                ItemCatInvtMargin := (ItemCatInvtGrossAmount - ItemCatInvtCostAmount) / ItemCatInvtGrossAmount * 100;
                                ItemInvtMargin := (ItemInvtGrossAmount - ItemInvtCostAmount) / ItemInvtGrossAmount * 100;
                                VendorInvtMargin := (VendorInvtGrossAmount - VendorInvtCostAmount) / VendorInvtGrossAmount * 100;

                                ItemCatInvtOld := 100 / ItemCatInvtQty * ItemCatInvtQtyOld;
                                ItemInvtOld := 100 / ItemInvtQty * ItemInvtQtyOld;
                                VendorInvtOld := 100 / VendorInvtQty * VendorInvtQtyOld;
                            end;

                        "Line Type"::Order:
                            begin
                                ItemCatOrderQty := ItemCatOrderQty + Quantity;
                                ItemOrderQty := ItemOrderQty + Quantity;
                                VendorOrderQty := VendorOrderQty + Quantity;

                                ItemCatOrderCostAmount := ItemCatOrderCostAmount + "Cost Amount New" + "Cost Amount Old";
                                ItemOrderCostAmount := ItemOrderCostAmount + "Cost Amount New" + "Cost Amount Old";
                                VendorOrderCostAmount := VendorOrderCostAmount + "Cost Amount New" + "Cost Amount Old";
                            end;

                    // "Line Type"::Profitability:
                    //ItemCatProfitLUG := //später
                    //ItemProfitLUG := //später
                    //ItemCatProfitSuccessFigure := //later
                    //ItemProfitSuccessFigure := //later
                    end;

                    //Sales Rate
                    if (ItemCatPurchQty <> 0) and (ItemCatSalesQty <> 0) then
                        ItemCatSalesRate := 100 / ItemCatPurchQty * ItemCatSalesQty
                    else
                        ItemCatSalesRate := 0;

                    if (ItemPurchQty <> 0) and (ItemSalesQty <> 0) then
                        ItemSalesRate := 100 / ItemPurchQty * ItemSalesQty
                    else
                        ItemSalesRate := 0;
                    if (VendorPurchQty <> 0) and (VendorSalesQty <> 0) then
                        VendorSalesRate := 100 / VendorPurchQty * VendorSalesQty
                    else
                        VendorSalesRate := 0;
                end;

                trigger OnPreDataItem()
                begin
                    Reset();
                    SetRange("Request ID", BETFNParamChiefExectvInfo."Request ID");

                    Clear(ItemCat);
                    ClearItemCatSums();
                    ClearItemSums();
                    ClearVendorSums();
                end;
            }

            trigger OnPreDataItem()
            begin
                Reset();
                SetRange("Request ID", BETFNParamChiefExectvInfo."Request ID");
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                group("Evaluation Period")
                {
                    Caption = 'Evaluation Period';
                    field(From; StartDate)
                    {
                        ApplicationArea = All;
                        Caption = 'From';
                        NotBlank = true;
                        ToolTip = 'Specifies the value of the From field.';
                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckStartDate(StartDate);
                        end;
                    }
                    field("To"; EndDate)
                    {
                        ApplicationArea = All;
                        Caption = 'To';
                        NotBlank = true;
                        ToolTip = 'Specifies the value of the To field.';
                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckEndDate(StartDate, EndDate);
                        end;
                    }
                }
                group("Filter")
                {
                    Caption = 'Filter';
                    field(Item; ItemFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Item';
                        Editable = true;
                        HideValue = false;
                        ToolTip = 'Specifies the value of the Item field.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ItemList: Page "Item List";
                        begin
                            ItemList.LookupMode(true);
                            if ItemList.RunModal() = Action::LookupOK then begin
                                Text := ItemList.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckItemFilter(ItemFilterText);
                        end;
                    }
                    field(Brand; BrandFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Brand';
                        ToolTip = 'Specifies the value of the Brand field.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            BrandsList: Page "BET FN Brands List";
                        begin
                            BrandsList.LookupMode(true);
                            if BrandsList.RunModal() = Action::LookupOK then begin
                                Text := BrandsList.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckBrandFilter(BrandFilterText);
                        end;
                    }
                    field(Division; DivisionFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Division';
                        ToolTip = 'Specifies the value of the Division field.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Division: Page "BET FN Division";
                        begin
                            Division.LookupMode(true);
                            if Division.RunModal() = Action::LookupOK then begin
                                Text := Division.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckDivisionFilter(DivisionFilterText);
                        end;
                    }
                    field("Item Category"; ItemCategoryFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Item Category';
                        ToolTip = 'Specifies the value of the Item Category field.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ItemCategories: Page "Item Categories";
                        begin
                            ItemCategories.LookupMode(true);
                            if ItemCategories.RunModal() = Action::LookupOK then begin
                                Text := ItemCategories.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckItemCategoryFilter(ItemCategoryFilterText);
                        end;
                    }
                    field(Location; LocationFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Location';
                        ToolTip = 'Specifies the value of the Location field.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            LocationList: Page "Location List";
                        begin
                            LocationList.LookupMode(true);
                            if LocationList.RunModal() = Action::LookupOK then begin
                                Text := LocationList.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckLocationFilter(LocationFilterText);
                        end;
                    }
                    field("Main Waregroup"; MainWaregroupFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Main Waregroup';
                        ToolTip = 'Specifies the value of the Main Waregroup field.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            MainWaregroup: Page "BET FN Main Waregroup";
                        begin
                            MainWaregroup.LookupMode(true);
                            if MainWaregroup.RunModal() = Action::LookupOK then begin
                                Text := MainWaregroup.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckMainWaregroupFilter(MainWaregroupFilterText);
                        end;
                    }
                    field(Season; SeasonFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Season';
                        ToolTip = 'Specifies the value of the Season field.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Season: Page "BET FN Season";
                        begin
                            Season.LookupMode(true);
                            if Season.RunModal() = Action::LookupOK then begin
                                Text := Season.GetSelectionFilter_FN();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckSeasonFilter(SeasonFilterText);
                        end;
                    }
                    field(Vendor; VendorFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Vendor';
                        ToolTip = 'Specifies the value of the Vendor field.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            VendorList: Page "Vendor List";
                        begin
                            VendorList.LookupMode(true);
                            if VendorList.RunModal() = Action::LookupOK then begin
                                Text := VendorList.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckVendorFilter(VendorFilterText);
                        end;
                    }
                    field(Agent; AgentFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Agent';
                        ToolTip = 'Specifies the value of the Agent field.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
#pragma warning disable AL0432 // Agent will be moved to Commission module in future. Object in X_TOCHECK. No migration of this function yet.
                            AgentList: Page "BET FN Agent List";
#pragma warning restore AL0432 // Agent will be moved to Commission module in future. Object in X_TOCHECK. No migration of this function yet.
                        begin
                            AgentList.LookupMode(true);
                            if AgentList.RunModal() = Action::LookupOK then begin
                                Text := AgentList.GetSelectionFilter_FN();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckAgentFilter(AgentFilterText);
                        end;
                    }
                    field(Customer; CustomerFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Customer';
                        ToolTip = 'Specifies the value of the Customer field.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            CustomerList: Page "Customer List";
                        begin
                            CustomerList.LookupMode(true);
                            if CustomerList.RunModal() = Action::LookupOK then begin
                                Text := CustomerList.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckCustomerFilter(CustomerFilterText);
                        end;
                    }
                    field("Order Type"; OrderTypeFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Order Type';
                        ToolTip = 'Specifies the value of the Order Type field.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            OrderTypes: Page "BET FN Order Types";
                        begin
                            OrderTypes.LookupMode(true);
                            if OrderTypes.RunModal() = Action::LookupOK then begin
                                Text := OrderTypes.GetSelectionFilter_FN();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckOrderTypeFilter(OrderTypeFilterText);
                        end;
                    }
                }
                group(Options)
                {
                    Caption = 'Options';
                    field("Show Size Matrix"; ShowSizeMatrix)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Size Matrix';
                        ToolTip = 'Specifies the value of the Show Size Matrix field.';
                    }
                    field("Show Old Goods"; ShowOldGoods)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Old Goods';
                        ToolTip = 'Specifies the value of the Show Old Goods field.';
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
        AccumulatedLbl = 'accumulated';
        AgentFilterLbl = 'Representative Filter';
        AverageSalesPriceLbl = 'ASP';
        BrandFilterLbl = 'Brand Filter';
        CostAmountLbl = 'Cost Amount';
        CustomerLbl = 'Customer';
        CustomerFilterLbl = 'Customer Filter';
        DivisionFilterLbl = 'Division Filter';
        EvaluationPeriodLbl = 'Evaluation Period';
        GrossAmountLbl = 'Gross Amount';
        GrossProfitLbl = 'Gross Profit';
        GrossProfitPctgLbl = 'GP%';
        InventoryLbl = 'Inventory';
        InventoryCostAmountNewLbl = 'Invt. Cost Amt. New';
        InventoryCostAmountOldLbl = 'Invt. Cost Amt. Old';
        InventoryCostAmountOldPctgLbl = 'Invt. Cost Amt. Old %';
        ItemLbl = 'Item';
        ItemCategoryLbl = 'Item Category';
        ItemCategoryFilterLbl = 'Item Category Filter';
        ItemFilterLbl = 'Item Filter';
        LocationFilterLbl = 'Location Filter';
        LUGLbl = 'LUG';
        MainWaregroupFilterLbl = 'Main Waregroup Filter';
        MarginLbl = 'Margin';
        NewLbl = 'old';
        OfLbl = 'of';
        OldLbl = 'old';
        OldGoodsLbl = 'Old Goods';
        OldPctgLbl = 'Old %';
        OrderLbl = 'Order';
        OrderTypeFilterLbl = 'Order Type Filter';
        OverallLbl = 'Overall';
        PageLbl = 'Page';
        PeriodLbl = 'Period';
        PurchaseLbl = 'Purchase';
        QuantityLbl = 'Quantity';
        ReturnOnInvestmentLbl = 'Return On Investment';
        SalePctgLbl = 'Sale %';
        SalesLbl = 'Sales';
        SalesCostAmountNewLbl = 'Sales Cost Amount New';
        SalesCostAmountOldLbl = 'Sales Cost Amt. Old';
        SalesCostAmountOldPctgLbl = 'Sales Cost Amt. Old %';
        SeasonFilterLbl = 'Season Filter';
        ShareLbl = 'Share';
        SizeLbl = 'Size';
        SuccessFigureLbl = 'Succ. Fig.';
        VendorLbl = 'Vendor';
        VendorFilterLbl = 'Vendor Filter';
    }

    trigger OnPostReport()
    begin
        //ResultsChiefExecutiveInfo.SetRange("Request ID",ParamChiefExecutiveInfo."Request ID");
        //ResultsChiefExecutiveInfo.DeleteAll();
    end;

    trigger OnPreReport()
    var
        BETFNOLAPMgtCodeunit: Codeunit "BET FN OLAP Mgt";
        CompanyLbl: Label 'Company';
    begin
        ListID := 0;
        RequestID := 0;
        ReportName := DelStr(CurrReport.ObjectId(), 1, 7);
        CompanyName := StrSubstNo('%1: %2', CompanyLbl, CompanyName());
        ServerName := StrSubstNo('%1', WorkDate());

        //Proof Setup Table of required fields
        BETFNOLAPSetup.Get();
        BETFNOLAPSetup.TestField("OLEDB User");
        BETFNOLAPSetup.TestField("OLEDB PW");
        BETFNOLAPSetup.TestField("Connection Timeout");
        BETFNOLAPSetup.TestField("Command Timeout");

        //Control character for Replacement of inverted commas
        Apostrophe := 39;

        //New record creation in parameter table
        BETFNParamChiefExectvInfo.Reset();
        BETFNParamChiefExectvInfo.ReadIsolation := BETFNParamChiefExectvInfo.ReadIsolation::UpdLock;

        if BETFNParamChiefExectvInfo.FindLast() then
            RequestID := BETFNParamChiefExectvInfo."Request ID";

        RequestID := RequestID + 1;

        BETFNParamChiefExectvInfo.Init();
        BETFNParamChiefExectvInfo."Request ID" := RequestID;
        BETFNParamChiefExectvInfo."List ID" := ListID;
        BETFNParamChiefExectvInfo."Start Date" := StartDate;
        BETFNParamChiefExectvInfo."End Date" := EndDate;
        BETFNParamChiefExectvInfo."Show Size Matrix" := ShowSizeMatrix;
        BETFNParamChiefExectvInfo."Sort Order" := SortOrder;
        BETFNParamChiefExectvInfo."Sort Key" := SortKey;
        BETFNParamChiefExectvInfo."Brand Filter Text" := DelChr(BrandFilterText, '=', Format(Apostrophe));
        BETFNParamChiefExectvInfo."Division Filter Text" := DelChr(DivisionFilterText, '=', Format(Apostrophe));
        BETFNParamChiefExectvInfo."Item Filter Text" := DelChr(ItemFilterText, '=', Format(Apostrophe));
        BETFNParamChiefExectvInfo."Item Category Filter Text" := DelChr(ItemCategoryFilterText, '=', Format(Apostrophe));
        BETFNParamChiefExectvInfo."Location Filter Text" := DelChr(LocationFilterText, '=', Format(Apostrophe));
        BETFNParamChiefExectvInfo."Main Waregroup Filter Text" := DelChr(MainWaregroupFilterText, '=', Format(Apostrophe));
        BETFNParamChiefExectvInfo."Season Filter Text" := DelChr(SeasonFilterText, '=', Format(Apostrophe));
        BETFNParamChiefExectvInfo."Vendor Filter Text" := DelChr(VendorFilterText, '=', Format(Apostrophe));
        BETFNParamChiefExectvInfo."Order Type Filter Text" := DelChr(OrderTypeFilterText, '=', Format(Apostrophe));
        BETFNParamChiefExectvInfo."Agent Filter Text" := DelChr(AgentFilterText, '=', Format(Apostrophe));
        BETFNParamChiefExectvInfo."Customer Filter Text" := DelChr(CustomerFilterText, '=', Format(Apostrophe));
        BETFNParamChiefExectvInfo.Insert();

        //Triggering Trigger
        BETFNParamChiefExectvInfo.Processed := true;
        BETFNParamChiefExectvInfo.Modify();

        //TEST --> Comment out again!!!!!!!!!!!!!!!!!!!!!!!!!!
        BETFNOLAPMgtCodeunit.FillTable5407648WithRandomValues(RequestID);
        //TEST --> Comment out again!!!!!!!!!!!!!!!!!!!!!!!!!!
    end;

    var
        BETFNOLAPSetup: Record "BET FN OLAP Setup";
        BETFNParamChiefExectvInfo: Record "BET FN Param Chief Exectv Info";
        BETFNOLAPMgt: Codeunit "BET FN OLAP Mgt";
        ShowOldGoods: Boolean;
        ShowSizeMatrix: Boolean;
        Apostrophe: Char;
        ItemCat: Code[20];
        ItemNo: Code[20];
        VendorNo: Code[20];
        EndDate: Date;
        StartDate: Date;
        CostAmount: Decimal;
        GrossSalesAmount: Decimal;
        ItemCatInvtCostAmount: Decimal;
        ItemCatInvtCostAmountNew: Decimal;
        ItemCatInvtCostAmountOld: Decimal;
        ItemCatInvtGrossAmount: Decimal;
        ItemCatInvtGrossAmountNew: Decimal;
        ItemCatInvtGrossAmountOld: Decimal;
        ItemCatInvtMargin: Decimal;
        ItemCatInvtOld: Decimal;
        ItemCatInvtQty: Decimal;
        ItemCatInvtQtyOld: Decimal;
        ItemCatOrderCostAmount: Decimal;
        ItemCatOrderQty: Decimal;
        ItemCatProfitGrossProfit: Decimal;
        ItemCatProfitGrossProfitRate: Decimal;
        ItemCatProfitLUG: Decimal;
        ItemCatProfitSuccessFigure: Decimal;
        ItemCatPurchCostAmount: Decimal;
        ItemCatPurchGrossAmount: Decimal;
        ItemCatPurchMargin: Decimal;
        ItemCatPurchQty: Decimal;
        ItemCatSalesAverageSalesPrice: Decimal;
        ItemCatSalesCostAmount: Decimal;
        ItemCatSalesCostAmountNew: Decimal;
        ItemCatSalesCostAmountOld: Decimal;
        ItemCatSalesGrossAmount: Decimal;
        ItemCatSalesGrossAmountNew: Decimal;
        ItemCatSalesGrossAmountOld: Decimal;
        ItemCatSalesMargin: Decimal;
        ItemCatSalesOld: Decimal;
        ItemCatSalesQty: Decimal;
        ItemCatSalesQtyOld: Decimal;
        ItemCatSalesRate: Decimal;
        ItemInvtCostAmount: Decimal;
        ItemInvtCostAmountNew: Decimal;
        ItemInvtCostAmountOld: Decimal;
        ItemInvtGrossAmount: Decimal;
        ItemInvtGrossAmountNew: Decimal;
        ItemInvtGrossAmountOld: Decimal;
        ItemInvtMargin: Decimal;
        ItemInvtOld: Decimal;
        ItemInvtQty: Decimal;
        ItemInvtQtyOld: Decimal;
        ItemOrderCostAmount: Decimal;
        ItemOrderQty: Decimal;
        ItemProfitGrossProfit: Decimal;
        ItemProfitGrossProfitRate: Decimal;
        ItemProfitLUG: Decimal;
        ItemProfitSuccessFigure: Decimal;
        ItemPurchCostAmount: Decimal;
        ItemPurchGrossAmount: Decimal;
        ItemPurchMargin: Decimal;
        ItemPurchQty: Decimal;
        ItemSalesAverageSalesPrice: Decimal;
        ItemSalesCostAmount: Decimal;
        ItemSalesCostAmountNew: Decimal;
        ItemSalesCostAmountOld: Decimal;
        ItemSalesGrossAmount: Decimal;
        ItemSalesGrossAmountNew: Decimal;
        ItemSalesGrossAmountOld: Decimal;
        ItemSalesMargin: Decimal;
        ItemSalesOld: Decimal;
        ItemSalesQty: Decimal;
        ItemSalesQtyOld: Decimal;
        ItemSalesRate: Decimal;
        MarginDecimal: Decimal;
        VendorInvtCostAmount: Decimal;
        VendorInvtCostAmountNew: Decimal;
        VendorInvtCostAmountOld: Decimal;
        VendorInvtGrossAmount: Decimal;
        VendorInvtGrossAmountNew: Decimal;
        VendorInvtGrossAmountOld: Decimal;
        VendorInvtMargin: Decimal;
        VendorInvtOld: Decimal;
        VendorInvtQty: Decimal;
        VendorInvtQtyOld: Decimal;
        VendorOrderCostAmount: Decimal;
        VendorOrderQty: Decimal;
        VendorProfitGrossProfit: Decimal;
        VendorProfitGrossProfitRate: Decimal;
        VendorProfitLUG: Decimal;
        VendorProfitSuccessFigure: Decimal;
        VendorPurchCostAmount: Decimal;
        VendorPurchGrossAmount: Decimal;
        VendorPurchMargin: Decimal;
        VendorPurchQty: Decimal;
        VendorSalesAverageSalesPrice: Decimal;
        VendorSalesCostAmount: Decimal;
        VendorSalesCostAmountNew: Decimal;
        VendorSalesCostAmountOld: Decimal;
        VendorSalesGrossAmount: Decimal;
        VendorSalesGrossAmountNew: Decimal;
        VendorSalesGrossAmountOld: Decimal;
        VendorSalesMargin: Decimal;
        VendorSalesOld: Decimal;
        VendorSalesQty: Decimal;
        VendorSalesQtyOld: Decimal;
        VendorSalesRate: Decimal;
        SortKey: Enum "BET FN Param Chief Exec Inf SK";
        SortOrder: Enum "BET FN Sort Order";
        ListID: Integer;
        RequestID: Integer;
        CompanyName: Text;
        ItemCatDescription: Text;
        ItemDescription: Text;
        Month: Text;
        ReportName: Text;
        ServerName: Text;
        VendorName: Text;
        AgentFilterText: Text[250];
        BrandFilterText: Text[250];
        CustomerFilterText: Text[250];
        DivisionFilterText: Text[250];
        ItemCategoryFilterText: Text[250];
        ItemFilterText: Text[250];
        LocationFilterText: Text[250];
        MainWaregroupFilterText: Text[250];
        OrderTypeFilterText: Text[250];
        SeasonFilterText: Text[250];
        VendorFilterText: Text[250];

    local procedure ClearItemCatSums()
    begin
        ItemCatSalesQty := 0;
        ItemCatSalesCostAmount := 0;
        ItemCatSalesCostAmountOld := 0;
        ItemCatSalesCostAmountNew := 0;
        ItemCatSalesGrossAmount := 0;
        ItemCatSalesGrossAmountOld := 0;
        ItemCatSalesGrossAmountNew := 0;
        ItemCatSalesAverageSalesPrice := 0;
        ItemCatSalesMargin := 0;
        ItemCatSalesRate := 0;
        ItemCatSalesOld := 0;
        ItemCatPurchQty := 0;
        ItemCatPurchCostAmount := 0;
        ItemCatPurchGrossAmount := 0;
        ItemCatPurchMargin := 0;
        ItemCatInvtQty := 0;
        ItemCatInvtCostAmount := 0;
        ItemCatInvtCostAmountOld := 0;
        ItemCatInvtCostAmountNew := 0;
        ItemCatInvtMargin := 0;
        ItemCatInvtOld := 0;
        ItemCatOrderQty := 0;
        ItemCatOrderCostAmount := 0;
        ItemCatProfitGrossProfit := 0;
        ItemCatProfitGrossProfitRate := 0;
        ItemCatProfitLUG := 0;
        ItemCatProfitSuccessFigure := 0;
    end;

    local procedure ClearItemSums()
    begin
        ItemSalesQty := 0;
        ItemSalesCostAmount := 0;
        ItemSalesCostAmountOld := 0;
        ItemSalesCostAmountNew := 0;
        ItemSalesGrossAmount := 0;
        ItemSalesGrossAmountOld := 0;
        ItemSalesGrossAmountNew := 0;
        ItemSalesAverageSalesPrice := 0;
        ItemSalesMargin := 0;
        ItemSalesRate := 0;
        ItemSalesOld := 0;
        ItemPurchQty := 0;
        ItemPurchCostAmount := 0;
        ItemPurchGrossAmount := 0;
        ItemPurchMargin := 0;
        ItemInvtQty := 0;
        ItemInvtCostAmount := 0;
        ItemInvtCostAmountOld := 0;
        ItemInvtCostAmountNew := 0;
        ItemInvtMargin := 0;
        ItemInvtOld := 0;
        ItemOrderQty := 0;
        ItemOrderCostAmount := 0;
        ItemProfitGrossProfit := 0;
        ItemProfitGrossProfitRate := 0;
        ItemProfitLUG := 0;
        ItemProfitSuccessFigure := 0;
    end;

    local procedure ClearVendorSums()
    begin
        VendorSalesQty := 0;
        VendorSalesCostAmount := 0;
        VendorSalesCostAmountOld := 0;
        VendorSalesCostAmountNew := 0;
        VendorSalesGrossAmount := 0;
        VendorSalesGrossAmountOld := 0;
        VendorSalesGrossAmountNew := 0;
        VendorSalesAverageSalesPrice := 0;
        VendorSalesMargin := 0;
        VendorSalesRate := 0;
        VendorSalesOld := 0;
        VendorPurchQty := 0;
        VendorPurchCostAmount := 0;
        VendorPurchGrossAmount := 0;
        VendorPurchMargin := 0;
        VendorInvtQty := 0;
        VendorInvtCostAmount := 0;
        VendorInvtCostAmountOld := 0;
        VendorInvtCostAmountNew := 0;
        VendorInvtMargin := 0;
        VendorInvtOld := 0;
        VendorOrderQty := 0;
        VendorOrderCostAmount := 0;
        VendorProfitGrossProfit := 0;
        VendorProfitGrossProfitRate := 0;
        VendorProfitLUG := 0;
        VendorProfitSuccessFigure := 0;
    end;
}