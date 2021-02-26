/// <summary>
/// [advice]
/// Modules: 
/// </summary>
page 5232559 "BET FN Advice List"
{
    // BEDAV LT 14.08.15 Menge/Restmenge

    ApplicationArea = All;
    Caption = 'Advices';
    CardPageID = "BET FN Advice";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Advice Header";
    UsageCategory = Lists;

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
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Target Location Code"; Rec."Target Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Target Location Code.';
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
                field("Vendor Shipment No."; Rec."Vendor Shipment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Shipment No.';
                }
                field("Vendor Invoice No."; Rec."Vendor Invoice No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Invoice No.';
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
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Qty. Outstanding"; Rec."Qty. Outstanding")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the outstanding quantity.';
                }
                field("Quantity Received"; Rec."Quantity Received")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the received quantity.';
                }
                field(Canceled; Rec.Canceled)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if advice is Canceled.';
                    Editable = false;
                }
                field("Cancel Date"; Rec."Cancel Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cancel Date.';
                    Editable = false;
                }
                field("Canceled by"; Rec."Canceled by")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the cancelling user.';
                    Editable = false;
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

