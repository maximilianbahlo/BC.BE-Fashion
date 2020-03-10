page 5079246 Gratification
{
    // BEDAV THK 23.04.14 - komplett überarbeitet

    AutoSplitKey = true;
    Caption = 'Gratification';
    PageType = List;
    SourceTable = Gratification;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                    Visible = false;
                }
                field("No."; "No.")
                {
                }
                field("From Date"; "From Date")
                {
                }
                field("To Date"; "To Date")
                {
                }
                field("Sales from (LCY)"; "Sales from (LCY)")
                {
                }
                field("Sales to (LCY)"; "Sales to (LCY)")
                {
                }
                field("Gratification %"; "Gratification %")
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

