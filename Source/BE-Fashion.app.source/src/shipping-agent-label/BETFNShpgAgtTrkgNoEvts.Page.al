/// <summary>
/// [shipping-agent-label]
/// Modules: 
/// </summary>
page 5407844 "BET FN Shpg Agt Trkg No Evts"
{
    // beterna bsf 07.11.2018 Objekt angelegt

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Shipping Agent Tacking No. Events';
    PageType = List;
    SourceTable = "BET FN Shipping Agent Trkg Evt";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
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
    }
}

