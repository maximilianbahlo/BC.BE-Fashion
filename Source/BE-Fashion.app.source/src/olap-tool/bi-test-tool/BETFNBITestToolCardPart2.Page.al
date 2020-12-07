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
                Caption = 'Bestand';
                fixed(Control5079201)
                {
                    ShowCaption = false;
                    group(Menge)
                    {
                        Caption = 'Menge';
                        field("NAV Inventory Quantity"; "NAV Inventory Quantity")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Inventory Quantity';
                            Style = Unfavorable;
                            StyleExpr = ErrorInvtQuantity_G;
                        }
                        field("BI Inventory Quantity"; "BI Inventory Quantity")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Inventory Quantity';
                            Style = Unfavorable;
                            StyleExpr = ErrorInvtQuantity_G;
                        }
                    }
                    group("Wert EP")
                    {
                        Caption = 'Wert EP';
                        field("NAV Inventory Cost Amount"; "NAV Inventory Cost Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Inventory Cost Amount';
                            Style = Unfavorable;
                            StyleExpr = ErrorInvtCostAmount_G;
                        }
                        field("BI Inventory Cost Amount"; "BI Inventory Cost Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Inventory Cost Amount';
                            Style = Unfavorable;
                            StyleExpr = ErrorInvtCostAmount_G;
                        }
                    }
                    group("Wert VK")
                    {
                        Caption = 'Wert VK';
                        field("NAV Inventory Gross Amount"; "NAV Inventory Gross Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Inventory Gross Value';
                            Style = Unfavorable;
                            StyleExpr = ErrorInvtGrossValue_G;
                        }
                        field("BI Inventory Gross Amount"; "BI Inventory Gross Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Inventory Gross Value';
                            Style = Unfavorable;
                            StyleExpr = ErrorInvtGrossValue_G;
                        }
                    }
                    group(Spanne)
                    {
                        Caption = 'Spanne';
                        field("NAV Inventory Margin Sale"; "NAV Inventory Margin Sale")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Inventory Margin Sale';
                            Style = Unfavorable;
                            StyleExpr = ErrorInvtMargin_G;
                        }
                        field("BI Inventory Margin Sale"; "BI Inventory Margin Sale")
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
                        Caption = 'Menge';
                        field("NAV Order Quantity"; "NAV Order Quantity")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Order Quantity';
                            Style = Unfavorable;
                            StyleExpr = ErrorOrderQuantity_G;
                        }
                        field("BI Order Quantity"; "BI Order Quantity")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Order Quantity';
                            Style = Unfavorable;
                            StyleExpr = ErrorOrderQuantity_G;
                        }
                    }
                    group(Control5079240)
                    {
                        Caption = 'Wert EP';
                        field("NAV Order Cost Amount"; "NAV Order Cost Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Order Cost Amount';
                            Style = Unfavorable;
                            StyleExpr = ErrorOrderCostAmount_G;
                        }
                        field("BI Order Cost Amount"; "BI Order Cost Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Order Cost Amount';
                            Style = Unfavorable;
                            StyleExpr = ErrorOrderCostAmount_G;
                        }
                    }
                    group(Control5079241)
                    {
                        Caption = 'Wert VK';
                        field("NAV Order Gross Amount"; "NAV Order Gross Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Order Gross Value';
                            Style = Unfavorable;
                            StyleExpr = ErrorOrderGrossValue_G;
                        }
                        field("BI Order Gross Amount"; "BI Order Gross Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Order Gross Value';
                            Style = Unfavorable;
                            StyleExpr = ErrorOrderGrossValue_G;
                        }
                    }
                    group(Control5079242)
                    {
                        Caption = 'Spanne';
                        field("NAV Order Margin Sale"; "NAV Order Margin Sale")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Order Margin Sale';
                            Style = Unfavorable;
                            StyleExpr = ErrorOrderMargin_G;
                        }
                        field("BI Order Margin Sale"; "BI Order Margin Sale")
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
                Caption = 'Kennzahlen';
                fixed(Control5079206)
                {
                    ShowCaption = false;
                    group("Summe Rabatt und Abschriften")
                    {
                        Caption = 'Summe Rabatt und Abschriften';
                        field("NAV Disc Amt Gross Incl Deduce"; "NAV Disc Amt Gross Incl Deduce")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Disc Amt Gross Incl Deduce';
                            Style = Unfavorable;
                            StyleExpr = ErrorDiscAmtGrossInclDeduce_G;
                        }
                        field("BI Disc Amt Gross Incl Deduce"; "BI Disc Amt Gross Incl Deduce")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Disc Amt Gross Incl Deduce';
                            Style = Unfavorable;
                            StyleExpr = ErrorDiscAmtGrossInclDeduce_G;
                        }
                    }
                    group("Abschriften % zu Verkauf Wert VK")
                    {
                        Caption = 'Abschriften % zu Verkauf Wert VK';
                        field("NAV Deducer Amt Expected Rate"; "NAV Deducer Amt Expected Rate")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Deducer Amt Expected Rate';
                            Style = Unfavorable;
                            StyleExpr = ErrorDeducerAmtExpectedRate_G;
                        }
                        field("BI Deducer Amt Expected Rate"; "BI Deducer Amt Expected Rate")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Deducer Amt Expected Rate';
                            Style = Unfavorable;
                            StyleExpr = ErrorDeducerAmtExpectedRate_G;
                        }
                    }
                    group("Rabatt % zu Verkauf Wert VK")
                    {
                        Caption = 'Rabatt % zu Verkauf Wert VK';
                        field("NAV Disc Amt Gross Rate"; "NAV Disc Amt Gross Rate")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Disc Amt Gross Rate';
                            Style = Unfavorable;
                            StyleExpr = ErrorDiscAmtGrossRate_G;
                        }
                        field("BI Disc Amt Gross Rate"; "BI Disc Amt Gross Rate")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Disc Amt Gross Rate';
                            Style = Unfavorable;
                            StyleExpr = ErrorDiscAmtGrossRate_G;
                        }
                    }
                    group(Rohertrag)
                    {
                        Caption = 'Rohertrag';
                        field("NAV Sale Gross Profit"; "NAV Sale Gross Profit")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Gross Profit';
                            Style = Unfavorable;
                            StyleExpr = ErrorGrossProfit_G;
                        }
                        field("BI Sale Gross Profit"; "BI Sale Gross Profit")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Gross Profit';
                            Style = Unfavorable;
                            StyleExpr = ErrorGrossProfit_G;
                        }
                    }
                    group(AVQ)
                    {
                        Caption = 'AVQ';
                        field("NAV Sale Rate Cost Amount"; "NAV Sale Rate Cost Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Gross Profit Rate';
                        }
                        field("BI Sale Rate Cost Amount"; "BI Sale Rate Cost Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Gross Profit Rate';
                        }
                    }
                    group(LUG)
                    {
                        Caption = 'LUG';
                        field("NAV LUG"; "NAV LUG")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV LUG';
                        }
                        field("BI LUG"; "BI LUG")
                        {
                            ApplicationArea = All;
                            Caption = 'BI LUG';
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
    end;
}

