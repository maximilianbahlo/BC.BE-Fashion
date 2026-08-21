page 5232597 "BET FN Location Details"
{
    Caption = 'Location Details';
    PageType = CardPart;
    ApplicationArea = All;
    SourceTable = Location;
    Extensible = true;
    Editable = false;
    Permissions = tabledata "Location" = r;

    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                Caption = 'General';
                field("BET FN Main Warehouse"; Rec."BET FN Main Warehouse")
                { }

                field("BET FN Advice Location"; Rec."BET FN Advice Location")
                { }

                field("BET FN Shop"; Rec."BET FN Shop")
                { }

                field("Use As In-Transit"; Rec."Use As In-Transit")
                { }

                field("BET FN Consignment Location"; Rec."BET FN Consignment Location")
                { }

                field("BET FN Shadow Location"; Rec."BET FN Shadow Location")
                { }
            }
        }
    }
}