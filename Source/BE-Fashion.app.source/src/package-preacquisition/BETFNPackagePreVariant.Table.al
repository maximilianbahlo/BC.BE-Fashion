table 5581068 "BET FN Package Pre. Variant"
{
    Caption = 'Package Preacquisition Variant';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Package Pre. Variants";
    DrillDownPageId = "BET FN Package Pre. Variants";

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = CustomerContent;
        }

        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            DataClassification = CustomerContent;
        }

        field(3; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            DataClassification = CustomerContent;
        }

        field(4; Colour; Code[35])
        {
            Caption = 'Colour';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            DataClassification = CustomerContent;
        }

        field(5; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            DataClassification = CustomerContent;
        }

        field(6; Size; Code[10])
        {
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            DataClassification = CustomerContent;
        }

        field(7; "Size Run Group"; Code[10])
        {
            Caption = 'Size Run Group';
            TableRelation = "BET FN Size Run Group";
            DataClassification = CustomerContent;
        }

        field(8; "Size Run Sequence"; Integer)
        {
            Caption = 'Size Run Sequence';
            DataClassification = CustomerContent;
        }

        field(9; "Size Sequence"; Integer)
        {
            Caption = 'Size Sequence';
            DataClassification = CustomerContent;
        }

        field(10; "Quantity to Pack"; Decimal)
        {
            Caption = 'Quantity to Pack';
            DecimalPlaces = 0 : 5;
            DataClassification = CustomerContent;
        }

        field(11; "Quantity Packed"; Decimal)
        {
            Caption = 'Quantity Packed';
            DecimalPlaces = 0 : 5;
            DataClassification = CustomerContent;
        }

        field(12; "Purchase Order Quantity"; Decimal)
        {
            Caption = 'Purchase Order Quantity';
            DecimalPlaces = 0 : 5;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Item No.", "Variant Code")
        {
            Clustered = true;
        }

        key(Key2; "Document No.", Colour, "Size Run Sequence", "Size Run", "Size Sequence", Size)
        {

        }
    }
}