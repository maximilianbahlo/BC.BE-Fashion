page 5407603 "Webshop Category Assigned"
{
    // BE.Commerce

    Caption = 'Webshop Category Assigned';
    Editable = false;
    PageType = List;
    SourceTable = "Webshop Category Assigned";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; "Item No.")
                {
                }
                field("Webshop Channel Code"; "Webshop Channel Code")
                {
                }
                field("Webshop Category Code"; "Webshop Category Code")
                {
                }
                field("Main Category"; "Main Category")
                {
                }
                field("Item Description"; "Item Description")
                {
                }
                field("Webshop Category Path"; "Webshop Category Path")
                {
                }
                field(Description; Description)
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079200; Notes)
            {
            }
            systempart(Control5079201; Links)
            {
            }
        }
    }

    actions
    {
    }
}

