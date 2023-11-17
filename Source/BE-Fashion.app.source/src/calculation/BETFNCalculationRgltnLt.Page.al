/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
page 5079396 "BET FN Calculation Rgltn Lt"
{
    ApplicationArea = All;
    Caption = 'Calculation Regulations';
    CardPageId = "BET FN Calculation Regulation";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Calculation Regulation";
    UsageCategory = Lists;
    ObsoleteState = Pending;
    ObsoleteReason = '#27509 Pending removal - will be removed in future updates';
    ObsoleteTag = '22.5';

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Calculation Code"; Rec."Calculation Code")
                {
                    ToolTip = 'Specifies the Calculation Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Calculation Type"; Rec."Calculation Type")
                {
                    ToolTip = 'Specifies the Calculation Type.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ToolTip = 'Specifies the Currency Code.';
                }
                field("Creating Date"; Rec."Creating Date")
                {
                    ToolTip = 'Specifies the Creating Date.';
                }
                field("Currency Exchange Rate"; Rec."Currency Exchange Rate")
                {
                    ToolTip = 'Specifies the Currency Exchange Rate.';
                }
                field("Trader %"; Rec."Trader %")
                {
                    ToolTip = 'Specifies the Trader %.';
                }
                field("Insurance %"; Rec."Insurance %")
                {
                    ToolTip = 'Specifies the Insurance %.';
                }
                field("Foreign Transport %"; Rec."Foreign Transport %")
                {
                    ToolTip = 'Specifies the Foreign Transport %.';
                }
                field("Duty %"; Rec."Duty %")
                {
                    ToolTip = 'Specifies the Duty %.';
                }
                field("Quota (LCY)"; Rec."Quota (LCY)")
                {
                    ToolTip = 'Specifies the Quota (LCY).';
                }
                field("National Transport %"; Rec."National Transport %")
                {
                    ToolTip = 'Specifies the National Transport %.';
                }
                field("Finishing (LCY)"; Rec."Finishing (LCY)")
                {
                    ToolTip = 'Specifies the Finishing (LCY).';
                }
                field("Other Costs %"; Rec."Other Costs %")
                {
                    ToolTip = 'Specifies the Other Costs %.';
                }
                field("Other Costs Description"; Rec."Other Costs Description")
                {
                    ToolTip = 'Specifies the Other Costs Description.';
                }
                field("Plan Profit Wholesalel %"; Rec."Plan Profit Wholesalel %")
                {
                    ToolTip = 'Specifies the Plan Profit Wholesalel %.';
                }
                field("Plan Surcharge Retail %"; Rec."Plan Surcharge Retail %")
                {
                    ToolTip = 'Specifies the Plan Surcharge Retail %.';
                }
                field("Plan Profit Tetail DIS %>"; Rec."Plan Profit Tetail DIS %>")
                {
                    ToolTip = 'Specifies the Plan Profit Tetail DIS %>.';
                }
                field("Plan Surcharge Retail DIS %"; Rec."Plan Surcharge Retail DIS %")
                {
                    ToolTip = 'Specifies the Plan Surcharge Retail DIS %.';
                }
                field("Control Profit DIS %"; Rec."Control Profit DIS %")
                {
                    ToolTip = 'Specifies the Control Profit DIS %.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

