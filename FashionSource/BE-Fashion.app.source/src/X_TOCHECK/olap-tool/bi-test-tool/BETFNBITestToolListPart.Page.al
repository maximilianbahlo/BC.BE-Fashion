/// <summary>
/// [bi-test-tool]
/// Modules: 
/// </summary>
page 5407619 "BET FN BI Test Tool ListPart"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    Caption = 'BI Test Tool Lines';
    Editable = false;
    PageType = ListPart;
    SourceTable = "BET FN BI Test Tool Results";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                FreezeColumn = Division;
                Caption = 'Group';
                field("Start Date"; Rec."Start Date")
                {
                    Caption = 'Start Date';
                }
                field("End Date"; Rec."End Date")
                {
                    Caption = 'End Date';
                }
                field("Error Exists"; Rec."Error Exists")
                {
                    Caption = 'Error Exists';
                }
                field("Item No."; Rec."Item No.")
                {
                    TableRelation = Item;
                    Caption = 'Item No.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
                    Caption = 'Variant Code';
                }
                field("Location Code"; Rec."Location Code")
                {
                    TableRelation = Location;
                    Caption = 'Location Code';
                }
                field(Brand; Rec.Brand)
                {
                    TableRelation = "BET FN Brand";
                    Caption = 'Brand';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    TableRelation = "Item Category";
                    Caption = 'Item Category Code';
                }
                field("Main Waregroup"; Rec."Main Waregroup")
                {
                    TableRelation = "BET FN Main Waregroup";
                    Caption = 'Main Waregroup';
                }
                field(Season; Rec.Season)
                {
                    TableRelation = "BET FN Season";
                    Caption = 'Season';
                }
                field(Division; Rec.Division)
                {
                    TableRelation = "BET FN Division";
                    Caption = 'Division';
                }
                field("NAV Sale Quantity"; Rec."NAV Sale Quantity")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleQuantity;
                    Caption = 'NAV Sale Quantity';
                }
                field("BI Sale Quantity"; Rec."BI Sale Quantity")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleQuantity;
                    Caption = 'BI Sale Quantity';
                }
                field("NAV Sale Cost Amount"; Rec."NAV Sale Cost Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleCostAmount;
                    Caption = 'NAV Sale Cost Amount';
                }
                field("BI Sale Cost Amount"; Rec."BI Sale Cost Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleCostAmount;
                    Caption = 'BI Sale Cost Amount';
                }
                field("NAV Sale Gross Amount"; Rec."NAV Sale Gross Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleCostAmount;
                    ToolTip = 'Specifies the value of the NAV Sale Gross Amount field.';
                    Caption = 'NAV Sale Gross Amount';
                }
                field("BI Sale Gross Amount"; Rec."BI Sale Gross Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleCostAmount;
                    Caption = 'BI Sale Gross Amount';
                }
                field("NAV Sale Margin"; Rec."NAV Sale Margin")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleMargin;
                    Caption = 'NAV Sale Margin';
                }
                field("BI Sale Margin"; Rec."BI Sale Margin")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleMargin;
                    Caption = 'BI Sale Margin';
                }
                field("NAV Sale Average Gross Price"; Rec."NAV Sale Average Gross Price")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleAvgGrossPrice;
                    Caption = 'NAV Sale Average Gross Price';
                }
                field("BI Sale Average Gross Price"; Rec."BI Sale Average Gross Price")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleAvgGrossPrice;
                    Caption = 'BI Sale Average Gross Price';
                }
                field("NAV Sale Disc Amount Gross"; Rec."NAV Sale Disc Amount Gross")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleDiscAmountGross;
                    Caption = 'NAV Sale Disc Amount Gross';
                }
                field("BI Sale Disc Amount Gross"; Rec."BI Sale Disc Amount Gross")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorSaleDiscAmountGross;
                    Caption = 'BI Sale Disc Amount Gross';
                }
                field("NAV Purch Quantity Incl CrMemo"; Rec."NAV Purch Quantity Incl CrMemo")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchQuantityInclCrMemo;
                    Caption = 'NAV Purch Quantity Incl CrMemo';
                }
                field("BI Purch Quantity Incl CrMemo"; Rec."BI Purch Quantity Incl CrMemo")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchQuantityInclCrMemo;
                    Caption = 'BI Purch Quantity Incl CrMemo';
                }
                field("NAV Purch Quantity Incl Trans"; Rec."NAV Purch Quantity Incl Trans")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchQuantityInclTrans;
                    ToolTip = 'Specifies the value of the NAV Purch Quantity Incl Trans field.';
                    Caption = 'NAV Purch Quantity Incl Trans';
                }
                field("BI Purch Quantity Incl Trans"; Rec."BI Purch Quantity Incl Trans")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchQuantityInclTrans;
                    ToolTip = 'Specifies the value of the BI Purch Quantity Incl Trans field.';
                    Caption = 'BI Purch Quantity Incl Trans';
                }
                field("NAV Purch Cost Amt Incl CrMemo"; Rec."NAV Purch Cost Amt Incl CrMemo")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchCostAmtInclCrMemo;
                    Caption = 'NAV Purch Cost Amt Incl CrMemo';
                }
                field("BI Purch Cost Amt Incl CrMemo"; Rec."BI Purch Cost Amt Incl CrMemo")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchCostAmtInclCrMemo;
                    Caption = 'BI Purch Cost Amt Incl CrMemo';
                }
                field("NAV Purch Cost Amt Incl Trans"; Rec."NAV Purch Cost Amt Incl Trans")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchCostAmtInclTrans;
                    ToolTip = 'Specifies the value of the NAV Purch Cost Amt Incl Trans field.';
                    Caption = 'NAV Purch Cost Amt Incl Trans';
                }
                field("BI Purch Cost Amt Incl Trans"; Rec."BI Purch Cost Amt Incl Trans")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchCostAmtInclTrans;
                    ToolTip = 'Specifies the value of the BI Purch Cost Amt Incl Trans field.';
                    Caption = 'BI Purch Cost Amt Incl Trans';
                }
                field("NAV Purch Gross Value Incl CrM"; Rec."NAV Purch Gross Value Incl CrM")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchGrossValueInclCrMemo;
                    ToolTip = 'Specifies the value of the NAV Purch Gross Value Incl CrM field.';
                    Caption = 'NAV Purch Gross Value Incl CrM';
                }
                field("BI Purch Gross Value Incl CrM"; Rec."BI Purch Gross Value Incl CrM")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchGrossValueInclCrMemo;
                    ToolTip = 'Specifies the value of the BI Purch Gross Value Incl CrM field.';
                    Caption = 'BI Purch Gross Value Incl CrM';
                }
                field("NAV Purch Gross Value Incl Tra"; Rec."NAV Purch Gross Value Incl Tra")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchGrossValueInclTrans;
                    ToolTip = 'Specifies the value of the NAV Purch Gross Value Incl Tra field.';
                    Caption = 'NAV Purch Gross Value Incl Tra';
                }
                field("BI Purch Gross Value Incl Tra"; Rec."BI Purch Gross Value Incl Tra")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchGrossValueInclTrans;
                    ToolTip = 'Specifies the value of the BI Purch Gross Value Incl Tra field.';
                    Caption = 'BI Purch Gross Value Incl Tra';
                }
                field("NAV Purch Margin Sale Incl CrM"; Rec."NAV Purch Margin Sale Incl CrM")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchMarginInclCrMemo;
                    Caption = 'NAV Purch Margin Sale Incl CrM';
                }
                field("BI Purch Margin Sale Incl CrM"; Rec."BI Purch Margin Sale Incl CrM")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchMarginInclCrMemo;
                    Caption = 'BI Purch Margin Sale Incl CrM';
                }
                field("NAV Purch Margin Sale Incl Tra"; Rec."NAV Purch Margin Sale Incl Tra")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchMarginInclTrans;
                    Caption = 'NAV Purch Margin Sale Incl Tra';
                }
                field("BI Purch Margin Sale Incl Tra"; Rec."BI Purch Margin Sale Incl Tra")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorPurchMarginInclTrans;
                    Caption = 'BI Purch Margin Sale Incl Tra';
                }
                field("NAV Inventory Quantity"; Rec."NAV Inventory Quantity")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorInvtQuantity;
                    Caption = 'NAV Inventory Quantity';
                }
                field("BI Inventory Quantity"; Rec."BI Inventory Quantity")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorInvtQuantity;
                    Caption = 'BI Inventory Quantity';
                }
                field("NAV Inventory Cost Amount"; Rec."NAV Inventory Cost Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorInvtCostAmount;
                    Caption = 'NAV Inventory Cost Amount';
                }
                field("BI Inventory Cost Amount"; Rec."BI Inventory Cost Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorInvtCostAmount;
                    Caption = 'BI Inventory Cost Amount';
                }
                field("NAV Inventory Gross Amount"; Rec."NAV Inventory Gross Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorInvtGrossValue;
                    ToolTip = 'Specifies the value of the NAV Inventory Gross Amount field.';
                    Caption = 'NAV Inventory Gross Amount';
                }
                field("BI Inventory Gross Amount"; Rec."BI Inventory Gross Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorInvtGrossValue;
                    ToolTip = 'Specifies the value of the BI Inventory Gross Amount field.';
                    Caption = 'BI Inventory Gross Amount';
                }
                field("NAV Inventory Margin Sale"; Rec."NAV Inventory Margin Sale")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorInvtMargin;
                    Caption = 'NAV Inventory Margin Sale';
                }
                field("BI Inventory Margin Sale"; Rec."BI Inventory Margin Sale")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorInvtMargin;
                    Caption = 'BI Inventory Margin Sale';
                }
                field("NAV Order Quantity"; Rec."NAV Order Quantity")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorOrderQuantity;
                    Caption = 'NAV Order Quantity';
                }
                field("BI Order Quantity"; Rec."BI Order Quantity")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorOrderQuantity;
                    Caption = 'BI Order Quantity';
                }
                field("NAV Order Cost Amount"; Rec."NAV Order Cost Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorOrderCostAmount;
                    Caption = 'NAV Order Cost Amount';
                }
                field("BI Order Cost Amount"; Rec."BI Order Cost Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorOrderCostAmount;
                    Caption = 'BI Order Cost Amount';
                }
                field("NAV Order Gross Amount"; Rec."NAV Order Gross Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorOrderGrossValue;
                    ToolTip = 'Specifies the value of the NAV Order Gross Amount field.';
                    Caption = 'NAV Order Gross Amount';
                }
                field("BI Order Gross Amount"; Rec."BI Order Gross Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorOrderGrossValue;
                    ToolTip = 'Specifies the value of the BI Order Gross Amount field.';
                    Caption = 'BI Order Gross Amount';
                }
                field("NAV Order Margin Sale"; Rec."NAV Order Margin Sale")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorOrderMargin;
                    Caption = 'NAV Order Margin Sale';
                }
                field("BI Order Margin Sale"; Rec."BI Order Margin Sale")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorOrderMargin;
                    Caption = 'BI Order Margin Sale';
                }
                field("NAV Disc Amt Gross Incl Deduce"; Rec."NAV Disc Amt Gross Incl Deduce")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorDiscAmtGrossInclDeduce;
                    Caption = 'NAV Disc Amt Gross Incl Deduce';
                }
                field("BI Disc Amt Gross Incl Deduce"; Rec."BI Disc Amt Gross Incl Deduce")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorDiscAmtGrossInclDeduce;
                    Caption = 'BI Disc Amt Gross Incl Deduce';
                }
                field("NAV Deducer Amt Expected Rate"; Rec."NAV Deducer Amt Expected Rate")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorDeducerAmtExpectedRate;
                    Caption = 'NAV Deducer Amt Expected Rate';
                }
                field("BI Deducer Amt Expected Rate"; Rec."BI Deducer Amt Expected Rate")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorDeducerAmtExpectedRate;
                    Caption = 'BI Deducer Amt Expected Rate';
                }
                field("NAV Disc Amt Gross Rate"; Rec."NAV Disc Amt Gross Rate")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorDiscAmtGrossRate;
                    Caption = 'NAV Disc Amt Gross Rate';
                }
                field("BI Disc Amt Gross Rate"; Rec."BI Disc Amt Gross Rate")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorDiscAmtGrossRate;
                    Caption = 'BI Disc Amt Gross Rate';
                }
                field("NAV Sale Gross Profit"; Rec."NAV Sale Gross Profit")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorGrossProfit;
                    ToolTip = 'Specifies the value of the NAV Sale Gross Profit field.';
                    Caption = 'NAV Sale Gross Profit';
                }
                field("BI Sale Gross Profit"; Rec."BI Sale Gross Profit")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorGrossProfit;
                    ToolTip = 'Specifies the value of the BI Sale Gross Profit field.';
                    Caption = 'BI Sale Gross Profit';
                }
                field("NAV Sale Rate Cost Amount"; Rec."NAV Sale Rate Cost Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorGrossProfitRate;
                    ToolTip = 'Specifies the value of the NAV Sale Rate Cost Amount field.';
                    Caption = 'NAV Sale Rate Cost Amount';
                }
                field("BI Sale Rate Cost Amount"; Rec."BI Sale Rate Cost Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = ErrorGrossProfitRate;
                    ToolTip = 'Specifies the value of the BI Sale Rate Cost Amount field.';
                    Caption = 'BI Sale Rate Cost Amount';
                }
                field("NAV LUG"; Rec."NAV LUG")
                {
                    Caption = 'NAV LUG';
                }
                field("BI LUG"; Rec."BI LUG")
                {
                    Caption = 'BI LUG';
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
        TextField001 := SalesQtyLbl;
    end;

    var
        ErrorDeducerAmtExpectedRate: Boolean;
        ErrorDiscAmtGrossInclDeduce: Boolean;
        ErrorDiscAmtGrossRate: Boolean;
        ErrorGrossProfit: Boolean;
        ErrorGrossProfitRate: Boolean;
        ErrorInvtCostAmount: Boolean;
        ErrorInvtGrossValue: Boolean;
        ErrorInvtMargin: Boolean;
        ErrorInvtQuantity: Boolean;
        ErrorOrderCostAmount: Boolean;
        ErrorOrderGrossValue: Boolean;
        ErrorOrderMargin: Boolean;
        ErrorOrderQuantity: Boolean;
        ErrorPurchCostAmtInclCrMemo: Boolean;
        ErrorPurchCostAmtInclTrans: Boolean;
        ErrorPurchGrossValueInclCrMemo: Boolean;
        ErrorPurchGrossValueInclTrans: Boolean;
        ErrorPurchMarginInclCrMemo: Boolean;
        ErrorPurchMarginInclTrans: Boolean;
        ErrorPurchQuantityInclCrMemo: Boolean;
        ErrorPurchQuantityInclTrans: Boolean;
        ErrorSaleAvgGrossPrice: Boolean;
        ErrorSaleCostAmount: Boolean;
        ErrorSaleDiscAmountGross: Boolean;
        ErrorSaleMargin: Boolean;
        ErrorSaleQuantity: Boolean;
        SalesQtyLbl: Label 'Sales Quantity';
        TextField001: Text;

    local procedure SetStyle()
    begin
        ErrorSaleQuantity := Round(Rec."NAV Sale Quantity") <> Round(Rec."BI Sale Quantity");
        ErrorSaleCostAmount := Round(Rec."NAV Sale Cost Amount") <> Round(Rec."BI Sale Cost Amount");
        ErrorSaleMargin := Round(Rec."NAV Sale Margin") <> Round(Rec."BI Sale Margin");
        ErrorSaleAvgGrossPrice := Round(Rec."NAV Sale Average Gross Price") <> Round(Rec."BI Sale Average Gross Price");
        ErrorSaleDiscAmountGross := Round(Rec."NAV Sale Disc Amount Gross") <> Round(Rec."BI Sale Disc Amount Gross");
        ErrorPurchQuantityInclCrMemo := Round(Rec."NAV Purch Quantity Incl CrMemo") <> Round(Rec."BI Purch Quantity Incl CrMemo");
        ErrorPurchQuantityInclTrans := Round(Rec."NAV Purch Quantity Incl Trans") <> Round(Rec."BI Purch Quantity Incl Trans");
        ErrorPurchCostAmtInclCrMemo := Round(Rec."NAV Purch Cost Amt Incl CrMemo") <> Round(Rec."BI Purch Cost Amt Incl CrMemo");
        ErrorPurchCostAmtInclTrans := Round(Rec."NAV Purch Cost Amt Incl Trans") <> Round(Rec."BI Purch Cost Amt Incl Trans");
        ErrorPurchGrossValueInclCrMemo := Round(Rec."NAV Purch Gross Value Incl CrM") <> Round(Rec."BI Purch Gross Value Incl CrM");
        ErrorPurchGrossValueInclTrans := Round(Rec."NAV Purch Gross Value Incl Tra") <> Round(Rec."BI Purch Gross Value Incl Tra");
        ErrorPurchMarginInclCrMemo := Round(Rec."NAV Purch Margin Sale Incl CrM") <> Round(Rec."BI Purch Margin Sale Incl CrM");
        ErrorPurchMarginInclTrans := Round(Rec."NAV Purch Margin Sale Incl Tra") <> Round(Rec."BI Purch Margin Sale Incl Tra");
        ErrorInvtQuantity := Round(Rec."NAV Inventory Quantity") <> Round(Rec."BI Inventory Quantity");
        ErrorInvtCostAmount := Round(Rec."NAV Inventory Cost Amount") <> Round(Rec."BI Inventory Cost Amount");
        ErrorInvtGrossValue := Round(Rec."NAV Inventory Gross Amount") <> Round(Rec."BI Inventory Gross Amount");
        ErrorInvtMargin := Round(Rec."NAV Inventory Margin Sale") <> Round(Rec."BI Inventory Margin Sale");
        ErrorOrderQuantity := Round(Rec."NAV Order Quantity") <> Round(Rec."BI Order Quantity");
        ErrorOrderCostAmount := Round(Rec."NAV Order Cost Amount") <> Round(Rec."BI Order Cost Amount");
        ErrorOrderGrossValue := Round(Rec."NAV Order Gross Amount") <> Round(Rec."BI Order Gross Amount");
        ErrorOrderMargin := Round(Rec."NAV Order Margin Sale") <> Round(Rec."BI Order Margin Sale");
        ErrorDiscAmtGrossInclDeduce := Round(Rec."NAV Disc Amt Gross Incl Deduce") <> Round(Rec."BI Disc Amt Gross Incl Deduce");
        ErrorDeducerAmtExpectedRate := Round(Rec."NAV Deducer Amt Expected Rate") <> Round(Rec."BI Deducer Amt Expected Rate");
        ErrorDiscAmtGrossRate := Round(Rec."NAV Disc Amt Gross Rate") <> Round(Rec."BI Disc Amt Gross Rate");
        ErrorGrossProfit := Round(Rec."NAV Sale Gross Profit") <> Round(Rec."BI Sale Gross Profit");
        ErrorGrossProfitRate := Round(Rec."NAV Sale Rate Cost Amount") <> Round(Rec."BI Sale Rate Cost Amount");
    end;
}

