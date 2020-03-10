page 5407843 "Shipping Agent Tacking Nos."
{
    // beterna bsf 07.11.2018 Objekt angelegt

    Caption = 'Shipping Agent Tacking Nos.';
    PageType = List;
    SourceTable = "Shipping Agent Tacking No.";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                }
                field("Tracking-ID"; "Tracking-ID")
                {
                }
                field("Shipping Agent Service Code"; "Shipping Agent Service Code")
                {
                }
                field("Source Document"; "Source Document")
                {
                }
                field("Source No."; "Source No.")
                {
                }
                field("Shipment Date"; "Shipment Date")
                {
                }
                field("Estimated Delivery Date"; "Estimated Delivery Date")
                {
                }
                field(Delivered; Delivered)
                {
                }
                field("Event Code"; "Event Code")
                {
                }
                field("Shipment Number"; "Shipment Number")
                {
                }
                field("Tracking Status"; "Tracking Status")
                {
                }
                field("Tracking Date"; "Tracking Date")
                {
                }
                field("Tracking Time"; "Tracking Time")
                {
                }
                field("Tracking City"; "Tracking City")
                {
                }
                field("Tracking Country"; "Tracking Country")
                {
                }
                field("Tracking Recipient"; "Tracking Recipient")
                {
                }
                field("Tracking Recipient Descr."; "Tracking Recipient Descr.")
                {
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
                Caption = 'Tracking Events';
                Image = TaxDetail;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Ship. Ag. Tacking No. Events";
                RunPageLink = "Entry No." = FIELD("Entry No.");
                RunPageView = SORTING("Entry No.", "Line No.");
            }
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Update Tracking Status")
                {
                    Caption = 'Update Tracking Status';
                    Image = ItemTracking;

                    trigger OnAction()
                    var
                        ShipAgLabelMgt_LC: Codeunit "Ship. Ag. Label Mgt.";
                    begin
                        ShipAgLabelMgt_LC.TrackParcel_TrackingNo(Rec);
                    end;
                }
            }
        }
    }
}

