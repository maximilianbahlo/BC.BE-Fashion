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
            group(Inventory)
            {
                Caption = 'Inventory';
                fixed(Control5079201)
                {
                    ShowCaption = false;
                    group(Amount)
                    {
                        Caption = 'Amount';
                        field("NAV Inventory Quantity"; Rec."NAV Inventory Quantity")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Inventory Quantity';
                            Style = Unfavorable;
                            StyleExpr = ErrorInvtQuantity;
                            ToolTip = 'Specifies the value of the NAV Inventory Quantity field.';
                        }
                        field("BI Inventory Quantity"; Rec."BI Inventory Quantity")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Inventory Quantity';
                            Style = Unfavorable;
                            StyleExpr = ErrorInvtQuantity;
                            ToolTip = 'Specifies the value of the BI Inventory Quantity field.';
                        }
                    }
                    group("Value EP")
                    {
                        Caption = 'Value EP';
                        field("NAV Inventory Cost Amount"; Rec."NAV Inventory Cost Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Inventory Cost Amount';
                            Style = Unfavorable;
                            StyleExpr = ErrorInvtCostAmount;
                            ToolTip = 'Specifies the value of the NAV Inventory Cost Amount field.';
                        }
                        field("BI Inventory Cost Amount"; Rec."BI Inventory Cost Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Inventory Cost Amount';
                            Style = Unfavorable;
                            StyleExpr = ErrorInvtCostAmount;
                            ToolTip = 'Specifies the value of the BI Inventory Cost Amount field.';
                        }
                    }
                    group("Value VK")
                    {
                        Caption = 'Value VK';
                        field("NAV Inventory Gross Amount"; Rec."NAV Inventory Gross Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Inventory Gross Value';
                            Style = Unfavorable;
                            StyleExpr = ErrorInvtGrossValue;
                            ToolTip = 'Specifies the value of the NAV Inventory Gross Value field.';
                        }
                        field("BI Inventory Gross Amount"; Rec."BI Inventory Gross Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Inventory Gross Value';
                            Style = Unfavorable;
                            StyleExpr = ErrorInvtGrossValue;
                            ToolTip = 'Specifies the value of the BI Inventory Gross Value field.';
                        }
                    }
                    group(Span)
                    {
                        Caption = 'Span';
                        field("NAV Inventory Margin Sale"; Rec."NAV Inventory Margin Sale")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Inventory Margin Sale';
                            Style = Unfavorable;
                            StyleExpr = ErrorInvtMargin;
                            ToolTip = 'Specifies the value of the NAV Inventory Margin Sale field.';
                        }
                        field("BI Inventory Margin Sale"; Rec."BI Inventory Margin Sale")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Inventory Margin Sale';
                            Style = Unfavorable;
                            StyleExpr = ErrorInvtMargin;
                            ToolTip = 'Specifies the value of the BI Inventory Margin Sale field.';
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
                        Caption = 'Amount';
                        field("NAV Order Quantity"; Rec."NAV Order Quantity")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Order Quantity';
                            Style = Unfavorable;
                            StyleExpr = ErrorOrderQuantity;
                            ToolTip = 'Specifies the value of the NAV Order Quantity field.';
                        }
                        field("BI Order Quantity"; Rec."BI Order Quantity")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Order Quantity';
                            Style = Unfavorable;
                            StyleExpr = ErrorOrderQuantity;
                            ToolTip = 'Specifies the value of the BI Order Quantity field.';
                        }
                    }
                    group(Control5079240)
                    {
                        Caption = 'Value EP';
                        field("NAV Order Cost Amount"; Rec."NAV Order Cost Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Order Cost Amount';
                            Style = Unfavorable;
                            StyleExpr = ErrorOrderCostAmount;
                            ToolTip = 'Specifies the value of the NAV Order Cost Amount field.';
                        }
                        field("BI Order Cost Amount"; Rec."BI Order Cost Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Order Cost Amount';
                            Style = Unfavorable;
                            StyleExpr = ErrorOrderCostAmount;
                            ToolTip = 'Specifies the value of the BI Order Cost Amount field.';
                        }
                    }
                    group(Control5079241)
                    {
                        Caption = 'Value VK';
                        field("NAV Order Gross Amount"; Rec."NAV Order Gross Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Order Gross Value';
                            Style = Unfavorable;
                            StyleExpr = ErrorOrderGrossValue;
                            ToolTip = 'Specifies the value of the NAV Order Gross Value field.';
                        }
                        field("BI Order Gross Amount"; Rec."BI Order Gross Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Order Gross Value';
                            Style = Unfavorable;
                            StyleExpr = ErrorOrderGrossValue;
                            ToolTip = 'Specifies the value of the BI Order Gross Value field.';
                        }
                    }
                    group(Control5079242)
                    {
                        Caption = 'Span';
                        field("NAV Order Margin Sale"; Rec."NAV Order Margin Sale")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Order Margin Sale';
                            Style = Unfavorable;
                            StyleExpr = ErrorOrderMargin;
                            ToolTip = 'Specifies the value of the NAV Order Margin Sale field.';
                        }
                        field("BI Order Margin Sale"; Rec."BI Order Margin Sale")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Order Margin Sale';
                            Style = Unfavorable;
                            StyleExpr = ErrorOrderMargin;
                            ToolTip = 'Specifies the value of the BI Order Margin Sale field.';
                        }
                    }
                }
            }
            group("Key Figures")
            {
                Caption = 'Key Figures';
                fixed(Control5079206)
                {
                    ShowCaption = false;
                    group("Sum Discounts und Copies")
                    {
                        Caption = 'Sum Discounts und Copies';
                        field("NAV Disc Amt Gross Incl Deduce"; Rec."NAV Disc Amt Gross Incl Deduce")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Disc Amt Gross Incl Deduce';
                            Style = Unfavorable;
                            StyleExpr = ErrorDiscAmtGrossInclDeduce;
                            ToolTip = 'Specifies the value of the NAV Disc Amt Gross Incl Deduce field.';
                        }
                        field("BI Disc Amt Gross Incl Deduce"; Rec."BI Disc Amt Gross Incl Deduce")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Disc Amt Gross Incl Deduce';
                            Style = Unfavorable;
                            StyleExpr = ErrorDiscAmtGrossInclDeduce;
                            ToolTip = 'Specifies the value of the BI Disc Amt Gross Incl Deduce field.';
                        }
                    }
                    group("Copies % to Sale Value VK")
                    {
                        Caption = 'Copies % to Sale Value VK';
                        field("NAV Deducer Amt Expected Rate"; Rec."NAV Deducer Amt Expected Rate")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Deducer Amt Expected Rate';
                            Style = Unfavorable;
                            StyleExpr = ErrorDeducerAmtExpectedRate;
                            ToolTip = 'Specifies the value of the NAV Deducer Amt Expected Rate field.';
                        }
                        field("BI Deducer Amt Expected Rate"; Rec."BI Deducer Amt Expected Rate")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Deducer Amt Expected Rate';
                            Style = Unfavorable;
                            StyleExpr = ErrorDeducerAmtExpectedRate;
                            ToolTip = 'Specifies the value of the BI Deducer Amt Expected Rate field.';
                        }
                    }
                    group("Discount % to Sale Value VK")
                    {
                        Caption = 'Discount % to Sale Value VK';
                        field("NAV Disc Amt Gross Rate"; Rec."NAV Disc Amt Gross Rate")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Disc Amt Gross Rate';
                            Style = Unfavorable;
                            StyleExpr = ErrorDiscAmtGrossRate;
                            ToolTip = 'Specifies the value of the NAV Disc Amt Gross Rate field.';
                        }
                        field("BI Disc Amt Gross Rate"; Rec."BI Disc Amt Gross Rate")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Disc Amt Gross Rate';
                            Style = Unfavorable;
                            StyleExpr = ErrorDiscAmtGrossRate;
                            ToolTip = 'Specifies the value of the BI Disc Amt Gross Rate field.';
                        }
                    }
                    group("Gross Profit")
                    {
                        Caption = 'Gross Profit';
                        field("NAV Sale Gross Profit"; Rec."NAV Sale Gross Profit")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Gross Profit';
                            Style = Unfavorable;
                            StyleExpr = ErrorGrossProfit;
                            ToolTip = 'Specifies the value of the NAV Gross Profit field.';
                        }
                        field("BI Sale Gross Profit"; Rec."BI Sale Gross Profit")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Gross Profit';
                            Style = Unfavorable;
                            StyleExpr = ErrorGrossProfit;
                            ToolTip = 'Specifies the value of the BI Gross Profit field.';
                        }
                    }
                    group(AVQ)
                    {
                        Caption = 'AVQ';
                        field("NAV Sale Rate Cost Amount"; Rec."NAV Sale Rate Cost Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV Gross Profit Rate';
                            ToolTip = 'Specifies the value of the NAV Gross Profit Rate field.';
                        }
                        field("BI Sale Rate Cost Amount"; Rec."BI Sale Rate Cost Amount")
                        {
                            ApplicationArea = All;
                            Caption = 'BI Gross Profit Rate';
                            ToolTip = 'Specifies the value of the BI Gross Profit Rate field.';
                        }
                    }
                    group(LUG)
                    {
                        Caption = 'LUG';
                        field("NAV LUG"; Rec."NAV LUG")
                        {
                            ApplicationArea = All;
                            Caption = 'NAV LUG';
                            ToolTip = 'Specifies the value of the NAV LUG field.';
                        }
                        field("BI LUG"; Rec."BI LUG")
                        {
                            ApplicationArea = All;
                            Caption = 'BI LUG';
                            ToolTip = 'Specifies the value of the BI LUG field.';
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
        ErrorInvtQuantity: Boolean;
        ErrorInvtCostAmount: Boolean;
        ErrorInvtGrossValue: Boolean;
        ErrorInvtMargin: Boolean;
        ErrorOrderQuantity: Boolean;
        ErrorOrderCostAmount: Boolean;
        ErrorOrderGrossValue: Boolean;
        ErrorOrderMargin: Boolean;
        ErrorDiscAmtGrossInclDeduce: Boolean;
        ErrorDeducerAmtExpectedRate: Boolean;
        ErrorDiscAmtGrossRate: Boolean;
        ErrorGrossProfit: Boolean;

    local procedure SetStyle()
    begin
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
    end;
}

