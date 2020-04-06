page 5407619 "BI Test Tool Listpart"
{
    Caption = 'BI Test Tool Lines';
    Editable = false;
    PageType = ListPart;
    SourceTable = "BI Test Tool Results";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                FreezeColumn = Division;
                field("Start Date"; "Start Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field("Error Exists"; "Error Exists")
                {
                }
                field("Item No."; "Item No.")
                {
                    TableRelation = Item;
                }
                field("Variant Code"; "Variant Code")
                {
                    TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
                }
                field("Location Code"; "Location Code")
                {
                    TableRelation = Location;
                }
                field(Brand; Brand)
                {
                    TableRelation = Brand;
                }
                field("Item Category Code"; "Item Category Code")
                {
                    TableRelation = "Item Category";
                }
                field("Main Waregroup"; "Main Waregroup")
                {
                    TableRelation = "Main Waregroup";
                }
                field(Season; Season)
                {
                    TableRelation = Season;
                }
                field(Division; Division)
                {
                    TableRelation = Division;
                }
                field("NAV Sale Quantity"; "NAV Sale Quantity")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleQuantity_G;
                }
                field("BI Sale Quantity"; "BI Sale Quantity")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleQuantity_G;
                }
                field("NAV Sale Cost Amount"; "NAV Sale Cost Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleCostAmount_G;
                }
                field("BI Sale Cost Amount"; "BI Sale Cost Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleCostAmount_G;
                }
                field("NAV Sale Gross Amount"; "NAV Sale Gross Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleCostAmount_G;
                }
                field("BI Sale Gross Amount"; "BI Sale Gross Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleCostAmount_G;
                }
                field("NAV Sale Margin"; "NAV Sale Margin")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleMargin_G;
                }
                field("BI Sale Margin"; "BI Sale Margin")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleMargin_G;
                }
                field("NAV Sale Average Gross Price"; "NAV Sale Average Gross Price")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleAvgGrossPrice_G;
                }
                field("BI Sale Average Gross Price"; "BI Sale Average Gross Price")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleAvgGrossPrice_G;
                }
                field("NAV Sale Disc Amount Gross"; "NAV Sale Disc Amount Gross")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleDiscAmountGross_G;
                }
                field("BI Sale Disc Amount Gross"; "BI Sale Disc Amount Gross")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleDiscAmountGross_G;
                }
                field("NAV Purch Quantity Incl CrMemo"; "NAV Purch Quantity Incl CrMemo")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchQuantityInclCrMemo_G;
                }
                field("BI Purch Quantity Incl CrMemo"; "BI Purch Quantity Incl CrMemo")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchQuantityInclCrMemo_G;
                }
                field("NAV Purch Quantity Incl Trans"; "NAV Purch Quantity Incl Trans")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchQuantityInclTrans_G;
                }
                field("BI Purch Quantity Incl Trans"; "BI Purch Quantity Incl Trans")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchQuantityInclTrans_G;
                }
                field("NAV Purch Cost Amt Incl CrMemo"; "NAV Purch Cost Amt Incl CrMemo")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchCostAmtInclCrMemo_G;
                }
                field("BI Purch Cost Amt Incl CrMemo"; "BI Purch Cost Amt Incl CrMemo")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchCostAmtInclCrMemo_G;
                }
                field("NAV Purch Cost Amt Incl Trans"; "NAV Purch Cost Amt Incl Trans")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchCostAmtInclTrans_G;
                }
                field("BI Purch Cost Amt Incl Trans"; "BI Purch Cost Amt Incl Trans")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchCostAmtInclTrans_G;
                }
                field("NAV Purch Gross Value Incl CrM"; "NAV Purch Gross Value Incl CrM")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchGrossValueInclCrMemo_G;
                }
                field("BI Purch Gross Value Incl CrM"; "BI Purch Gross Value Incl CrM")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchGrossValueInclCrMemo_G;
                }
                field("NAV Purch Gross Value Incl Tra"; "NAV Purch Gross Value Incl Tra")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchGrossValueInclTrans_G;
                }
                field("BI Purch Gross Value Incl Tra"; "BI Purch Gross Value Incl Tra")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchGrossValueInclTrans_G;
                }
                field("NAV Purch Margin Sale Incl CrM"; "NAV Purch Margin Sale Incl CrM")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchMarginInclCrMemo_G;
                }
                field("BI Purch Margin Sale Incl CrM"; "BI Purch Margin Sale Incl CrM")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchMarginInclCrMemo_G;
                }
                field("NAV Purch Margin Sale Incl Tra"; "NAV Purch Margin Sale Incl Tra")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchMarginInclTrans_G;
                }
                field("BI Purch Margin Sale Incl Tra"; "BI Purch Margin Sale Incl Tra")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchMarginInclTrans_G;
                }
                field("NAV Inventory Quantity"; "NAV Inventory Quantity")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorInvtQuantity_G;
                }
                field("BI Inventory Quantity"; "BI Inventory Quantity")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorInvtQuantity_G;
                }
                field("NAV Inventory Cost Amount"; "NAV Inventory Cost Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorInvtCostAmount_G;
                }
                field("BI Inventory Cost Amount"; "BI Inventory Cost Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorInvtCostAmount_G;
                }
                field("NAV Inventory Gross Amount"; "NAV Inventory Gross Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorInvtGrossValue_G;
                }
                field("BI Inventory Gross Amount"; "BI Inventory Gross Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorInvtGrossValue_G;
                }
                field("NAV Inventory Margin Sale"; "NAV Inventory Margin Sale")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorInvtMargin_G;
                }
                field("BI Inventory Margin Sale"; "BI Inventory Margin Sale")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorInvtMargin_G;
                }
                field("NAV Order Quantity"; "NAV Order Quantity")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorOrderQuantity_G;
                }
                field("BI Order Quantity"; "BI Order Quantity")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorOrderQuantity_G;
                }
                field("NAV Order Cost Amount"; "NAV Order Cost Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorOrderCostAmount_G;
                }
                field("BI Order Cost Amount"; "BI Order Cost Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorOrderCostAmount_G;
                }
                field("NAV Order Gross Amount"; "NAV Order Gross Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorOrderGrossValue_G;
                }
                field("BI Order Gross Amount"; "BI Order Gross Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorOrderGrossValue_G;
                }
                field("NAV Order Margin Sale"; "NAV Order Margin Sale")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorOrderMargin_G;
                }
                field("BI Order Margin Sale"; "BI Order Margin Sale")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorOrderMargin_G;
                }
                field("NAV Disc Amt Gross Incl Deduce"; "NAV Disc Amt Gross Incl Deduce")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorDiscAmtGrossInclDeduce_G;
                }
                field("BI Disc Amt Gross Incl Deduce"; "BI Disc Amt Gross Incl Deduce")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorDiscAmtGrossInclDeduce_G;
                }
                field("NAV Deducer Amt Expected Rate"; "NAV Deducer Amt Expected Rate")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorDeducerAmtExpectedRate_G;
                }
                field("BI Deducer Amt Expected Rate"; "BI Deducer Amt Expected Rate")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorDeducerAmtExpectedRate_G;
                }
                field("NAV Disc Amt Gross Rate"; "NAV Disc Amt Gross Rate")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorDiscAmtGrossRate_G;
                }
                field("BI Disc Amt Gross Rate"; "BI Disc Amt Gross Rate")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorDiscAmtGrossRate_G;
                }
                field("NAV Sale Gross Profit"; "NAV Sale Gross Profit")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorGrossProfit_G;
                }
                field("BI Sale Gross Profit"; "BI Sale Gross Profit")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorGrossProfit_G;
                }
                field("NAV Sale Rate Cost Amount"; "NAV Sale Rate Cost Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorGrossProfitRate_G;
                }
                field("BI Sale Rate Cost Amount"; "BI Sale Rate Cost Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorGrossProfitRate_G;
                }
                field("NAV LUG"; "NAV LUG")
                {
                }
                field("BI LUG"; "BI LUG")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        SetStyle();
    end;

    trigger OnInit()
    begin
        TextField001_G := SalesQtyLbl;
    end;

    var
        SalesQtyLbl: Label 'Sales Quantity';
        TextField001_G: Text;
        ErrorSaleQuantity_G: Boolean;
        ErrorSaleCostAmount_G: Boolean;
        ErrorSaleGrossValue_G: Boolean;
        ErrorSaleMargin_G: Boolean;
        ErrorSaleAvgGrossPrice_G: Boolean;
        ErrorSaleDiscAmountGross_G: Boolean;
        ErrorPurchQuantityInclCrMemo_G: Boolean;
        ErrorPurchQuantityInclTrans_G: Boolean;
        ErrorPurchCostAmtInclCrMemo_G: Boolean;
        ErrorPurchCostAmtInclTrans_G: Boolean;
        ErrorPurchGrossValueInclCrMemo_G: Boolean;
        ErrorPurchGrossValueInclTrans_G: Boolean;
        ErrorPurchMarginInclCrMemo_G: Boolean;
        ErrorPurchMarginInclTrans_G: Boolean;
        ErrorInvtQuantity_G: Boolean;
        ErrorInvtCostAmount_G: Boolean;
        ErrorInvtGrossValue_G: Boolean;
        ErrorInvtMargin_G: Boolean;
        ErrorOrderQuantity_G: Boolean;
        ErrorOrderCostAmount_G: Boolean;
        ErrorOrderGrossValue_G: Boolean;
        ErrorOrderMargin_G: Boolean;
        ErrorDiscAmtGrossInclDeduce_G: Boolean;
        ErrorDeducerAmtExpectedRate_G: Boolean;
        ErrorDiscAmtGrossRate_G: Boolean;
        ErrorGrossProfit_G: Boolean;
        ErrorGrossProfitRate_G: Boolean;

    local procedure SetStyle()
    begin
        ErrorSaleQuantity_G := Round("NAV Sale Quantity") <> Round("BI Sale Quantity");
        ErrorSaleCostAmount_G := Round("NAV Sale Cost Amount") <> Round("BI Sale Cost Amount");
        ErrorSaleGrossValue_G := Round("NAV Sale Gross Amount") <> Round("BI Sale Gross Amount");
        ErrorSaleMargin_G := Round("NAV Sale Margin") <> Round("BI Sale Margin");
        ErrorSaleAvgGrossPrice_G := Round("NAV Sale Average Gross Price") <> Round("BI Sale Average Gross Price");
        ErrorSaleDiscAmountGross_G := Round("NAV Sale Disc Amount Gross") <> Round("BI Sale Disc Amount Gross");
        ErrorPurchQuantityInclCrMemo_G := Round("NAV Purch Quantity Incl CrMemo") <> Round("BI Purch Quantity Incl CrMemo");
        ErrorPurchQuantityInclTrans_G := Round("NAV Purch Quantity Incl Trans") <> Round("BI Purch Quantity Incl Trans");
        ErrorPurchCostAmtInclCrMemo_G := Round("NAV Purch Cost Amt Incl CrMemo") <> Round("BI Purch Cost Amt Incl CrMemo");
        ErrorPurchCostAmtInclTrans_G := Round("NAV Purch Cost Amt Incl Trans") <> Round("BI Purch Cost Amt Incl Trans");
        ErrorPurchGrossValueInclCrMemo_G := Round("NAV Purch Gross Value Incl CrM") <> Round("BI Purch Gross Value Incl CrM");
        ErrorPurchGrossValueInclTrans_G := Round("NAV Purch Gross Value Incl Tra") <> Round("BI Purch Gross Value Incl Tra");
        ErrorPurchMarginInclCrMemo_G := Round("NAV Purch Margin Sale Incl CrM") <> Round("BI Purch Margin Sale Incl CrM");
        ErrorPurchMarginInclTrans_G := Round("NAV Purch Margin Sale Incl Tra") <> Round("BI Purch Margin Sale Incl Tra");
        ErrorInvtQuantity_G := Round("NAV Inventory Quantity") <> Round("BI Inventory Quantity");
        ErrorInvtCostAmount_G := Round("NAV Inventory Cost Amount") <> Round("BI Inventory Cost Amount");
        ErrorInvtGrossValue_G := Round("NAV Inventory Gross Amount") <> Round("BI Inventory Gross Amount");
        ErrorInvtMargin_G := Round("NAV Inventory Margin Sale") <> Round("BI Inventory Margin Sale");
        ErrorOrderQuantity_G := Round("NAV Order Quantity") <> Round("BI Order Quantity");
        ErrorOrderCostAmount_G := Round("NAV Order Cost Amount") <> Round("BI Order Cost Amount");
        ErrorOrderGrossValue_G := Round("NAV Order Gross Amount") <> Round("BI Order Gross Amount");
        ErrorOrderMargin_G := Round("NAV Order Margin Sale") <> Round("BI Order Margin Sale");
        ErrorDiscAmtGrossInclDeduce_G := Round("NAV Disc Amt Gross Incl Deduce") <> Round("BI Disc Amt Gross Incl Deduce");
        ErrorDeducerAmtExpectedRate_G := Round("NAV Deducer Amt Expected Rate") <> Round("BI Deducer Amt Expected Rate");
        ErrorDiscAmtGrossRate_G := Round("NAV Disc Amt Gross Rate") <> Round("BI Disc Amt Gross Rate");
        ErrorGrossProfit_G := Round("NAV Sale Gross Profit") <> Round("BI Sale Gross Profit");
        ErrorGrossProfitRate_G := Round("NAV Sale Rate Cost Amount") <> Round("BI Sale Rate Cost Amount");
    end;
}

