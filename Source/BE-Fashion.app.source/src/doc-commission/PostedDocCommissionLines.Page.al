page 5232632 "Posted Doc. Commission Lines"
{
    Caption = 'Posted Document Commission Lines';
    Editable = false;
    PageType = List;
    SourceTable = "Posted Doc. Commission Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Source Document Type"; "Source Document Type")
                {
                }
                field("Source Document No."; "Source Document No.")
                {
                }
                field("Source Document Line No."; "Source Document Line No.")
                {
                }
                field("Agent No."; "Agent No.")
                {
                }
                field("Agent Name"; "Agent Name")
                {
                }
                field("Main Agent"; "Main Agent")
                {
                }
                field("Posted Document No."; "Posted Document No.")
                {
                }
                field("Posted Document Line No."; "Posted Document Line No.")
                {
                }
                field("Commission Code"; "Commission Code")
                {
                }
                field("Commission %"; "Commission %")
                {
                }
                field("Manual Commission"; "Manual Commission")
                {
                }
                field("Original Commission %"; "Original Commission %")
                {
                }
                field("Original Commission Code"; "Original Commission Code")
                {
                }
                field("Changed by"; "Changed by")
                {
                }
                field("Changing Date"; "Changing Date")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079211; Links)
            {
                Visible = false;
            }
            systempart(Control5079206; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

