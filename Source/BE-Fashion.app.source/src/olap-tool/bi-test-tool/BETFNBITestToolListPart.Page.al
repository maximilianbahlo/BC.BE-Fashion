#if ONPREM
/// <summary>
/// [bi-test-tool]
/// Modules: 
/// </summary>
page 5407619 "BET FN BI Test Tool ListPart"
{
    Caption = 'BI Test Tool Lines';
    Editable = false;
    PageType = ListPart;
    SourceTable = "BET FN BI Test Tool Results";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                FreezeColumn = Division;
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Start Date.';
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the End Date.';
                }
                field("Error Exists"; Rec."Error Exists")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether an error exists.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    TableRelation = Item;
                    ToolTip = 'Specifies the Item No.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
                    ToolTip = 'Specifies the Variant Code.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    TableRelation = Location;
                    ToolTip = 'Specifies the Location Code.';
                }
                field(Brand; Rec.Brand)
                {
                    ApplicationArea = All;
                    TableRelation = "BET FN Brand";
                    ToolTip = 'Specifies the Brand.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    TableRelation = "Item Category";
                    ToolTip = 'Specifies the Item Category Code.';
                }
                field("Main Waregroup"; Rec."Main Waregroup")
                {
                    ApplicationArea = All;
                    TableRelation = "BET FN Main Waregroup";
                    ToolTip = 'Specifies the Main Waregroup.';
                }
                field(Season; Rec.Season)
                {
                    ApplicationArea = All;
                    TableRelation = "BET FN Season";
                    ToolTip = 'Specifies the Season.';
                }
                field(Division; Rec.Division)
                {
                    ApplicationArea = All;
                    TableRelation = "BET FN Division";
                    ToolTip = 'Specifies the Division.';
                }
                field("NAV Sale Quantity"; Rec."NAV Sale Quantity")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleQuantity_G;
                    ToolTip = 'Specifies the NAV Sale Quantity.';
                }
                field("BI Sale Quantity"; Rec."BI Sale Quantity")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleQuantity_G;
                    ToolTip = 'Specifies the BI Sale Quantity.';
                }
                field("NAV Sale Cost Amount"; Rec."NAV Sale Cost Amount")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleCostAmount_G;
                    ToolTip = 'Specifies the NAV Sale Cost Amount.';
                }
                field("BI Sale Cost Amount"; Rec."BI Sale Cost Amount")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleCostAmount_G;
                    ToolTip = 'Specifies the BI Sale Cost Amount.';
                }
                field("NAV Sale Gross Amount"; Rec."NAV Sale Gross Amount")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleCostAmount_G;
                    ToolTip = 'Specifies the NAV Sale Gross Amount.';
                }
                field("BI Sale Gross Amount"; Rec."BI Sale Gross Amount")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleCostAmount_G;
                    ToolTip = 'Specifies the BI Sale Gross Amount.';
                }
                field("NAV Sale Margin"; Rec."NAV Sale Margin")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleMargin_G;
                    ToolTip = 'Specifies the NAV Sale Margin.';
                }
                field("BI Sale Margin"; Rec."BI Sale Margin")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleMargin_G;
                    ToolTip = 'Specifies the BI Sale Margin.';
                }
                field("NAV Sale Average Gross Price"; Rec."NAV Sale Average Gross Price")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleAvgGrossPrice_G;
                    ToolTip = 'Specifies the NAV Sale Average Gross Price.';
                }
                field("BI Sale Average Gross Price"; Rec."BI Sale Average Gross Price")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleAvgGrossPrice_G;
                    ToolTip = 'Specifies the BI Sale Average Gross Price.';
                }
                field("NAV Sale Disc Amount Gross"; Rec."NAV Sale Disc Amount Gross")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleDiscAmountGross_G;
                    ToolTip = 'Specifies the NAV Sale Discount Amount Gross.';
                }
                field("BI Sale Disc Amount Gross"; Rec."BI Sale Disc Amount Gross")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleDiscAmountGross_G;
                    ToolTip = 'Specifies the BI Dale Discount Amount Gross.';
                }
                field("NAV Purch Quantity Incl CrMemo"; Rec."NAV Purch Quantity Incl CrMemo")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchQuantityInclCrMemo_G;
                    ToolTip = 'Specifies the NAV Purchase Quantity Including Credit Memo.';
                }
                field("BI Purch Quantity Incl CrMemo"; Rec."BI Purch Quantity Incl CrMemo")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchQuantityInclCrMemo_G;
                    ToolTip = 'Specifies the BI Purchase Quantity Including Credit Memo.';
                }
                field("NAV Purch Quantity Incl Trans"; Rec."NAV Purch Quantity Incl Trans")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchQuantityInclTrans_G;
                    ToolTip = 'Specifies the NAV Purchase Quantity Including Trans.';
                }
                field("BI Purch Quantity Incl Trans"; Rec."BI Purch Quantity Incl Trans")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchQuantityInclTrans_G;
                    ToolTip = 'Specifies the BI Purchase Quantity Including Trans.';
                }
                field("NAV Purch Cost Amt Incl CrMemo"; Rec."NAV Purch Cost Amt Incl CrMemo")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchCostAmtInclCrMemo_G;
                    ToolTip = 'Specifies the NAV Purchase Cost Amount Including Credit Memo.';
                }
                field("BI Purch Cost Amt Incl CrMemo"; Rec."BI Purch Cost Amt Incl CrMemo")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchCostAmtInclCrMemo_G;
                    ToolTip = 'Specifies the BI Purchase Cost Amount Including Credit Memo.';
                }
                field("NAV Purch Cost Amt Incl Trans"; Rec."NAV Purch Cost Amt Incl Trans")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchCostAmtInclTrans_G;
                    ToolTip = 'Specifies the NAV Purchase Cost Amount Including Trans.';
                }
                field("BI Purch Cost Amt Incl Trans"; Rec."BI Purch Cost Amt Incl Trans")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchCostAmtInclTrans_G;
                    ToolTip = 'Specifies the BI Purchase Cost Amount Including Trans.';
                }
                field("NAV Purch Gross Value Incl CrM"; Rec."NAV Purch Gross Value Incl CrM")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchGrossValueInclCrMemo_G;
                    ToolTip = 'Specifies the NAV Purchase Gross Value Including Credit Memo.';
                }
                field("BI Purch Gross Value Incl CrM"; Rec."BI Purch Gross Value Incl CrM")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchGrossValueInclCrMemo_G;
                    ToolTip = 'Specifies the BI Purchase Gross Value Including Credit Memo.';
                }
                field("NAV Purch Gross Value Incl Tra"; Rec."NAV Purch Gross Value Incl Tra")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchGrossValueInclTrans_G;
                    ToolTip = 'Specifies the NAV Purchase Gross Value Including Trans.';
                }
                field("BI Purch Gross Value Incl Tra"; Rec."BI Purch Gross Value Incl Tra")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchGrossValueInclTrans_G;
                    ToolTip = 'Specifies the BI Purchase Gross Value Including Trans.';
                }
                field("NAV Purch Margin Sale Incl CrM"; Rec."NAV Purch Margin Sale Incl CrM")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchMarginInclCrMemo_G;
                    ToolTip = 'Specifies the NAV Purchase Margin Sale Including Credit Memo.';
                }
                field("BI Purch Margin Sale Incl CrM"; Rec."BI Purch Margin Sale Incl CrM")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchMarginInclCrMemo_G;
                    ToolTip = 'Specifies the BI Purchase Margin Sale Including Credit Memo.';
                }
                field("NAV Purch Margin Sale Incl Tra"; Rec."NAV Purch Margin Sale Incl Tra")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchMarginInclTrans_G;
                    ToolTip = 'Specifies the NAV Purchase Margin Sale Including Trans.';
                }
                field("BI Purch Margin Sale Incl Tra"; Rec."BI Purch Margin Sale Incl Tra")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchMarginInclTrans_G;
                    ToolTip = 'Specifies the BI Purchase Margin Sale Including Trans.';
                }
                field("NAV Inventory Quantity"; Rec."NAV Inventory Quantity")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorInvtQuantity_G;
                    ToolTip = 'Specifies the NAV Inventory Quantity.';
                }
                field("BI Inventory Quantity"; Rec."BI Inventory Quantity")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorInvtQuantity_G;
                    ToolTip = 'Specifies the BI Inventory Quantity.';
                }
                field("NAV Inventory Cost Amount"; Rec."NAV Inventory Cost Amount")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorInvtCostAmount_G;
                    ToolTip = 'Specifies the NAV Inventory Cost Amount.';
                }
                field("BI Inventory Cost Amount"; Rec."BI Inventory Cost Amount")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorInvtCostAmount_G;
                    ToolTip = 'Specifies the BI Inventory Cost Amount.';
                }
                field("NAV Inventory Gross Amount"; Rec."NAV Inventory Gross Amount")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorInvtGrossValue_G;
                    ToolTip = 'Specifies the NAV Inventory Gross Amount.';
                }
                field("BI Inventory Gross Amount"; Rec."BI Inventory Gross Amount")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorInvtGrossValue_G;
                    ToolTip = 'Specifies the BI Inventory Gross Amount.';
                }
                field("NAV Inventory Margin Sale"; Rec."NAV Inventory Margin Sale")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorInvtMargin_G;
                    ToolTip = 'Specifies the NAV Inventory Margin Sale.';
                }
                field("BI Inventory Margin Sale"; Rec."BI Inventory Margin Sale")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorInvtMargin_G;
                }
                field("NAV Order Quantity"; Rec."NAV Order Quantity")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorOrderQuantity_G;
                }
                field("BI Order Quantity"; Rec."BI Order Quantity")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorOrderQuantity_G;
                }
                field("NAV Order Cost Amount"; Rec."NAV Order Cost Amount")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorOrderCostAmount_G;
                }
                field("BI Order Cost Amount"; Rec."BI Order Cost Amount")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorOrderCostAmount_G;
                }
                field("NAV Order Gross Amount"; Rec."NAV Order Gross Amount")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorOrderGrossValue_G;
                }
                field("BI Order Gross Amount"; Rec."BI Order Gross Amount")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorOrderGrossValue_G;
                }
                field("NAV Order Margin Sale"; Rec."NAV Order Margin Sale")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorOrderMargin_G;
                }
                field("BI Order Margin Sale"; Rec."BI Order Margin Sale")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorOrderMargin_G;
                }
                field("NAV Disc Amt Gross Incl Deduce"; Rec."NAV Disc Amt Gross Incl Deduce")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorDiscAmtGrossInclDeduce_G;
                }
                field("BI Disc Amt Gross Incl Deduce"; Rec."BI Disc Amt Gross Incl Deduce")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorDiscAmtGrossInclDeduce_G;
                }
                field("NAV Deducer Amt Expected Rate"; Rec."NAV Deducer Amt Expected Rate")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorDeducerAmtExpectedRate_G;
                }
                field("BI Deducer Amt Expected Rate"; Rec."BI Deducer Amt Expected Rate")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorDeducerAmtExpectedRate_G;
                    ToolTip = 'Specifies the BI Deducer Amount Expected Rate.';
                }
                field("NAV Disc Amt Gross Rate"; Rec."NAV Disc Amt Gross Rate")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorDiscAmtGrossRate_G;
                    ToolTip = 'Specifies the NAV Discount Amount Gross Rate.';
                }
                field("BI Disc Amt Gross Rate"; Rec."BI Disc Amt Gross Rate")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorDiscAmtGrossRate_G;
                    ToolTip = 'Specifies the BI Discount Amount Gross Rate.';
                }
                field("NAV Sale Gross Profit"; Rec."NAV Sale Gross Profit")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorGrossProfit_G;
                    ToolTip = 'Specifies the NAV Sale Gross Profit.';
                }
                field("BI Sale Gross Profit"; Rec."BI Sale Gross Profit")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorGrossProfit_G;
                    ToolTip = 'Specifies the BI Sale Gross Profit.';
                }
                field("NAV Sale Rate Cost Amount"; Rec."NAV Sale Rate Cost Amount")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorGrossProfitRate_G;
                    ToolTip = 'Specifies the NAV Sale Rate Cost Amount.';
                }
                field("BI Sale Rate Cost Amount"; Rec."BI Sale Rate Cost Amount")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = ErrorGrossProfitRate_G;
                    ToolTip = 'Specifies the BI Sale Rate Cost Amount.';
                }
                field("NAV LUG"; Rec."NAV LUG")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the NAV LUG.';
                }
                field("BI LUG"; Rec."BI LUG")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the BI LUG.';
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
        ErrorSaleQuantity_G := Round(Rec."NAV Sale Quantity") <> Round(Rec."BI Sale Quantity");
        ErrorSaleCostAmount_G := Round(Rec."NAV Sale Cost Amount") <> Round(Rec."BI Sale Cost Amount");
        ErrorSaleGrossValue_G := Round(Rec."NAV Sale Gross Amount") <> Round(Rec."BI Sale Gross Amount");
        ErrorSaleMargin_G := Round(Rec."NAV Sale Margin") <> Round(Rec."BI Sale Margin");
        ErrorSaleAvgGrossPrice_G := Round(Rec."NAV Sale Average Gross Price") <> Round(Rec."BI Sale Average Gross Price");
        ErrorSaleDiscAmountGross_G := Round(Rec."NAV Sale Disc Amount Gross") <> Round(Rec."BI Sale Disc Amount Gross");
        ErrorPurchQuantityInclCrMemo_G := Round(Rec."NAV Purch Quantity Incl CrMemo") <> Round(Rec."BI Purch Quantity Incl CrMemo");
        ErrorPurchQuantityInclTrans_G := Round(Rec."NAV Purch Quantity Incl Trans") <> Round(Rec."BI Purch Quantity Incl Trans");
        ErrorPurchCostAmtInclCrMemo_G := Round(Rec."NAV Purch Cost Amt Incl CrMemo") <> Round(Rec."BI Purch Cost Amt Incl CrMemo");
        ErrorPurchCostAmtInclTrans_G := Round(Rec."NAV Purch Cost Amt Incl Trans") <> Round(Rec."BI Purch Cost Amt Incl Trans");
        ErrorPurchGrossValueInclCrMemo_G := Round(Rec."NAV Purch Gross Value Incl CrM") <> Round(Rec."BI Purch Gross Value Incl CrM");
        ErrorPurchGrossValueInclTrans_G := Round(Rec."NAV Purch Gross Value Incl Tra") <> Round(Rec."BI Purch Gross Value Incl Tra");
        ErrorPurchMarginInclCrMemo_G := Round(Rec."NAV Purch Margin Sale Incl CrM") <> Round(Rec."BI Purch Margin Sale Incl CrM");
        ErrorPurchMarginInclTrans_G := Round(Rec."NAV Purch Margin Sale Incl Tra") <> Round(Rec."BI Purch Margin Sale Incl Tra");
        ErrorInvtQuantity_G := Round(Rec."NAV Inventory Quantity") <> Round(Rec."BI Inventory Quantity");
        ErrorInvtCostAmount_G := Round(Rec."NAV Inventory Cost Amount") <> Round(Rec."BI Inventory Cost Amount");
        ErrorInvtGrossValue_G := Round(Rec."NAV Inventory Gross Amount") <> Round(Rec."BI Inventory Gross Amount");
        ErrorInvtMargin_G := Round(Rec."NAV Inventory Margin Sale") <> Round(Rec."BI Inventory Margin Sale");
        ErrorOrderQuantity_G := Round(Rec."NAV Order Quantity") <> Round(Rec."BI Order Quantity");
        ErrorOrderCostAmount_G := Round(Rec."NAV Order Cost Amount") <> Round(Rec."BI Order Cost Amount");
        ErrorOrderGrossValue_G := Round(Rec."NAV Order Gross Amount") <> Round(Rec."BI Order Gross Amount");
        ErrorOrderMargin_G := Round(Rec."NAV Order Margin Sale") <> Round(Rec."BI Order Margin Sale");
        ErrorDiscAmtGrossInclDeduce_G := Round(Rec."NAV Disc Amt Gross Incl Deduce") <> Round(Rec."BI Disc Amt Gross Incl Deduce");
        ErrorDeducerAmtExpectedRate_G := Round(Rec."NAV Deducer Amt Expected Rate") <> Round(Rec."BI Deducer Amt Expected Rate");
        ErrorDiscAmtGrossRate_G := Round(Rec."NAV Disc Amt Gross Rate") <> Round(Rec."BI Disc Amt Gross Rate");
        ErrorGrossProfit_G := Round(Rec."NAV Sale Gross Profit") <> Round(Rec."BI Sale Gross Profit");
        ErrorGrossProfitRate_G := Round(Rec."NAV Sale Rate Cost Amount") <> Round(Rec."BI Sale Rate Cost Amount");
    end;
}
#endif
