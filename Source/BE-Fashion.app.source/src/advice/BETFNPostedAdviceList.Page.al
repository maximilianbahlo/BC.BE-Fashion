/// <summary>
/// [advice]
/// Modules: 
/// </summary>
page 5232562 "BET FN Posted Advice List"
{
    // BEDAV LT 14.08.15 Menge

    ApplicationArea = All;
    Caption = 'Posted Advices';
    CardPageId = "BET FN Posted Advice";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Posted Advice Header";
    UsageCategory = History;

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
                field("Source Advice No."; Rec."Source Advice No.")
                {
                    ToolTip = 'Specifies the Source Advice No.';
                }
                field("Vendor Shipment No."; Rec."Vendor Shipment No.")
                {
                    ToolTip = 'Specifies the Vendor Shipment No.';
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
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    ToolTip = 'Specifies the Expected Receipt Date.';
                }
                field(Finished; Rec.Finished)
                {
                    ToolTip = 'Specifies if the process is finished.';
                }
                field("Finished from User"; Rec."Finished from User")
                {
                    ToolTip = 'Specifies the finishing user.';
                }
                field("Finished at Date"; Rec."Finished at Date")
                {
                    ToolTip = 'Specifies the finishing date.';
                }
                field("Finished at Time"; Rec."Finished at Time")
                {
                    ToolTip = 'Specifies the finishing time.';
                }
                field("Quantity Received"; Rec."Quantity Received")
                {
                    ToolTip = 'Specifies the received quantity.';
                }
                field("Missing Qty. in Adv.Finished"; Rec."Missing Qty. in Adv.Finished")
                {
                    ToolTip = 'Specifies the missing quantity.';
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

