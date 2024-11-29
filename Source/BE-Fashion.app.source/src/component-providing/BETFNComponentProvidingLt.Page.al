/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
page 5407833 "BET FN Component Providing Lt"
{
    // beterna MTH 25.07.18 KBS

    ApplicationArea = All;
    Caption = 'Component Providings';
    CardPageId = "BET FN Component Providing Crd";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Component Providing Hdr";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                }
                field("Vendor Component Location Code"; Rec."Vendor Component Location Code")
                {
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                }
                field("Providing Registered"; Rec."Providing Registered")
                {
                }
            }
        }
    }

    actions
    {
    }
}

