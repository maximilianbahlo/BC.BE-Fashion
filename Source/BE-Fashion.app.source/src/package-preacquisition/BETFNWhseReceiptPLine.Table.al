table 5581077 "BET FN Whse. Receipt P. Line"
{
    Caption = 'Warehouse Receipt Package Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = CustomerContent;
        }

        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
        }

        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            DataClassification = CustomerContent;
        }

        field(4; "Variant Code"; code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            DataClassification = CustomerContent;
        }

        field(5; Colour; Code[35])
        {
            Caption = 'Colour';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            DataClassification = CustomerContent;
        }

        field(6; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            DataClassification = CustomerContent;
        }

        field(7; Size; Code[10])
        {
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            DataClassification = CustomerContent;
        }

        field(8; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            DataClassification = CustomerContent;
        }

        field(9; "Purchase Order No."; Code[20])
        {
            Caption = 'Purchase Order No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
            DataClassification = CustomerContent;
        }

        field(10; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            DataClassification = CustomerContent;
        }

        field(11; Status; Enum "BET FN Whse. Receipt P. Status")
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
        }

        field(12; "Whse. Receipt Freight No."; Code[20])
        {
            Caption = 'Whse. Receipt Freight No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Whse. Rcpt. Freight H.";
        }

        field(13; "Whse. Receipt No."; Code[20])
        {
            Caption = 'Whse. Receipt No.';
            DataClassification = CustomerContent;
            TableRelation = "Warehouse Receipt Header";
        }

        field(14; "Whse. Receipt Line No."; Integer)
        {
            Caption = 'Whse. Receipt Line No.';
            DataClassification = CustomerContent;
        }

        field(15; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            DataClassification = CustomerContent;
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