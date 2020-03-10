page 5079444 "EDI Size Conversion"
{
    Caption = 'EDI Size Conversion';
    InsertAllowed = false;
    PageType = List;
    SourceTable = "EDI Size Conversion";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Vendor No. internal"; "Vendor No. internal")
                {
                }
                field("Vendor Name"; "Vendor Name")
                {
                }
                field("Vendor Size Run"; "Vendor Size Run")
                {
                }
                field("Vendor Size"; "Vendor Size")
                {
                }
                field("Size Run (internal)"; "Size Run (internal)")
                {
                }
                field("Size (internal)"; "Size (internal)")
                {
                }
                field("Creation Date"; "Creation Date")
                {
                    Editable = false;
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

