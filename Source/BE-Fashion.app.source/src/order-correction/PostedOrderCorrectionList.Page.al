page 5232572 "Posted Order Correction List"
{
    Caption = 'Posted Order Correction List';
    CardPageID = "Posted Order Correction";
    Editable = false;
    PageType = List;
    SourceTable = "Post. Order Correction Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field(Type; Type)
                {
                }
                field("Order Type (variable)"; "Order Type (variable)")
                {
                }
                field("Cancel Reason Code"; "Cancel Reason Code")
                {
                }
                field("New Shipment Date"; "New Shipment Date")
                {
                }
                field("From Order No."; "From Order No.")
                {
                }
                field("To Order No."; "To Order No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Processing Date"; "Processing Date")
                {
                }
                field("Posting Date"; "Posting Date")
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

