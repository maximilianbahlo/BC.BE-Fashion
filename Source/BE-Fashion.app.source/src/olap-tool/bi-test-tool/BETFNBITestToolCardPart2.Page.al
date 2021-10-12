#if ONPREM
/// <summary>
/// [bi-test-tool]
/// Modules: 
/// </summary>
page 5407616 "BET FN BI Test Tool CardPart 2"
{
    Caption = 'Comparison Inventory, Order and Key Figures';
    PageType = CardPart;
    SourceTable = "BET FN BI Test Tool Results";

    layout
    {
        area(content)
        {
            group(Bestand)
            {
                Caption = 'Inventory';
                fixed(Control5079201)
                {
                    ShowCaption = false;
                    group(Menge)
                    {
                        Caption = 'Quantity';
                        field("NAV Inventory Quantity"; Rec."NAV Inventory Quantity")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Inventory Quantity';
                            Style = Unfavorable;
                            StyleExpr = ErrorInvtQuantity_G;
                        }
                        field("BI Inventory Quantity"; Rec."BI Inventory Quantity")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Inventory Quantity';
                            Style = Unfavorable;
                            StyleExpr = ErrorInvtQuantity_G;
                        }
                    }
                    group("Wert EP")
                    {
                        Caption = 'Cost Amount';
                        field("NAV Inventory Cost Amount"; Rec."NAV Inventory Cost Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Inventory Cost Amount';
                            Style = Unfavorable;
                            StyleExpr = ErrorInvtCostAmount_G;
                        }
                        field("BI Inventory Cost Amount"; Rec."BI Inventory Cost Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Inventory Cost Amount';
                            Style = Unfavorable;
                            StyleExpr = ErrorInvtCostAmount_G;
                        }
                    }
                    group("Wert VK")
                    {
                        Caption = 'Gross Amount';
                        field("NAV Inventory Gross Amount"; Rec."NAV Inventory Gross Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Inventory Gross Value';
                            Style = Unfavorable;
                            StyleExpr = ErrorInvtGrossValue_G;
                        }
                        field("BI Inventory Gross Amount"; Rec."BI Inventory Gross Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Inventory Gross Value';
                            Style = Unfavorable;
                            StyleExpr = ErrorInvtGrossValue_G;
                        }
                    }
                    group(Spanne)
                    {
                        Caption = 'Margin';
                        field("NAV Inventory Margin Sale"; Rec."NAV Inventory Margin Sale")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Inventory Margin Sale';
                            Style = Unfavorable;
                            StyleExpr = ErrorInvtMargin_G;
                        }
                        field("BI Inventory Margin Sale"; Rec."BI Inventory Margin Sale")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Inventory Margin Sale';
                            Style = Unfavorable;
                            StyleExpr = ErrorInvtMargin_G;
                        }
                    }
                }
            }
            group("Order")
            {
                Caption = 'Order';
                fixed(Control5079211)
                {
                    ShowCaption = false;
                    group(Control5079237)
                    {
                        Caption = 'Quantity';
                        field("NAV Order Quantity"; Rec."NAV Order Quantity")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Order Quantity';
                            Style = Unfavorable;
                            StyleExpr = ErrorOrderQuantity_G;
                        }
                        field("BI Order Quantity"; Rec."BI Order Quantity")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Order Quantity';
                            Style = Unfavorable;
                            StyleExpr = ErrorOrderQuantity_G;
                        }
                    }
                    group(Control5079240)
                    {
                        Caption = 'Cost Amount';
                        field("NAV Order Cost Amount"; Rec."NAV Order Cost Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Order Cost Amount';
                            Style = Unfavorable;
                            StyleExpr = ErrorOrderCostAmount_G;
                        }
                        field("BI Order Cost Amount"; Rec."BI Order Cost Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Order Cost Amount';
                            Style = Unfavorable;
                            StyleExpr = ErrorOrderCostAmount_G;
                        }
                    }
                    group(Control5079241)
                    {
                        Caption = 'Gross Amount';
                        field("NAV Order Gross Amount"; Rec."NAV Order Gross Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Order Gross Value';
                            Style = Unfavorable;
                            StyleExpr = ErrorOrderGrossValue_G;
                        }
                        field("BI Order Gross Amount"; Rec."BI Order Gross Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Order Gross Value';
                            Style = Unfavorable;
                            StyleExpr = ErrorOrderGrossValue_G;
                        }
                    }
                    group(Control5079242)
                    {
                        Caption = 'Margin';
                        field("NAV Order Margin Sale"; Rec."NAV Order Margin Sale")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Order Margin Sale';
                            Style = Unfavorable;
                            StyleExpr = ErrorOrderMargin_G;
                        }
                        field("BI Order Margin Sale"; Rec."BI Order Margin Sale")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Order Margin Sale';
                            Style = Unfavorable;
                            StyleExpr = ErrorOrderMargin_G;
                        }
                    }
                }
            }
            group(Kennzahlen)
            {
                Caption = 'Key Figures';
                fixed(Control5079206)
                {
                    ShowCaption = false;
                    group("Summe Rabatt und Abschriften")
                    {
                        Caption = 'Sum Discount and Deductions';
                        field("NAV Disc Amt Gross Incl Deduce"; Rec."NAV Disc Amt Gross Incl Deduce")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Disc Amt Gross Incl Deduce';
                            Style = Unfavorable;
                            StyleExpr = ErrorDiscAmtGrossInclDeduce_G;
                        }
                        field("BI Disc Amt Gross Incl Deduce"; Rec."BI Disc Amt Gross Incl Deduce")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Disc Amt Gross Incl Deduce';
                            Style = Unfavorable;
                            StyleExpr = ErrorDiscAmtGrossInclDeduce_G;
                        }
                    }
                    group("Abschriften % zu Verkauf Wert VK")
                    {
                        Caption = 'Deduction % for Sales Amount';
                        field("NAV Deducer Amt Expected Rate"; Rec."NAV Deducer Amt Expected Rate")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Deducer Amt Expected Rate';
                            Style = Unfavorable;
                            StyleExpr = ErrorDeducerAmtExpectedRate_G;
                        }
                        field("BI Deducer Amt Expected Rate"; Rec."BI Deducer Amt Expected Rate")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Deducer Amt Expected Rate';
                            Style = Unfavorable;
                            StyleExpr = ErrorDeducerAmtExpectedRate_G;
                        }
                    }
                    group("Rabatt % zu Verkauf Wert VK")
                    {
                        Caption = 'Discount % for Sales Amount';
                        field("NAV Disc Amt Gross Rate"; Rec."NAV Disc Amt Gross Rate")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Discount Amount Gross Rate';
                            Style = Unfavorable;
                            StyleExpr = ErrorDiscAmtGrossRate_G;
                            ToolTip = 'Specifies the NAV Discount Amount Gross Rate.';
                        }
                        field("BI Disc Amt Gross Rate"; Rec."BI Disc Amt Gross Rate")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Discount Amount Gross Rate';
                            ToolTip = 'Specifies the BI Discount Amount Gross Rate.';
                            Style = Unfavorable;
                            StyleExpr = ErrorDiscAmtGrossRate_G;
                        }
                    }
                    group(Rohertrag)
                    {
                        Caption = 'Gross Profit';
                        field("NAV Sale Gross Profit"; Rec."NAV Sale Gross Profit")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Gross Profit';
                            ToolTip = 'Specifies the NAV Gross Profit.';
                            Style = Unfavorable;
                            StyleExpr = ErrorGrossProfit_G;
                        }
                        field("BI Sale Gross Profit"; Rec."BI Sale Gross Profit")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Gross Profit';
                            ToolTip = 'Specifies the BI Gross Profit.';
                            Style = Unfavorable;
                            StyleExpr = ErrorGrossProfit_G;
                        }
                    }
                    group(AVQ)
                    {
                        Caption = 'AVQ';
                        field("NAV Sale Rate Cost Amount"; Rec."NAV Sale Rate Cost Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Gross Profit Rate';
                            ToolTip = 'Specifies the NAV Gross Profit Rate.';
                        }
                        field("BI Sale Rate Cost Amount"; Rec."BI Sale Rate Cost Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Gross Profit Rate';
                            ToolTip = 'Specifies the BI Gross Profit Rate.';
                        }
                    }
                    group(LUG)
                    {
                        Caption = 'LUG';
                        field("NAV LUG"; Rec."NAV LUG")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV LUG';
                            ToolTip = 'Specifies the NAV LUG.';
                        }
                        field("BI LUG"; Rec."BI LUG")
                        {
                            ApplicationArea = All;
                            Caption = 'BI LUG';
                            ToolTip = 'Specifies the BI LUG.';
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

    local procedure SetStyle()
    begin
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
    end;
}
#endif
