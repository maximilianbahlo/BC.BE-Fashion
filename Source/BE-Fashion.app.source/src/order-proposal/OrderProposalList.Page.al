page 5232710 "Order Proposal List"
{
    // beterna MTH 17.08.18 KBS

    Caption = 'Order Proposal List';
    CardPageID = "Order Proposal";
    Editable = false;
    PageType = List;
    SourceTable = "Order Proposal Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field(Status; Status)
                {
                }
                field("No. Series"; "No. Series")
                {
                }
                field("Type of Calculation"; "Type of Calculation")
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("Creation Time"; "Creation Time")
                {
                }
                field("User ID"; "User ID")
                {
                }
                field("Sales Orders until Ship.-Date"; "Sales Orders until Ship.-Date")
                {
                }
                field("Purch.-Orders until Rcpt.-Date"; "Purch.-Orders until Rcpt.-Date")
                {
                }
                field("Order Season Filter"; "Order Season Filter")
                {
                }
                field("Item No. Filter"; "Item No. Filter")
                {
                }
                field("Item No. 2 Filter"; "Item No. 2 Filter")
                {
                }
                field("Item Category Filter"; "Item Category Filter")
                {
                }
                field("Location Filter"; "Location Filter")
                {
                }
                field("Location Group Filter"; "Location Group Filter")
                {
                }
                field("Vendor Filter"; "Vendor Filter")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079220; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

