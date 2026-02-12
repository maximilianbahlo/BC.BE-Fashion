table 5581077 "BET FN Whse. Receipt P. Line"
{
    Caption = 'Warehouse Receipt Package Line';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }

        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }

        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the number of the item that was packaged.';
        }

        field(4; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the variant of the item that was packaged.';
        }

        field(5; Colour; Code[35])
        {
            Caption = 'Colour';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the colour of the item that was packaged.';
        }

        field(6; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the size run of the item that was packaged.';
        }

        field(7; Size; Code[10])
        {
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the size of the item that was packaged.';
        }

        field(8; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the number 2 of the item that was packaged.';
        }

        field(9; "Purchase Order No."; Code[20])
        {
            Caption = 'Purchase Order No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies which order this item belongs to.';
        }

        field(10; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the quantity of the item in the package.';
        }

        field(11; Status; Enum "BET FN Whse. Receipt P. Status")
        {
            Caption = 'Status';
        }

        field(12; "Whse. Receipt Freight No."; Code[20])
        {
            Caption = 'Whse. Receipt Freight No.';
            TableRelation = "BET FN Whse. Rcpt. Freight H.";
        }

        field(13; "Whse. Receipt No."; Code[20])
        {
            Caption = 'Whse. Receipt No.';
            TableRelation = "Warehouse Receipt Header";
        }

        field(14; "Whse. Receipt Line No."; Integer)
        {
            Caption = 'Whse. Receipt Line No.';
        }

        field(15; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("Item No."));
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }

        key(Key2; "Purchase Order No.", "Item No.", "Variant Code", Status)
        {

        }
    }
}