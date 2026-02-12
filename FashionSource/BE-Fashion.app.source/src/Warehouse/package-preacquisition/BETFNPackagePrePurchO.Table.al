table 5581065 "BET FN Package Pre. Purch. O."
{
    Caption = 'Package Preacquisition Purchase Orders';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Package Pre. P. Orders";
    DrillDownPageId = "BET FN Package Pre. P. Orders";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the number of the assigned document.';
        }

        field(2; "Purchase Order No."; Code[20])
        {
            Caption = 'Purchase Order No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies the number of the purchase order assigned to the document.';
        }

        field(3; "Purchase Order Quantity"; Decimal)
        {
            Caption = 'Purchase Order Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the outstanding quantity of the purchase order at the moment of assignment.';
        }

        field(4; Transfer; Boolean)
        {
            Caption = 'Transfer';
            ToolTip = 'Specifies whether this purchase order is to be assigned to the document.';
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