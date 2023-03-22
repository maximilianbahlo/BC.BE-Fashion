table 5581067 "BET FN Package Preacqu. Unit"
{
    Caption = 'Package Preacquisition Unit';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Package Pre. Units";
    DrillDownPageId = "BET FN Package Pre. Units";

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
            DataClassification = CustomerContent;
            TableRelation = Item;
        }

        field(3; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }

        field(4; "Size"; Code[10])
        {
            Caption = 'Size';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }

        field(5; "Qty. per Package Unit"; Decimal)
        {
            Caption = 'Qty. per Package Unit';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }

        field(6; "Purchase Order Quantity"; Decimal)
        {
            Caption = 'Purchase Order Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }

        field(7; "Size Sequence"; Integer)
        {
            Caption = 'Size Sequence';
            DataClassification = CustomerContent;
        }

        field(8; "Quantity to Pack"; Decimal)
        {
            Caption = 'Quantity to Pack';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }

        field(9; "Quantity Packed"; Decimal)
        {
            Caption = 'Quantity Packed';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Item No.", "Size Run", Size)
        {
            Clustered = true;
        }
    }
}