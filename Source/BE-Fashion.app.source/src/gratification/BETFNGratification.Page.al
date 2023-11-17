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
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                    Visible = false;
                }
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field("From Date"; Rec."From Date")
                {
                    ToolTip = 'Specifies the Starting Date.';
                }
                field("To Date"; Rec."To Date")
                {
                    ToolTip = 'Specifies the Ending Date.';
                }
                field("Sales from (LCY)"; Rec."Sales from (LCY)")
                {
                    ToolTip = 'Specifies the Sales (LCY) Starting Value.';
                }
                field("Sales to (LCY)"; Rec."Sales to (LCY)")
                {
                    ToolTip = 'Specifies the Sales (LCY) Ending Value.';
                }
                field("Gratification %"; Rec."Gratification %")
                {
                    ToolTip = 'Specifies the Gratification %.';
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

