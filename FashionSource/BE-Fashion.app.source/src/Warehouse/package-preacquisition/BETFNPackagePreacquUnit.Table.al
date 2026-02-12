table 5581067 "BET FN Package Preacqu. Unit"
{
    Caption = 'Package Preacquisition Unit';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Package Pre. Units";
    DrillDownPageId = "BET FN Package Pre. Units";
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

        field(3; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the size run of the item to pack.';
        }

        field(4; Size; Code[10])
        {
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the size of the item to pack.';
        }

        field(5; "Qty. per Package Unit"; Decimal)
        {
            Caption = 'Qty. per Package Unit';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies which quantity of items in this size should be used per package.';
        }

        field(6; "Purchase Order Quantity"; Decimal)
        {
            Caption = 'Purchase Order Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the total quantity of the item sizes to pack of all assigned purchase orders.';
        }

        field(7; "Size Sequence"; Integer)
        {
            Caption = 'Size Sequence';
        }

        field(8; "Quantity to Pack"; Decimal)
        {
            Caption = 'Quantity to Pack';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the total quantity to pack based on the order quantity for this size.';
        }

        field(9; "Quantity Packed"; Decimal)
        {
            Caption = 'Quantity Packed';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the total quantity already packaged for this size.';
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