table 5581064 "BET FN Package Preacqu. Lot"
{
    Caption = 'Package Preacquisition Lot';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Package Pre. Lots";
    DrillDownPageId = "BET FN Package Pre. Lots";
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

        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }

        field(3; "Lot Code"; Code[20])
        {
            Caption = 'Lot Code';
            TableRelation = "BET FN Lot Header"."Lot Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Lot code of the item to pack.';
        }

        field(4; "Qty. per Package Unit"; Decimal)
        {
            Caption = 'Qty. per Package Unit';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the quantity of items per package.';
        }

        field(5; "Purchase Order Quantity"; Decimal)
        {
            Caption = 'Purchase Order Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the total quantity of the item lot to pack of all assigned purchase orders.';
        }

        field(6; "No. of Lots"; Integer)
        {
            Caption = 'No. of Lots';
            ToolTip = 'Specifies which no. of lots should be used per package.';
        }

        field(7; "Quantity to Pack"; Decimal)
        {
            Caption = 'Quantity to Pack';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the total quantity to pack based on the order quantity for this item lot.';
        }

        field(8; "Quantity Packed"; Decimal)
        {
            Caption = 'Quantity Packed';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the total quantity already packaged for this item lot.';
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