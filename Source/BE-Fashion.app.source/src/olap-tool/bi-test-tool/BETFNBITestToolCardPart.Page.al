#if ONPREM
/// <summary>
/// [bi-test-tool]
/// Modules: 
/// </summary>
page 5407617 "BET FN BI Test Tool CardPart"
{
    Caption = 'Comparison Sales and Purchase';
    PageType = CardPart;
    SourceTable = "BET FN BI Test Tool Results";

    layout
    {
        area(content)
        {
            group(Sale)
            {
                Caption = 'Sales';
                //The GridLayout property is only supported on controls of type Grid
                //GridLayout = Columns;
                fixed(Control5079254)
                {
                    //The GridLayout property is only supported on controls of type Grid
                    //GridLayout = Columns;
                    ShowCaption = false;
                    group("NAV Sale")
                    {
                        Caption = 'Quantity';
                        field("NAV Sale Quantity"; Rec."NAV Sale Quantity")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Sale Quantity';
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleQuantity_G;
                        }
                        field("BI Sale Quantity"; Rec."BI Sale Quantity")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Sale Quantity';
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleQuantity_G;
                        }
                    }
                    group("Wert EP")
                    {
                        Caption = 'Sales Cost';
                        field("NAV Sale Cost Amount"; Rec."NAV Sale Cost Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Sale Cost Amount';
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleCostAmount_G;
                        }
                        field("BI Sale Cost Amount"; Rec."BI Sale Cost Amount")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleCostAmount_G;
                        }
                    }
                    group("Wert VK")
                    {
                        Caption = 'Sales Amount';
                        field("NAV Sale Gross Amount"; Rec."NAV Sale Gross Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Sale Gross Value';
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleGrossValue_G;
                        }
                        field("BI Sale Gross Amount"; Rec."BI Sale Gross Amount")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleGrossValue_G;
                        }
                    }
                    group(Spanne)
                    {
                        Caption = 'Margin';
                        field("NAV Sale Margin"; Rec."NAV Sale Margin")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Sale Margin';
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleMargin_G;
                        }
                        field("BI Sale Margin"; Rec."BI Sale Margin")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleMargin_G;
                        }
                    }
                    group(DVK)
                    {
                        Caption = 'Average';
                        field("NAV Sale Average Gross Price"; Rec."NAV Sale Average Gross Price")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Sale Average Gross Price';
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleAvgGrossPrice_G;
                        }
                        field("BI Sale Average Gross Price"; Rec."BI Sale Average Gross Price")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleAvgGrossPrice_G;
                        }
                    }
                    group(Rabatt)
                    {
                        Caption = 'Discount';
                        field("NAV Sale Disc Amount Gross"; Rec."NAV Sale Disc Amount Gross")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Sale Disc Amount Gross';
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleDiscAmountGross_G;
                        }
                        field("BI Sale Disc Amount Gross"; Rec."BI Sale Disc Amount Gross")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleDiscAmountGross_G;
                        }
                    }
                }
            }
            group(Purchase)
            {
                Caption = 'Whse. Receipt';
                fixed(Control5079211)
                {
                    ShowCaption = false;
                    group("Menge (inkl. Rückgabe)")
                    {
                        Caption = 'Quantity (incl. Return)';
                        field("NAV Purch Quantity Incl CrMemo"; Rec."NAV Purch Quantity Incl CrMemo")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Purch Quantity Incl CrMemo';
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchQuantityInclCrMemo_G;
                        }
                        field("BI Purch Quantity Incl CrMemo"; Rec."BI Purch Quantity Incl CrMemo")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Purch Quantity Incl CrMemo';
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchQuantityInclCrMemo_G;
                        }
                    }
                    group("Wert EP (inkl. Rückgabe)")
                    {
                        Caption = 'Purchase Cost (incl. Return)';
                        field("NAV Purch Cost Amt Incl CrMemo"; Rec."NAV Purch Cost Amt Incl CrMemo")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchCostAmtInclCrMemo_G;
                        }
                        field("BI Purch Cost Amt Incl CrMemo"; Rec."BI Purch Cost Amt Incl CrMemo")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchCostAmtInclCrMemo_G;
                        }
                    }
                    group("Wert VK (inkl. Rückgabe)")
                    {
                        Caption = 'Purchase Amount (incl. Return)';
                        field("NAV Purch Gross Value Incl CrM"; Rec."NAV Purch Gross Value Incl CrM")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchGrossValueInclCrMemo_G;
                        }
                        field("BI Purch Gross Value Incl CrM"; Rec."BI Purch Gross Value Incl CrM")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchGrossValueInclCrMemo_G;
                        }
                    }
                    group("Spanne (inkl. Rückgabe)")
                    {
                        Caption = 'Margin (incl. Return)';
                        field("NAV Purch Margin Sale Incl CrM"; Rec."NAV Purch Margin Sale Incl CrM")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchMarginInclCrMemo_G;
                        }
                        field("BI Purch Margin Sale Incl CrM"; Rec."BI Purch Margin Sale Incl CrM")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchMarginInclCrMemo_G;
                        }
                    }
                    group("Menge (inkl. Umlagerung)")
                    {
                        Caption = 'Quantity (incl. Transfer)';
                        field("NAV Purch Quantity Incl Trans"; Rec."NAV Purch Quantity Incl Trans")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchQuantityInclTrans_G;
                        }
                        field("BI Purch Quantity Incl Trans"; Rec."BI Purch Quantity Incl Trans")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchQuantityInclTrans_G;
                        }
                    }
                    group("Wert EP (inkl. Umlagerung)")
                    {
                        Caption = 'Purchase Cost (incl. Transfer)';
                        field("NAV Purch Cost Amt Incl Trans"; Rec."NAV Purch Cost Amt Incl Trans")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchCostAmtInclTrans_G;
                        }
                        field("BI Purch Cost Amt Incl Trans"; Rec."BI Purch Cost Amt Incl Trans")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchCostAmtInclTrans_G;
                        }
                    }
                    group("Wert VK (inkl. Umlagerung)")
                    {
                        Caption = 'Purchase Amount (incl. Transfer)';
                        field("NAV Purch Gross Value Incl Tra"; Rec."NAV Purch Gross Value Incl Tra")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchGrossValueInclTrans_G;
                        }
                        field("BI Purch Gross Value Incl Tra"; Rec."BI Purch Gross Value Incl Tra")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchGrossValueInclTrans_G;
                        }
                    }
                    group("Spanne (inkl. Umlagerung)")
                    {
                        Caption = 'Margin (incl. Transfer)';
                        field("NAV Purch Margin Sale Incl Tra"; Rec."NAV Purch Margin Sale Incl Tra")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchMarginInclTrans_G;
                        }
                        field("BI Purch Margin Sale Incl Tra"; Rec."BI Purch Margin Sale Incl Tra")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchMarginInclTrans_G;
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
    end;
}
#endif
