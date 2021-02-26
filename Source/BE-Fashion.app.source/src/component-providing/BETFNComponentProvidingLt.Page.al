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
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
                }
                field("Vendor Component Location Code"; Rec."Vendor Component Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Component Location Code.';
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                }
                field("Providing Registered"; Rec."Providing Registered")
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

