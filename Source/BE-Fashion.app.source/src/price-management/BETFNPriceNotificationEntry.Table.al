/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
table 5079319 "BET FN Price Notif. Entry"
{
    Caption = 'Price Notification Entry';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Posted Price Mgt Header";
        }
        field(3; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(5; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(6; "Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("Location Code")));
            Caption = 'Location Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7; Inventory; Decimal)
        {
            BlankZero = true;
            Caption = 'Inventory';
            DecimalPlaces = 0 : 5;
        }
        field(8; "Transfer Inventory"; Decimal)
        {
            BlankZero = true;
            Caption = 'Transfer Inventory';
            DecimalPlaces = 0 : 5;
        }
        field(9; "Current Gross Sales Price"; Decimal)
        {
            Caption = 'Current Gross Sales Price';
        }
        field(10; "New Gross Sales Price"; Decimal)
        {
            Caption = 'New Gross Sales Price';
        }
        field(11; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field("Colour Code")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; Status; Enum "BET FN Price Mgt Status")
        {
            Caption = 'Status';
        }
        field(13; "Reduction Date"; Date)
        {
            Caption = 'Reduction Date';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Document No.", "Location Code", "Item No.", "Colour Code", Status)
        {
        }
    }
}

