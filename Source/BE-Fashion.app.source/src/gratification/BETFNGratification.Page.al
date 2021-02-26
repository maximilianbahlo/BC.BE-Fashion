/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
page 5079246 "BET FN Gratification"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet

    ApplicationArea = All;
    UsageCategory = Lists;
    AutoSplitKey = true;
    Caption = 'Gratification';
    PageType = List;
    SourceTable = "BET FN Gratification";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                    Visible = false;
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("From Date"; Rec."From Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Date.';
                }
                field("To Date"; Rec."To Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ending Date.';
                }
                field("Sales from (LCY)"; Rec."Sales from (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales (LCY) Starting Value.';
                }
                field("Sales to (LCY)"; Rec."Sales to (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales (LCY) Ending Value.';
                }
                field("Gratification %"; Rec."Gratification %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gratification %.';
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

