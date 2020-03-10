page 5407844 "Ship. Ag. Tacking No. Events"
{
    // beterna bsf 07.11.2018 Objekt angelegt

    Caption = 'Shipping Agent Tacking No. Events';
    PageType = List;
    SourceTable = "Shipping Agent Tacking Event";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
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
    }
}

