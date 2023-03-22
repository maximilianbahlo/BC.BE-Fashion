table 5581063 "BET FN Package Preacqu. Line"
{
    Caption = 'Package Preacquisition Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = CustomerContent;
        }

        field(2; "Internal Package No."; Integer)
        {
            Caption = 'Internal Package No.';
            DataClassification = CustomerContent;
        }

        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = CustomerContent;
            TableRelation = Item;
        }

        field(4; "Variant Code"; code[10])
        {
            Caption = 'Variant Code';
            DataClassification = CustomerContent;
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }

        field(5; Colour; code[35])
        {
            Caption = 'Colour';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }

        field(6; "Size Run"; code[10])
        {
            Caption = 'Size Run';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }

        field(7; Size; code[10])
        {
            Caption = 'Size';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }

        field(8; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }

        field(9; "Item No. 2"; code[20])
        {
            Caption = 'Item No. 2';
            DataClassification = CustomerContent;
        }

        field(10; "Size Run Group"; Code[10])
        {
            Caption = 'Size Run Group';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Size Run Group";
        }
    }

    keys
    {
        key(Key1; "Document No.", "Internal Package No.", "Item No.", "Variant Code")
        {
            Clustered = true;
        }
    }
}