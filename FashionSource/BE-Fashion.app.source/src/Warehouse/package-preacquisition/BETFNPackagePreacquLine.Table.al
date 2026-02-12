table 5581063 "BET FN Package Preacqu. Line"
{
    Caption = 'Package Preacquisition Line';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Package Pre. Items";
    DrillDownPageId = "BET FN Package Pre. Items";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }

        field(2; "Internal Package No."; Integer)
        {
            Caption = 'Internal Package No.';
            ToolTip = 'Specifies the internal No. of the used package dimension.';
        }

        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the number of the item to pack.';
        }

        field(4; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the variant of the item to pack.';
        }

        field(5; Colour; Code[35])
        {
            Caption = 'Colour';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the colour of the item to pack.';
        }

        field(6; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the size run of the item to pack.';
        }

        field(7; Size; Code[10])
        {
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the size of the item to pack.';
        }

        field(8; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the outstanding quantity of the item.';
        }

        field(9; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the number 2 of the item to pack.';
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