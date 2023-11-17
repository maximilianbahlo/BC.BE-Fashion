table 5581064 "BET FN Package Preacqu. Lot"
{
    Caption = 'Package Preacquisition Lot';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Package Pre. Lots";
    DrillDownPageId = "BET FN Package Pre. Lots";

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }

        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }

        field(3; "Lot Code"; Code[20])
        {
            Caption = 'Lot Code';
            TableRelation = "BET FN Lot Header"."Lot Code" where("Item No." = field("Item No."));
        }

        field(4; "Qty. per Package Unit"; Decimal)
        {
            Caption = 'Qty. per Package Unit';
            DecimalPlaces = 0 : 5;
        }

        field(5; "Purchase Order Quantity"; Decimal)
        {
            Caption = 'Purchase Order Quantity';
            DecimalPlaces = 0 : 5;
        }

        field(6; "No. of Lots"; Integer)
        {
            Caption = 'No. of Lots';
        }

        field(7; "Quantity to Pack"; Decimal)
        {
            Caption = 'Quantity to Pack';
            DecimalPlaces = 0 : 5;
        }

        field(8; "Quantity Packed"; Decimal)
        {
            Caption = 'Quantity Packed';
            DecimalPlaces = 0 : 5;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Item No.", "Lot Code")
        {
            Clustered = true;
        }
    }
}