page 5079445 "EDI Colour Conversion"
{
    Caption = 'EDI Colour Conversion';
    InsertAllowed = false;
    PageType = List;
    SourceTable = "EDI Colour Conversion";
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
                    Editable = false;
                }
                field("Vendor Name"; "Vendor Name")
                {
                }
                field("Vendor Colour"; "Vendor Colour")
                {
                    Editable = false;
                }
                field("Vendor Colour Text"; "Vendor Colour Text")
                {
                    Editable = false;
                }
                field("Colour (internal)"; "Colour (internal)")
                {
                }
                field("Colour Text (internal)"; "Colour Text (internal)")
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

