page 5232703 "Posted Gratification List"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet

    Caption = 'Posted Gratification List';
    CardPageID = "Posted Gratification Document";
    DataCaptionFields = "No.", Description;
    Editable = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Posted Gratification Header";
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field("Calculated Grat. Amount (LCY)"; "Calculated Grat. Amount (LCY)")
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

