table 5581069 "BET FN Package Preacqu. Matrix"
{
    Caption = 'Package Preacquisition Matrix';
    DataClassification = CustomerContent;
    TableType = Temporary;

    fields
    {
        field(1; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
        }

        field(2; "Line Type"; Enum "BET FN Package P. M. Line Type")
        {
            Caption = 'Line Type';
            DataClassification = CustomerContent;
        }

        field(3; Description; Text[50])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }

        field(4; "No. of Packages"; Integer)
        {
            Caption = 'No. of Packages';
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(5; "Total Quantity"; Decimal)
        {
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(6; Lenght; Decimal)
        {
            Caption = 'Length';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(7; Width; Decimal)
        {
            Caption = 'Width';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(8; Height; Decimal)
        {
            Caption = 'Height';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(9; "Net Weight"; Decimal)
        {
            Caption = 'Net Weight';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(10; "Gross Weight"; Decimal)
        {
            Caption = 'Gross Weight';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(11; "Internal Package No."; Integer)
        {
            Caption = 'Internal Package No.';
            DataClassification = CustomerContent;
        }

        field(12; "Package Preacquisition No."; Code[20])
        {
            Caption = 'Package Preacquisition No.';
            TableRelation = "BET FN Package Preacqu. Header";
            DataClassification = CustomerContent;
        }

        field(13; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            DataClassification = CustomerContent;
        }

        field(14; Colour; code[35])
        {
            Caption = 'Colour';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            DataClassification = CustomerContent;
        }

        field(15; "Size Run"; code[10])
        {
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            DataClassification = CustomerContent;
        }

        field(16; "Line No. P. Order Qty."; Integer)
        {
            Caption = 'Line No. P. Order Qty.';
            DataClassification = CustomerContent;
        }

        field(17; "Line No. Qty. to Pack"; Integer)
        {
            Caption = 'Line No. Qty. to Pack';
            DataClassification = CustomerContent;
        }

        field(18; "Line No. Outst. Qty. to Pack"; Integer)
        {
            Caption = 'Line No. Outst. Qty. to Pack';
            DataClassification = CustomerContent;
        }

        field(19; "Line No. Qty. Packed"; Integer)
        {
            Caption = 'Line No. Qty. Packed';
            DataClassification = CustomerContent;
        }

        field(20; "Field 1"; Decimal)
        {
            Caption = 'Field 1';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(21; "Field 2"; Decimal)
        {
            Caption = 'Field 2';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(22; "Field 3"; Decimal)
        {
            Caption = 'Field 3';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(23; "Field 4"; Decimal)
        {
            Caption = 'Field 4';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(24; "Field 5"; Decimal)
        {
            Caption = 'Field 5';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(25; "Field 6"; Decimal)
        {
            Caption = 'Field 6';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(26; "Field 7"; Decimal)
        {
            Caption = 'Field 7';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(27; "Field 8"; Decimal)
        {
            Caption = 'Field 8';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(28; "Field 9"; Decimal)
        {
            Caption = 'Field 9';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(29; "Field 10"; Decimal)
        {
            Caption = 'Field 10';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(30; "Field 11"; Decimal)
        {
            Caption = 'Field 11';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(31; "Field 12"; Decimal)
        {
            Caption = 'Field 12';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(32; "Field 13"; Decimal)
        {
            Caption = 'Field 13';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(33; "Field 14"; Decimal)
        {
            Caption = 'Field 14';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(34; "Field 15"; Decimal)
        {
            Caption = 'Field 15';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(35; "Field 16"; Decimal)
        {
            Caption = 'Field 16';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(36; "Field 17"; Decimal)
        {
            Caption = 'Field 17';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(37; "Field 18"; Decimal)
        {
            Caption = 'Field 18';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(38; "Field 19"; Decimal)
        {
            Caption = 'Field 19';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(39; "Field 20"; Decimal)
        {
            Caption = 'Field 20';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            DataClassification = CustomerContent;
        }

        field(40; "Lot Code"; Code[20])
        {
            Caption = 'Lot Code';
            TableRelation = "BET FN Lot Header"."Lot Code" where("Item No." = field("Item No."));
            DataClassification = CustomerContent;
        }

        field(41; "Size Run Group"; Code[10])
        {
            Caption = 'Size Run Group';
            TableRelation = "BET FN Size Run Group";
            DataClassification = CustomerContent;
        }

        field(42; "Size Run Sequence"; Integer)
        {
            Caption = 'Size Run Sequence';
            DataClassification = CustomerContent;
        }

        field(43; Sequence; Integer)
        {
            Caption = 'Sequence';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Line No.")
        {
            Clustered = true;
        }

        key(Key2; Sequence, "Line No.")
        {
        }
    }
}