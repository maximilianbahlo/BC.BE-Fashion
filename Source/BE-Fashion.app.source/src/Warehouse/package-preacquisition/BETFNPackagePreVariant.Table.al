table 5581068 "BET FN Package Pre. Variant"
{
    Caption = 'Package Preacquisition Variant';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Package Pre. Variants";
    DrillDownPageId = "BET FN Package Pre. Variants";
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
            ToolTip = 'Specifies the number of the item to pack.';
        }

        field(3; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the variant of the item to pack.';
        }

        field(4; Colour; Code[35])
        {
            Caption = 'Colour';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the colour of the item to pack.';
        }

        field(5; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the size run of the item to pack.';
        }

        field(6; Size; Code[10])
        {
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the size of the item to pack.';
        }

        field(7; "Size Run Group"; Code[10])
        {
            Caption = 'Size Run Group';
            TableRelation = "BET FN Size Run Group";
            ToolTip = 'Specifies the the Size Run Group where the size run belongs to.';
        }

        field(8; "Size Run Sequence"; Integer)
        {
            Caption = 'Size Run Sequence';
            ToolTip = 'Specifies the Sequence of the Size Run.';
        }

        field(9; "Size Sequence"; Integer)
        {
            Caption = 'Size Sequence';
            ToolTip = 'Specifies the Sequence of the Size.';
        }

        field(10; "Quantity to Pack"; Decimal)
        {
            Caption = 'Quantity to Pack';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the total quantity to pack based on the order quantity.';
        }

        field(11; "Quantity Packed"; Decimal)
        {
            Caption = 'Quantity Packed';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the total quantity already packaged.';
        }

        field(12; "Purchase Order Quantity"; Decimal)
        {
            Caption = 'Purchase Order Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the total quantity to pack of all assigned purchase orders.';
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