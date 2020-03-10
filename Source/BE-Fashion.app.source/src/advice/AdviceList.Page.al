page 5232559 "Advice List"
{
    // BEDAV LT 14.08.15 Menge/Restmenge

    Caption = 'Advice List';
    CardPageID = Advice;
    Editable = false;
    PageType = List;
    SourceTable = "Advice Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1140000)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field("Purchaser Code"; "Purchaser Code")
                {
                }
                field("Purchaser Name"; "Purchaser Name")
                {
                }
                field("First Order No."; "First Order No.")
                {
                    Editable = false;
                }
                field("Location Code"; "Location Code")
                {
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Target Location Code"; "Target Location Code")
                {
                }
                field("Order Type (variable)"; "Order Type (variable)")
                {
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                }
                field("Buy-from Vendor Name"; "Buy-from Vendor Name")
                {
                }
                field("Vendor Shipment No."; "Vendor Shipment No.")
                {
                }
                field("Vendor Invoice No."; "Vendor Invoice No.")
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("Created by User"; "Created by User")
                {
                }
                field("Expected Receipt Date"; "Expected Receipt Date")
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Qty. Outstanding"; "Qty. Outstanding")
                {
                }
                field("Quantity Received"; "Quantity Received")
                {
                }
                field(Canceled; Canceled)
                {
                    Editable = false;
                }
                field("Cancel Date"; "Cancel Date")
                {
                    Editable = false;
                }
                field("Canceled by"; "Canceled by")
                {
                    Editable = false;
                }
                field("Transport Reference"; "Transport Reference")
                {
                }
                field("Est. Time of Departure ETD"; "Est. Time of Departure ETD")
                {
                }
                field("Port of Departure"; "Port of Departure")
                {
                }
                field("Port of Arrival"; "Port of Arrival")
                {
                }
                field("Estimated Time of Arrival ETA"; "Estimated Time of Arrival ETA")
                {
                }
                field("Bill of Lading No."; "Bill of Lading No.")
                {
                }
                field("Container No."; "Container No.")
                {
                }
                field("No. of Boxes"; "No. of Boxes")
                {
                }
                field("Type of shipment"; "Type of shipment")
                {
                }
                field("Unit Volume"; "Unit Volume")
                {
                }
                field(Weight; Weight)
                {
                }
                field("Customs Registration No."; "Customs Registration No.")
                {
                }
                field("Container Type"; "Container Type")
                {
                }
                field("Transport Method"; "Transport Method")
                {
                }
                field("Transport Method Desc."; "Transport Method Desc.")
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

