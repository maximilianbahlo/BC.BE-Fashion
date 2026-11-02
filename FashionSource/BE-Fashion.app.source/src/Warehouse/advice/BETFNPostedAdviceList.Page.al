/// <summary>
/// [advice]
/// Modules: 
/// </summary>
page 5232562 "BET FN Posted Advice List"
{
    AccessByPermission = tabledata "BET FN Advice Header" = r;
    ApplicationArea = All;
    Caption = 'Posted Advices';
    CardPageId = "BET FN Posted Advice";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Posted Advice Header";
    UsageCategory = History;
    Extensible = true;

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
                field("Source Advice No."; Rec."Source Advice No.")
                {
                }
                field("Vendor Shipment No."; Rec."Vendor Shipment No.")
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
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                }
                field("Buy-from Vendor Name"; Rec."Buy-from Vend. Name")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                }
                field(Finished; Rec.Finished)
                {
                }
                field("Finished from User"; Rec."Finished from User")
                {
                }
                field("Finished at Date"; Rec."Finished at Date")
                {
                }
                field("Finished at Time"; Rec."Finished at Time")
                {
                }
                field("Quantity Received"; Rec."Quantity Received")
                {
                }
                field("Missing Qty. in Adv.Finished"; Rec."Missing Qty. in Adv.Finished")
                {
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
                field("Bill of Lading No."; Rec."Bill of Lading Number")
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
                    ObsoleteState = Pending;
                    ObsoleteReason = '#47518. Pending removal - Reason: Replaced by "BET FN Container Type 2" with newly linked table "BET FN Container Type" to allow extensibility.';
                    ObsoleteTag = '27.4';
                    Visible = false;
                    Enabled = false;
                    Editable = false;
                }
                field("Container Type 2"; Rec."Container Type 2")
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

