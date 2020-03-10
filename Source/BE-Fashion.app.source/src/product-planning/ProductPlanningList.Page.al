page 5079306 "Product Planning List"
{
    // beterna CLI 09.12.2018 Feld "Product Group Code" im Zuge Upgrade BC 130 CU1 auskommentiert

    Caption = 'Product Planning List';
    CardPageID = "Product Planning";
    Editable = false;
    PageType = List;
    SourceTable = "Product Planning";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                }
                field(Season; Season)
                {
                }
                field("Plan Type"; "Plan Type")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field(Colour; Colour)
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field(Division; Division)
                {
                }
                field("Item Category Code"; "Item Category Code")
                {
                }
                field("Delivery Type"; "Delivery Type")
                {
                }
                field("1. Delivery Date"; "1. Delivery Date")
                {
                }
                field("Delivery Rhythm"; "Delivery Rhythm")
                {
                }
                field("Not activ"; "Not activ")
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

