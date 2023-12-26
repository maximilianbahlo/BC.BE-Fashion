/// <summary>
/// [advice]
/// Modules: 
/// </summary>
page 5232559 "BET FN Advice List"
{
    // BEDAV LT 14.08.15 Menge/Restmenge

    ApplicationArea = All;
    Caption = 'Advices';
    CardPageId = "BET FN Advice";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Advice Header";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1140000)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                    ToolTip = 'Specifies the Purchaser Code.';
                }
                field("Purchaser Name"; Rec."Purchaser Name")
                {
                    ToolTip = 'Specifies the Purchaser Name.';
                }
                field("First Order No."; Rec."First Order No.")
                {
                    ToolTip = 'Specifies the First Order No.';
                    Editable = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Target Location Code"; Rec."Target Location Code")
                {
                    ToolTip = 'Specifies the Target Location Code.';
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                    ToolTip = 'Specifies the Order Type (variable).';
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ToolTip = 'Specifies the Buy-from Vendor No.';
                }
                field("Buy-from Vendor Name"; Rec."Buy-from Vendor Name")
                {
                    ToolTip = 'Specifies the Buy-from Vendor Name.';
                }
                field("Vendor Shipment No."; Rec."Vendor Shipment No.")
                {
                    ToolTip = 'Specifies the Vendor Shipment No.';
                }
                field("Vendor Invoice No."; Rec."Vendor Invoice No.")
                {
                    ToolTip = 'Specifies the Vendor Invoice No.';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Created by User"; Rec."Created by User")
                {
                    ToolTip = 'Specifies the creating user.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    ToolTip = 'Specifies the Expected Receipt Date.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Qty. Outstanding"; Rec."Qty. Outstanding")
                {
                    ToolTip = 'Specifies the outstanding quantity.';
                }
                field("Quantity Received"; Rec."Quantity Received")
                {
                    ToolTip = 'Specifies the received quantity.';
                }
                field(Canceled; Rec.Canceled)
                {
                    ToolTip = 'Specifies if advice is Canceled.';
                    Editable = false;
                }
                field("Cancel Date"; Rec."Cancel Date")
                {
                    ToolTip = 'Specifies the Cancel Date.';
                    Editable = false;
                }
                field("Canceled by"; Rec."Canceled by")
                {
                    ToolTip = 'Specifies the cancelling user.';
                    Editable = false;
                }
                field("Transport Reference"; Rec."Transport Reference")
                {
                    ToolTip = 'Specifies the Transport Reference.';
                }
                field("Est. Time of Departure ETD"; Rec."Est. Time of Departure ETD")
                {
                    ToolTip = 'Specifies the "Est. Time of Departure ETD".';
                }
                field("Port of Departure"; Rec."Port of Departure")
                {
                    ToolTip = 'Specifies the Port of Departure.';
                }
                field("Port of Arrival"; Rec."Port of Arrival")
                {
                    ToolTip = 'Specifies the Port of Arrival.';
                }
                field("Estimated Time of Arrival ETA"; Rec."Estimated Time of Arrival ETA")
                {
                    ToolTip = 'Specifies the "Estimated Time of Arrival ETA".';
                }
                field("Bill of Lading No."; Rec."Bill of Lading No.")
                {
                    ToolTip = 'Specifies the Bill of Lading No.';
                }
                field("Container No."; Rec."Container No.")
                {
                    ToolTip = 'Specifies the Container No.';
                }
                field("No. of Boxes"; Rec."No. of Boxes")
                {
                    ToolTip = 'Specifies the number of Boxes.';
                }
                field("Type of shipment"; Rec."Type of shipment")
                {
                    ToolTip = 'Specifies the Type of shipment.';
                }
                field("Unit Volume"; Rec."Unit Volume")
                {
                    ToolTip = 'Specifies the Unit Volume.';
                }
                field(Weight; Rec.Weight)
                {
                    ToolTip = 'Specifies the Weight.';
                }
                field("Customs Registration No."; Rec."Customs Registration No.")
                {
                    ToolTip = 'Specifies the Customs Registration No.';
                }
                field("Container Type"; Rec."Container Type")
                {
                    ToolTip = 'Specifies the Container Type.';
                }
                field("Transport Method"; Rec."Transport Method")
                {
                    ToolTip = 'Specifies the Transport Method.';
                }
                field("Transport Method Desc."; Rec."Transport Method Desc.")
                {
                    ToolTip = 'Specifies the Description of the Transport Method.';
                }
            }
        }
        area(FactBoxes)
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

