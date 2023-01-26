/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
page 5407843 "BET FN Shipping Agent Trkg Nos"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Shipping Agent Tracking Nos.';
    PageType = List;
    SourceTable = "BET FN Shipping Agent Trkg No";
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '20.2';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code.';
                }
                field("Tracking-ID"; Rec."Tracking-ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking-ID.';
                }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Service Code.';
                }
                field("Source Document"; Rec."Source Document")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                }
                field("Estimated Delivery Date"; Rec."Estimated Delivery Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Estimated Delivery Date.';
                }
                field(Delivered; Rec.Delivered)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the tracking number was delivered.';
                }
                field("Event Code"; Rec."Event Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event Code.';
                }
                field("Shipment Number"; Rec."Shipment Number")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Number.';
                }
                field("Tracking Status"; Rec."Tracking Status")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking Status.';
                }
                field("Tracking Date"; Rec."Tracking Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking Date.';
                }
                field("Tracking Time"; Rec."Tracking Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking Time.';
                }
                field("Tracking City"; Rec."Tracking City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking City.';
                }
                field("Tracking Country"; Rec."Tracking Country")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking Country.';
                }
                field("Tracking Recipient"; Rec."Tracking Recipient")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking Recipient.';
                }
                field("Tracking Recipient Descr."; Rec."Tracking Recipient Descr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking Recipient Description.';
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Tracking Events")
            {
                ApplicationArea = All;
                Caption = 'Tracking Events';
                Tooltip = 'Tracking Events';
                Image = TaxDetail;
                RunObject = Page "BET FN Shpg Agt Trkg No Evts";
                RunPageLink = "Entry No." = FIELD("Entry No.");
                RunPageView = SORTING("Entry No.", "Line No.");
            }
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Update Tracking Status")
                {
                    ApplicationArea = All;
                    Caption = 'Update Tracking Status';
                    Tooltip = 'Update Tracking Status';
                    Image = ItemTracking;

                    trigger OnAction()
                    var
                        ShipAgLabelMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
                    begin
                        ShipAgLabelMgt_LC.TrackParcel_TrackingNo(Rec);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Tracking Events_Promoted"; "Tracking Events")
                {
                }
            }
        }
    }
}

