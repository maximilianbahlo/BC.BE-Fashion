page 5079399 "Price Lists Whole Sale"
{
    Caption = 'Price Lists Whole Sale';
    CardPageID = "Price List Whole Sale";
    Editable = false;
    PageType = List;
    SourceTable = "Price List Whole Sale";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Price List Code"; "Price List Code")
                {
                }
                field(Collection; Collection)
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

