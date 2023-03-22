table 5581072 "BET FN Package Pre. S. B. Line"
{
    Caption = 'Package Preacquisition Scan Buffer Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
        }

        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = CustomerContent;
            TableRelation = Item;
        }

        field(3; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            DataClassification = CustomerContent;
        }

        field(4; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            DataClassification = CustomerContent;
            TableRelation = "Item Variant" where("Item No." = field("Item No."));
        }

        field(5; Colour; Code[35])
        {
            Caption = 'Colour';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }

        field(6; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }

        field(7; Size; Code[10])
        {
            Caption = 'Size';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }

        field(8; "EAN Code"; Code[20])
        {
            Caption = 'EAN Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN EAN".Code where("Item No." = field("Item No."), "Variant Code" = field("Variant Code"));
        }

        field(9; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
    }

    keys
    {
        key(Key1; "Line No.")
        {
            Clustered = true;
        }
    }
}