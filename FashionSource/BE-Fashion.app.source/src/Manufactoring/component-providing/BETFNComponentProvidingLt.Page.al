/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
page 5407833 "BET FN Component Providing Lt"
{
    AccessByPermission = tabledata "BET FN Component Providing Hdr" = r;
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
    Extensible = true;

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
                field("Weekly Planning"; Rec."Weekly Planning")
                {
                }
                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                }
                field(Canceled; Rec.Canceled)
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

