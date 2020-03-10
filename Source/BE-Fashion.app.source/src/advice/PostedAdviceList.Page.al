page 5232562 "Posted Advice List"
{
    // BEDAV LT 14.08.15 Menge

    Caption = 'Posted Advice List';
    CardPageID = "Posted Advice";
    Editable = false;
    PageType = List;
    SourceTable = "Posted Advice Header";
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
                field("Source Advice No."; "Source Advice No.")
                {
                }
                field("Vendor Shipment No."; "Vendor Shipment No.")
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("Created by User"; "Created by User")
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
                field("Order Type (variable)"; "Order Type (variable)")
                {
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                }
                field("Buy-from Vendor Name"; "Buy-from Vendor Name")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Expected Receipt Date"; "Expected Receipt Date")
                {
                }
                field(Finished; Finished)
                {
                }
                field("Finished from User"; "Finished from User")
                {
                }
                field("Finished at Date"; "Finished at Date")
                {
                }
                field("Finished at Time"; "Finished at Time")
                {
                }
                field("Quantity Received"; "Quantity Received")
                {
                }
                field("Missing Qty. in Adv.Finished"; "Missing Qty. in Adv.Finished")
                {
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

