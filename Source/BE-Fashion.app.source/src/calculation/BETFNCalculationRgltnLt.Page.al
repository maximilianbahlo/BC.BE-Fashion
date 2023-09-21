/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
page 5079396 "BET FN Calculation Rgltn Lt"
{
    ApplicationArea = All;
    Caption = 'Calculation Regulations';
    CardPageID = "BET FN Calculation Regulation";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Calculation Regulation";
    UsageCategory = Lists;
    ObsoleteState = Pending;
    ObsoleteReason = '#27509 Pending removal - will be removed in future updates';
    ObsoleteTag = '22.5';

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Calculation Code"; Rec."Calculation Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Calculation Type"; Rec."Calculation Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Type.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field("Creating Date"; Rec."Creating Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creating Date.';
                }
                field("Currency Exchange Rate"; Rec."Currency Exchange Rate")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Exchange Rate.';
                }
                field("Trader %"; Rec."Trader %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Trader %.';
                }
                field("Insurance %"; Rec."Insurance %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Insurance %.';
                }
                field("Foreign Transport %"; Rec."Foreign Transport %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Foreign Transport %.';
                }
                field("Duty %"; Rec."Duty %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Duty %.';
                }
                field("Quota (LCY)"; Rec."Quota (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quota (LCY).';
                }
                field("National Transport %"; Rec."National Transport %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the National Transport %.';
                }
                field("Finishing (LCY)"; Rec."Finishing (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Finishing (LCY).';
                }
                field("Other Costs %"; Rec."Other Costs %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Other Costs %.';
                }
                field("Other Costs Description"; Rec."Other Costs Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Other Costs Description.';
                }
                field("Plan Profit Wholesalel %"; Rec."Plan Profit Wholesalel %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Profit Wholesalel %.';
                }
                field("Plan Surcharge Retail %"; Rec."Plan Surcharge Retail %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Surcharge Retail %.';
                }
                field("Plan Profit Tetail DIS %>"; Rec."Plan Profit Tetail DIS %>")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Profit Tetail DIS %>.';
                }
                field("Plan Surcharge Retail DIS %"; Rec."Plan Surcharge Retail DIS %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Surcharge Retail DIS %.';
                }
                field("Control Profit DIS %"; Rec."Control Profit DIS %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Control Profit DIS %.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

