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
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(2; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN Posted Price Mgt Header";
        }
        field(3; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(4; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(5; "Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(6; "Location Name"; Text[100])
        {
            CalcFormula = Lookup(Location.Name WHERE(Code = FIELD("Location Code")));
            Caption = 'Location Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7; Inventory; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Inventory';
            DecimalPlaces = 0 : 5;
        }
        field(8; "Transfer Inventory"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Transfer Inventory';
            DecimalPlaces = 0 : 5;
        }
        field(9; "Current Gross Sales Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Current Gross Sales Price';
        }
        field(10; "New Gross Sales Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'New Gross Sales Price';
        }
        field(11; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD("Colour Code")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; Status; Enum "BET FN Price Mgt Status")
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
        }
        field(13; "Reduction Date"; Date)
        {
            DataClassification = CustomerContent;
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

