/// <summary>
/// [bi-test-tool]
/// Modules: 
/// </summary>
page 5407617 "BET FN BI Test Tool CardPart"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    Caption = 'Comparison Sales and Purchase';
    PageType = CardPart;
    SourceTable = "BET FN BI Test Tool Results";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(Sale)
            {
                Caption = 'Sale';

                //The GridLayout property is only supported on controls of type Grid
                //GridLayout = Columns;
                fixed(Control5079254)
                {
                    //The GridLayout property is only supported on controls of type Grid
                    //GridLayout = Columns;
                    ShowCaption = false;

                    group("Sale Quantity")
                    {
                        Caption = 'Sale Quantity';
                        field("NAV Sale Quantity"; Rec."NAV Sale Quantity")
                        {
                            Caption = 'NAV Sale Quantity';
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleQuantity;
                        }
                        field("BI Sale Quantity"; Rec."BI Sale Quantity")
                        {
                            Caption = 'BI Sale Quantity';
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleQuantity;
                        }
                    }
                    group("Sale Cost Amount")
                    {
                        Caption = 'Sale Cost Amount';

                        field("NAV Sale Cost Amount"; Rec."NAV Sale Cost Amount")
                        {
                            Caption = 'NAV Sale Cost Amount';
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleCostAmount;
                        }
                        field("BI Sale Cost Amount"; Rec."BI Sale Cost Amount")
                        {
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleCostAmount;
                            Caption = 'BI Sale Cost Amount';
                        }
                    }
                    group("Sale Gross Amount")
                    {
                        Caption = 'Sale Gross Amount';

                        field("NAV Sale Gross Amount"; Rec."NAV Sale Gross Amount")
                        {
                            Caption = 'NAV Sale Gross Value';
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleGrossValue;
                        }
                        field("BI Sale Gross Amount"; Rec."BI Sale Gross Amount")
                        {
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleGrossValue;
                            Caption = 'BI Sale Gross Amount';
                        }
                    }
                    group("Sale Margin")
                    {
                        Caption = 'Sale Margin';

                        field("NAV Sale Margin"; Rec."NAV Sale Margin")
                        {
                            Caption = 'NAV Sale Margin';
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleMargin;
                        }
                        field("BI Sale Margin"; Rec."BI Sale Margin")
                        {
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleMargin;
                            Caption = 'BI Sale Margin';
                        }
                    }
                    group("Sale Average Gross Price")
                    {
                        Caption = 'Sale Average Gross Price';

                        field("NAV Sale Average Gross Price"; Rec."NAV Sale Average Gross Price")
                        {
                            Caption = 'NAV Sale Average Gross Price';
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleAvgGrossPrice;
                        }
                        field("BI Sale Average Gross Price"; Rec."BI Sale Average Gross Price")
                        {
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleAvgGrossPrice;
                            Caption = 'BI Sale Average Gross Price';
                        }
                    }
                    group("Sale Disc Amount Gross")
                    {
                        Caption = 'Sale Discount Amount Gross';

                        field("NAV Sale Disc Amount Gross"; Rec."NAV Sale Disc Amount Gross")
                        {
                            Caption = 'NAV Sale Disc Amount Gross';
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleDiscAmountGross;
                        }
                        field("BI Sale Disc Amount Gross"; Rec."BI Sale Disc Amount Gross")
                        {
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleDiscAmountGross;
                            Caption = 'BI Sale Disc Amount Gross';
                        }
                    }
                }
            }
            group(Purchase)
            {
                Caption = 'Goods receipt';

                fixed(Control5079211)
                {
                    ShowCaption = false;
                    group("Purchase Quantity (incl. Credit Memo)")
                    {
                        Caption = 'Purchase Quantity (incl. Credit Memo)';
                        field("NAV Purch Quantity Incl CrMemo"; Rec."NAV Purch Quantity Incl CrMemo")
                        {
                            Caption = 'NAV Purch Quantity Incl CrMemo';
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchQuantityInclCrMemo;
                        }
                        field("BI Purch Quantity Incl CrMemo"; Rec."BI Purch Quantity Incl CrMemo")
                        {
                            Caption = 'BI Purch Quantity Incl CrMemo';
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchQuantityInclCrMemo;
                        }
                    }
                    group("Value EP (incl. Return)")
                    {
                        Caption = 'Value EP (incl. Return)';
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
                    }
                    group("Value VK (incl. Return)")
                    {
                        Caption = 'Value VK (incl. Return)';
                        field("NAV Purch Gross Value Incl CrM"; Rec."NAV Purch Gross Value Incl CrM")
                        {
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchGrossValueInclCrMemo;
                            Caption = 'NAV Purch Gross Value Incl CrM';
                        }
                        field("BI Purch Gross Value Incl CrM"; Rec."BI Purch Gross Value Incl CrM")
                        {
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchGrossValueInclCrMemo;
                            Caption = 'BI Purch Gross Value Incl CrM';
                        }
                    }
                    group("Span (incl. Return)")
                    {
                        Caption = 'Span (incl. Return)';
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
                    }
                    group("Amount (incl. Rearrangement)")
                    {
                        Caption = 'Amount (incl. Rearrangement)';
                        field("NAV Purch Quantity Incl Trans"; Rec."NAV Purch Quantity Incl Trans")
                        {
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchQuantityInclTrans;
                            Caption = 'NAV Purch Quantity Incl Trans';
                        }
                        field("BI Purch Quantity Incl Trans"; Rec."BI Purch Quantity Incl Trans")
                        {
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchQuantityInclTrans;
                            Caption = 'BI Purch Quantity Incl Trans';
                        }
                    }
                    group("Value EP (incl. Rearrangement)")
                    {
                        Caption = 'Value EP (incl. Rearrangement)';
                        field("NAV Purch Cost Amt Incl Trans"; Rec."NAV Purch Cost Amt Incl Trans")
                        {
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchCostAmtInclTrans;
                            Caption = 'NAV Purch Cost Amt Incl Trans';
                        }
                        field("BI Purch Cost Amt Incl Trans"; Rec."BI Purch Cost Amt Incl Trans")
                        {
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchCostAmtInclTrans;
                            Caption = 'BI Purch Cost Amt Incl Trans';
                        }
                    }
                    group("Value VK (incl. Rearrangement)")
                    {
                        Caption = 'Value VK (incl. Rearrangement)';
                        field("NAV Purch Gross Value Incl Tra"; Rec."NAV Purch Gross Value Incl Tra")
                        {
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchGrossValueInclTrans;
                            Caption = 'NAV Purch Gross Value Incl Tra';
                        }
                        field("BI Purch Gross Value Incl Tra"; Rec."BI Purch Gross Value Incl Tra")
                        {
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchGrossValueInclTrans;
                            Caption = 'BI Purch Gross Value Incl Tra';
                        }
                    }
                    group("Span (incl. Rearrangement)")
                    {
                        Caption = 'Span (incl. Rearrangement)';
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
                    }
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

    var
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
        ErrorSaleGrossValue: Boolean;
        ErrorSaleMargin: Boolean;
        ErrorSaleQuantity: Boolean;

    local procedure SetStyle()
    begin
        ErrorSaleQuantity := Round(Rec."NAV Sale Quantity") <> Round(Rec."BI Sale Quantity");
        ErrorSaleCostAmount := Round(Rec."NAV Sale Cost Amount") <> Round(Rec."BI Sale Cost Amount");
        ErrorSaleGrossValue := Round(Rec."NAV Sale Gross Amount") <> Round(Rec."BI Sale Gross Amount");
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
    end;
}

