/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
page 5407844 "BET FN Shpg Agt Trkg No Evts"
{
    // beterna bsf 07.11.2018 Objekt angelegt

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Shipping Agent Tracking No. Events';
    PageType = List;
    SourceTable = "BET FN Shipping Agent Trkg Evt";
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '20.2';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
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
    }
}

