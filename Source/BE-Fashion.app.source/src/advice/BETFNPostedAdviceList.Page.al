/// <summary>
/// [advice]
/// Modules: 
/// </summary>
page 5232562 "BET FN Posted Advice List"
{
    // BEDAV LT 14.08.15 Menge

    ApplicationArea = All;
    Caption = 'Posted Advices';
    CardPageID = "BET FN Posted Advice";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Posted Advice Header";
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(Control1140000)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Source Advice No."; Rec."Source Advice No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Advice No.';
                }
                field("Vendor Shipment No."; Rec."Vendor Shipment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Shipment No.';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Created by User"; Rec."Created by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creating user.';
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Code.';
                }
                field("Purchaser Name"; Rec."Purchaser Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Name.';
                }
                field("First Order No."; Rec."First Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Order No.';
                    Editable = false;
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type (variable).';
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor No.';
                }
                field("Buy-from Vendor Name"; Rec."Buy-from Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor Name.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date.';
                }
                field(Finished; Rec.Finished)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the process is finished.';
                }
                field("Finished from User"; Rec."Finished from User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the finishing user.';
                }
                field("Finished at Date"; Rec."Finished at Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the finishing date.';
                }
                field("Finished at Time"; Rec."Finished at Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the finishing time.';
                }
                field("Quantity Received"; Rec."Quantity Received")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the received quantity.';
                }
                field("Missing Qty. in Adv.Finished"; Rec."Missing Qty. in Adv.Finished")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the missing quantity.';
                }
                field("Transport Reference"; Rec."Transport Reference")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Reference.';
                }
                field("Est. Time of Departure ETD"; Rec."Est. Time of Departure ETD")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Est. Time of Departure ETD".';
                }
                field("Port of Departure"; Rec."Port of Departure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Port of Departure.';
                }
                field("Port of Arrival"; Rec."Port of Arrival")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Port of Arrival.';
                }
                field("Estimated Time of Arrival ETA"; Rec."Estimated Time of Arrival ETA")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Estimated Time of Arrival ETA".';
                }
                field("Bill of Lading No."; Rec."Bill of Lading No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill of Lading No.';
                }
                field("Container No."; Rec."Container No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Container No.';
                }
                field("No. of Boxes"; Rec."No. of Boxes")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Boxes.';
                }
                field("Type of shipment"; Rec."Type of shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type of shipment.';
                }
                field("Unit Volume"; Rec."Unit Volume")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Volume.';
                }
                field(Weight; Rec.Weight)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Weight.';
                }
                field("Customs Registration No."; Rec."Customs Registration No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customs Registration No.';
                }
                field("Container Type"; Rec."Container Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Container Type.';
                }
                field("Transport Method"; Rec."Transport Method")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Method.';
                }
                field("Transport Method Desc."; Rec."Transport Method Desc.")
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

