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
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the Vendor Name.';
                }
                field("Vendor Component Location Code"; Rec."Vendor Component Location Code")
                {
                    ToolTip = 'Specifies the Vendor Component Location Code.';
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ToolTip = 'Specifies the Shipment Date.';
                }
                field("Providing Registered"; Rec."Providing Registered")
                {
                    ToolTip = 'Specifies if the providing is registered.';
                }
            }
        }
    }

    actions
    {
    }
}

