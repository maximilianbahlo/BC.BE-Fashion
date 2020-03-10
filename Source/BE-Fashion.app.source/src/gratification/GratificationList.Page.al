page 5079247 "Gratification List"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet

    Caption = 'Gratification List';
    CardPageID = "Gratification Document";
    DataCaptionFields = "No.", Description;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Gratification Header";
    UsageCategory = Lists;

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
                field(Status; Status)
                {
                }
                field("Evaluation Period"; "Evaluation Period")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Calculated Grat. Amount (LCY)"; "Calculated Grat. Amount (LCY)")
                {
                }
                field("Starting Date"; "Starting Date")
                {
                }
                field("Ending Date"; "Ending Date")
                {
                }
                field("Creation Date"; "Creation Date")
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

