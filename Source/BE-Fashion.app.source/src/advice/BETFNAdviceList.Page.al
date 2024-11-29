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
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                }
                field("Purchaser Name"; Rec."Purchaser Name")
                {
                }
                field("First Order No."; Rec."First Order No.")
                {
                    Editable = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Target Location Code"; Rec."Target Location Code")
                {
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                }
                field("Buy-from Vendor Name"; Rec."Buy-from Vendor Name")
                {
                }
                field("Vendor Shipment No."; Rec."Vendor Shipment No.")
                {
                }
                field("Vendor Invoice No."; Rec."Vendor Invoice No.")
                {
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Created by User"; Rec."Created by User")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Qty. Outstanding"; Rec."Qty. Outstanding")
                {
                }
                field("Quantity Received"; Rec."Quantity Received")
                {
                }
                field(Canceled; Rec.Canceled)
                {
                    ToolTip = 'Specifies if advice is Canceled.';
                    Editable = false;
                }
                field("Cancel Date"; Rec."Cancel Date")
                {
                    Editable = false;
                }
                field("Canceled by"; Rec."Canceled by")
                {
                    Editable = false;
                }
                field("Transport Reference"; Rec."Transport Reference")
                {
                }
                field("Est. Time of Departure ETD"; Rec."Est. Time of Departure ETD")
                {
                }
                field("Port of Departure"; Rec."Port of Departure")
                {
                }
                field("Port of Arrival"; Rec."Port of Arrival")
                {
                }
                field("Estimated Time of Arrival ETA"; Rec."Estimated Time of Arrival ETA")
                {
                }
                field("Bill of Lading No."; Rec."Bill of Lading No.")
                {
                }
                field("Container No."; Rec."Container No.")
                {
                }
                field("No. of Boxes"; Rec."No. of Boxes")
                {
                }
                field("Type of shipment"; Rec."Type of shipment")
                {
                }
                field("Unit Volume"; Rec."Unit Volume")
                {
                }
                field(Weight; Rec.Weight)
                {
                }
                field("Customs Registration No."; Rec."Customs Registration No.")
                {
                }
                field("Container Type"; Rec."Container Type")
                {
                }
                field("Transport Method"; Rec."Transport Method")
                {
                }
                field("Transport Method Desc."; Rec."Transport Method Desc.")
                {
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

