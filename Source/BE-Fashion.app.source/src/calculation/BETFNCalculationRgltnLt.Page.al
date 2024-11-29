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
                }
                field(Description; Rec.Description)
                {
                }
                field("Calculation Type"; Rec."Calculation Type")
                {
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field("Creating Date"; Rec."Creating Date")
                {
                }
                field("Currency Exchange Rate"; Rec."Currency Exchange Rate")
                {
                }
                field("Trader %"; Rec."Trader %")
                {
                }
                field("Insurance %"; Rec."Insurance %")
                {
                }
                field("Foreign Transport %"; Rec."Foreign Transport %")
                {
                }
                field("Duty %"; Rec."Duty %")
                {
                }
                field("Quota (LCY)"; Rec."Quota (LCY)")
                {
                }
                field("National Transport %"; Rec."National Transport %")
                {
                }
                field("Finishing (LCY)"; Rec."Finishing (LCY)")
                {
                }
                field("Other Costs %"; Rec."Other Costs %")
                {
                }
                field("Other Costs Description"; Rec."Other Costs Description")
                {
                }
                field("Plan Profit Wholesalel %"; Rec."Plan Profit Wholesalel %")
                {
                }
                field("Plan Surcharge Retail %"; Rec."Plan Surcharge Retail %")
                {
                }
                field("Plan Profit Tetail DIS %>"; Rec."Plan Profit Tetail DIS %>")
                {
                }
                field("Plan Surcharge Retail DIS %"; Rec."Plan Surcharge Retail DIS %")
                {
                }
                field("Control Profit DIS %"; Rec."Control Profit DIS %")
                {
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

