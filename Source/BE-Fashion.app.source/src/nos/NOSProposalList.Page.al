page 5079376 "NOS Proposal List"
{
    Caption = 'NOS Proposal List';
    CardPageID = "NOS Proposal";
    Editable = false;
    PageType = List;
    SourceTable = "NOS Proposal Header";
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
                field("Price Group"; "Price Group")
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field(Description; Description)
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

