page 5079446 "EDI Season Conversion"
{
    Caption = 'EDI Season Conversion';
    PageType = List;
    SourceTable = "EDI Season Conversion";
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
                field("Vendor Season"; "Vendor Season")
                {
                }
                field("Season (internal)"; "Season (internal)")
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

