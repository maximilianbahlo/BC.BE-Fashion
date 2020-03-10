page 5079396 "Calculation Regulation List"
{
    Caption = 'Calculation Regulation List';
    CardPageID = "Calculation Regulation";
    Editable = false;
    PageType = List;
    SourceTable = "Calculation Regulation";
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
                }
                field(Description; Description)
                {
                }
                field("Calculation Type"; "Calculation Type")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Creating Date"; "Creating Date")
                {
                }
                field("Currency Exchange Rate"; "Currency Exchange Rate")
                {
                }
                field("Trader %"; "Trader %")
                {
                }
                field("Insurance %"; "Insurance %")
                {
                }
                field("Foreign Transport %"; "Foreign Transport %")
                {
                }
                field("Duty %"; "Duty %")
                {
                }
                field("Quota (LCY)"; "Quota (LCY)")
                {
                }
                field("National Transport %"; "National Transport %")
                {
                }
                field("Finishing (LCY)"; "Finishing (LCY)")
                {
                }
                field("Other Costs %"; "Other Costs %")
                {
                }
                field("Other Costs Description"; "Other Costs Description")
                {
                }
                field("Plan Profit Wholesalel %"; "Plan Profit Wholesalel %")
                {
                }
                field("Plan Surcharge Retail %"; "Plan Surcharge Retail %")
                {
                }
                field("Plan Profit Tetail DIS %>"; "Plan Profit Tetail DIS %>")
                {
                }
                field("Plan Surcharge Retail DIS %"; "Plan Surcharge Retail DIS %")
                {
                }
                field("Control Profit DIS %"; "Control Profit DIS %")
                {
                }
            }
        }
        area(factboxes)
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

