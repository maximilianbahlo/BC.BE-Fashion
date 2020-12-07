/// <summary>
/// [advice]
/// Modules: 
/// </summary>
page 5232562 "BET FN Posted Advice List"
{
    // BEDAV LT 14.08.15 Menge

    ApplicationArea = All;
    Caption = 'Posted Advice List';
    CardPageID = "BET FN Posted Advice";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Posted Advice Header";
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Source Advice No."; "Source Advice No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Advice No.';
                }
                field("Vendor Shipment No."; "Vendor Shipment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Shipment No.';
                }
                field("Creation Date"; "Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Created by User"; "Created by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creating user.';
                }
                field("Purchaser Code"; "Purchaser Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Code.';
                }
                field("Purchaser Name"; "Purchaser Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Name.';
                }
                field("First Order No."; "First Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Order No.';
                    Editable = false;
                }
                field("Order Type (variable)"; "Order Type (variable)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type (variable).';
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor No.';
                }
                field("Buy-from Vendor Name"; "Buy-from Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor Name.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Expected Receipt Date"; "Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date.';
                }
                field(Finished; Finished)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the process is finished.';
                }
                field("Finished from User"; "Finished from User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the finishing user.';
                }
                field("Finished at Date"; "Finished at Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the finishing date.';
                }
                field("Finished at Time"; "Finished at Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the finishing time.';
                }
                field("Quantity Received"; "Quantity Received")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the received quantity.';
                }
                field("Missing Qty. in Adv.Finished"; "Missing Qty. in Adv.Finished")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the missing quantity.';
                }
                field("Transport Reference"; "Transport Reference")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Reference.';
                }
                field("Est. Time of Departure ETD"; "Est. Time of Departure ETD")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Est. Time of Departure ETD".';
                }
                field("Port of Departure"; "Port of Departure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Port of Departure.';
                }
                field("Port of Arrival"; "Port of Arrival")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Port of Arrival.';
                }
                field("Estimated Time of Arrival ETA"; "Estimated Time of Arrival ETA")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Estimated Time of Arrival ETA".';
                }
                field("Bill of Lading No."; "Bill of Lading No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill of Lading No.';
                }
                field("Container No."; "Container No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Container No.';
                }
                field("No. of Boxes"; "No. of Boxes")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Boxes.';
                }
                field("Type of shipment"; "Type of shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type of shipment.';
                }
                field("Unit Volume"; "Unit Volume")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Volume.';
                }
                field(Weight; Weight)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Weight.';
                }
                field("Customs Registration No."; "Customs Registration No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customs Registration No.';
                }
                field("Container Type"; "Container Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Container Type.';
                }
                field("Transport Method"; "Transport Method")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Method.';
                }
                field("Transport Method Desc."; "Transport Method Desc.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description of the Transport Method.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

