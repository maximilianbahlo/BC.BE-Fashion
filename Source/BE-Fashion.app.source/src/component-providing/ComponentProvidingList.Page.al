page 5407833 "Component Providing List"
{
    // beterna MTH 25.07.18 KBS

    Caption = 'Component Providings';
    CardPageID = "Component Providing Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Component Providing Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Vendor Name"; "Vendor Name")
                {
                }
                field("Vendor Component Location Code"; "Vendor Component Location Code")
                {
                }
                field("Shipment Date"; "Shipment Date")
                {
                }
                field("Providing Registered"; "Providing Registered")
                {
                }
            }
        }
    }

    actions
    {
    }
}

