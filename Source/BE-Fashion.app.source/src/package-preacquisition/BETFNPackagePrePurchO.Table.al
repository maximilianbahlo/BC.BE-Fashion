table 5581065 "BET FN Package Pre. Purch. O."
{
    Caption = 'Package Preacquisition Purchase Orders';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }

        field(2; "Purchase Order No."; Code[20])
        {
            Caption = 'Purchase Order No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
        }

        field(3; "Purchase Order Quantity"; Decimal)
        {
            Caption = 'Purchase Order Quantity';
            DecimalPlaces = 0 : 5;
        }

        field(4; Transfer; Boolean)
        {
            Caption = 'Transfer';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Purchase Order No.")
        {
            Clustered = true;
        }
    }
}