table 5581063 "BET FN Package Preacqu. Line"
{
    Caption = 'Package Preacquisition Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }

        field(2; "Internal Package No."; Integer)
        {
            Caption = 'Internal Package No.';
        }

        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }

        field(4; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }

        field(5; Colour; Code[35])
        {
            Caption = 'Colour';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }

        field(6; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }

        field(7; Size; Code[10])
        {
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }

        field(8; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
        }

        field(9; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
        }

        field(10; "Size Run Group"; Code[10])
        {
            Caption = 'Size Run Group';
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