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
                Caption = 'Verkauf';
                //The GridLayout property is only supported on controls of type Grid
                //GridLayout = Columns;
                fixed(Control5079254)
                {
                    //The GridLayout property is only supported on controls of type Grid
                    //GridLayout = Columns;
                    ShowCaption = false;
                    group("NAV Sale")
                    {
                        Caption = 'Menge';
                        field("NAV Sale Quantity"; "NAV Sale Quantity")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Sale Quantity';
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleQuantity_G;
                        }
                        field("BI Sale Quantity"; "BI Sale Quantity")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Sale Quantity';
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleQuantity_G;
                        }
                    }
                    group("Wert EP")
                    {
                        Caption = 'Wert EP';
                        field("NAV Sale Cost Amount"; "NAV Sale Cost Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Sale Cost Amount';
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleCostAmount_G;
                        }
                        field("BI Sale Cost Amount"; "BI Sale Cost Amount")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleCostAmount_G;
                        }
                    }
                    group("Wert VK")
                    {
                        Caption = 'Wert VK';
                        field("NAV Sale Gross Amount"; "NAV Sale Gross Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Sale Gross Value';
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleGrossValue_G;
                        }
                        field("BI Sale Gross Amount"; "BI Sale Gross Amount")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleGrossValue_G;
                        }
                    }
                    group(Spanne)
                    {
                        Caption = 'Spanne';
                        field("NAV Sale Margin"; "NAV Sale Margin")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Sale Margin';
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleMargin_G;
                        }
                        field("BI Sale Margin"; "BI Sale Margin")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleMargin_G;
                        }
                    }
                    group(DVK)
                    {
                        Caption = 'DVK';
                        field("NAV Sale Average Gross Price"; "NAV Sale Average Gross Price")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Sale Average Gross Price';
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleAvgGrossPrice_G;
                        }
                        field("BI Sale Average Gross Price"; "BI Sale Average Gross Price")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleAvgGrossPrice_G;
                        }
                    }
                    group(Rabatt)
                    {
                        Caption = 'Rabatt';
                        field("NAV Sale Disc Amount Gross"; "NAV Sale Disc Amount Gross")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Sale Disc Amount Gross';
                            Style = Unfavorable;
                            StyleExpr = ErrorSaleDiscAmountGross_G;
                        }
                        field("BI Sale Disc Amount Gross"; "BI Sale Disc Amount Gross")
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
                Caption = 'Wareneingang';
                fixed(Control5079211)
                {
                    ShowCaption = false;
                    group("Menge (inkl. Rückgabe)")
                    {
                        Caption = 'Menge (inkl. Rückgabe)';
                        field("NAV Purch Quantity Incl CrMemo"; "NAV Purch Quantity Incl CrMemo")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Purch Quantity Incl CrMemo';
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchQuantityInclCrMemo_G;
                        }
                        field("BI Purch Quantity Incl CrMemo"; "BI Purch Quantity Incl CrMemo")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Purch Quantity Incl CrMemo';
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchQuantityInclCrMemo_G;
                        }
                    }
                    group("Wert EP (inkl. Rückgabe)")
                    {
                        Caption = 'Wert EP (inkl. Rückgabe)';
                        field("NAV Purch Cost Amt Incl CrMemo"; "NAV Purch Cost Amt Incl CrMemo")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchCostAmtInclCrMemo_G;
                        }
                        field("BI Purch Cost Amt Incl CrMemo"; "BI Purch Cost Amt Incl CrMemo")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchCostAmtInclCrMemo_G;
                        }
                    }
                    group("Wert VK (inkl. Rückgabe)")
                    {
                        Caption = 'Wert VK (inkl. Rückgabe)';
                        field("NAV Purch Gross Value Incl CrM"; "NAV Purch Gross Value Incl CrM")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchGrossValueInclCrMemo_G;
                        }
                        field("BI Purch Gross Value Incl CrM"; "BI Purch Gross Value Incl CrM")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchGrossValueInclCrMemo_G;
                        }
                    }
                    group("Spanne (inkl. Rückgabe)")
                    {
                        Caption = 'Spanne (inkl. Rückgabe)';
                        field("NAV Purch Margin Sale Incl CrM"; "NAV Purch Margin Sale Incl CrM")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchMarginInclCrMemo_G;
                        }
                        field("BI Purch Margin Sale Incl CrM"; "BI Purch Margin Sale Incl CrM")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchMarginInclCrMemo_G;
                        }
                    }
                    group("Menge (inkl. Umlagerung)")
                    {
                        Caption = 'Menge (inkl. Umlagerung)';
                        field("NAV Purch Quantity Incl Trans"; "NAV Purch Quantity Incl Trans")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchQuantityInclTrans_G;
                        }
                        field("BI Purch Quantity Incl Trans"; "BI Purch Quantity Incl Trans")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchQuantityInclTrans_G;
                        }
                    }
                    group("Wert EP (inkl. Umlagerung)")
                    {
                        Caption = 'Wert EP (inkl. Umlagerung)';
                        field("NAV Purch Cost Amt Incl Trans"; "NAV Purch Cost Amt Incl Trans")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchCostAmtInclTrans_G;
                        }
                        field("BI Purch Cost Amt Incl Trans"; "BI Purch Cost Amt Incl Trans")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchCostAmtInclTrans_G;
                        }
                    }
                    group("Wert VK (inkl. Umlagerung)")
                    {
                        Caption = 'Wert VK (inkl. Umlagerung)';
                        field("NAV Purch Gross Value Incl Tra"; "NAV Purch Gross Value Incl Tra")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchGrossValueInclTrans_G;
                        }
                        field("BI Purch Gross Value Incl Tra"; "BI Purch Gross Value Incl Tra")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchGrossValueInclTrans_G;
                        }
                    }
                    group("Spanne (inkl. Umlagerung)")
                    {
                        Caption = 'Spanne (inkl. Umlagerung)';
                        field("NAV Purch Margin Sale Incl Tra"; "NAV Purch Margin Sale Incl Tra")
                        {
                            ApplicationArea = All;
                            Style = Unfavorable;
                            StyleExpr = ErrorPurchMarginInclTrans_G;
                        }
                        field("BI Purch Margin Sale Incl Tra"; "BI Purch Margin Sale Incl Tra")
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
    end;
}

