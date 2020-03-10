page 5138718 "Material Producer"
{
    Caption = 'Material Producer';
    PageType = List;
    SourceTable = "Material Producer";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Start Date"; "Start Date")
                {
                }
                field("Search Name"; "Search Name")
                {
                }
                field("Buy-From Vendor No."; "Buy-From Vendor No.")
                {
                }
                field("Buy-From Vendor Name"; "Buy-From Vendor Name")
                {
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field(Comment; Comment)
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

