/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
page 5407833 "BET FN Component Providing Lt"
{
    // beterna MTH 25.07.18 KBS

    ApplicationArea = All;
    Caption = 'Component Providings';
    CardPageID = "BET FN Component Providing Crd";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Component Providing Hdr";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Vendor Name"; "Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
                }
                field("Vendor Component Location Code"; "Vendor Component Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Component Location Code.';
                }
                field("Shipment Date"; "Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                }
                field("Providing Registered"; "Providing Registered")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the providing is registered.';
                }
            }
        }
    }

    actions
    {
    }
}

