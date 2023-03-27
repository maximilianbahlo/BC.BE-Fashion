/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
table 5079334 "BET FN Price Notif. Buffer"
{
    Caption = 'Price Notification Entry';
    DataClassification = CustomerContent;
    TableType = Temporary;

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
            Caption = 'No.';
            TableRelation = Item;
        }
        field(5; "Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(6; Inventory; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Inventory';
            DecimalPlaces = 0 : 5;
        }
        field(7; "Transfer Inventory"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Transfer Inventory';
            DecimalPlaces = 0 : 5;
        }
        field(8; "Current Gross Sales Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Current Gross Sales Price';
        }
        field(9; "New Gross Sales Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'New Gross Sales Price';
        }
        field(10; Status; Enum "BET FN Price Mgt Status")
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
        }
        field(11; Indentation; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Indentation';
        }
        field(12; "Line Type"; Enum "BET FN Price Mgt Line Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
        }
        field(13; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(14; "Source Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Entry No.';
        }
        field(15; "Item No. 2"; Code[20])
        {
            CalcFormula = Lookup(Item."No. 2" WHERE("No." = FIELD("Item No.")));
            Caption = 'No. 2';
            Editable = false;
            FieldClass = FlowField;
        }
        field(16; "Reduction Date"; Date)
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
    }
}

