page 5232631 "Doc. Commission Lines Archive"
{
    Caption = 'Document Commission Lines Archive';
    Editable = false;
    PageType = List;
    SourceTable = "Doc. Commission Line Archiv";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document Type"; "Document Type")
                {
                }
                field("Document No."; "Document No.")
                {
                }
                field("Document Line No."; "Document Line No.")
                {
                }
                field("Agent No."; "Agent No.")
                {
                }
                field("Agent Name"; "Agent Name")
                {
                }
                field("Version No."; "Version No.")
                {
                }
                field("Doc. No. Occurrence"; "Doc. No. Occurrence")
                {
                }
                field("Main Agent"; "Main Agent")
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
            systempart(Control5079218; Links)
            {
                Visible = false;
            }
            systempart(Control5079217; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

