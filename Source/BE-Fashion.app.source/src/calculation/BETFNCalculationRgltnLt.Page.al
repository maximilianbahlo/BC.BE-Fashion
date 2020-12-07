/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
page 5079396 "BET FN Calculation Rgltn Lt"
{
    ApplicationArea = All;
    Caption = 'Calculation Regulation List';
    CardPageID = "BET FN Calculation Regulation";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Calculation Regulation";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Calculation Code"; "Calculation Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Calculation Type"; "Calculation Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Type.';
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field("Creating Date"; "Creating Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creating Date.';
                }
                field("Currency Exchange Rate"; "Currency Exchange Rate")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Exchange Rate.';
                }
                field("Trader %"; "Trader %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Trader %.';
                }
                field("Insurance %"; "Insurance %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Insurance %.';
                }
                field("Foreign Transport %"; "Foreign Transport %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Foreign Transport %.';
                }
                field("Duty %"; "Duty %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Duty %.';
                }
                field("Quota (LCY)"; "Quota (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quota (LCY).';
                }
                field("National Transport %"; "National Transport %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the National Transport %.';
                }
                field("Finishing (LCY)"; "Finishing (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Finishing (LCY).';
                }
                field("Other Costs %"; "Other Costs %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Other Costs %.';
                }
                field("Other Costs Description"; "Other Costs Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Other Costs Description.';
                }
                field("Plan Profit Wholesalel %"; "Plan Profit Wholesalel %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Profit Wholesalel %.';
                }
                field("Plan Surcharge Retail %"; "Plan Surcharge Retail %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Surcharge Retail %.';
                }
                field("Plan Profit Tetail DIS %>"; "Plan Profit Tetail DIS %>")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Profit Tetail DIS %>.';
                }
                field("Plan Surcharge Retail DIS %"; "Plan Surcharge Retail DIS %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Surcharge Retail DIS %.';
                }
                field("Control Profit DIS %"; "Control Profit DIS %")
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

