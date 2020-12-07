/// <summary>
/// [shipping-agent-label]
/// Modules: 
/// </summary>
page 5407843 "BET FN Shipping Agent Trkg Nos"
{
    // beterna bsf 07.11.2018 Objekt angelegt

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Shipping Agent Tacking Nos.';
    PageType = List;
    SourceTable = "BET FN Shipping Agent Trkg No";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code.';
                }
                field("Tracking-ID"; "Tracking-ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking-ID.';
                }
                field("Shipping Agent Service Code"; "Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Service Code.';
                }
                field("Source Document"; "Source Document")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document.';
                }
                field("Source No."; "Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Shipment Date"; "Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                }
                field("Estimated Delivery Date"; "Estimated Delivery Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Estimated Delivery Date.';
                }
                field(Delivered; Delivered)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the tracking number was delivered.';
                }
                field("Event Code"; "Event Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event Code.';
                }
                field("Shipment Number"; "Shipment Number")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Number.';
                }
                field("Tracking Status"; "Tracking Status")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking Status.';
                }
                field("Tracking Date"; "Tracking Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking Date.';
                }
                field("Tracking Time"; "Tracking Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking Time.';
                }
                field("Tracking City"; "Tracking City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking City.';
                }
                field("Tracking Country"; "Tracking Country")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking Country.';
                }
                field("Tracking Recipient"; "Tracking Recipient")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking Recipient.';
                }
                field("Tracking Recipient Descr."; "Tracking Recipient Descr.")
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
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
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
    }
}

