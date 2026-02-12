table 5581069 "BET FN Package Preacqu. Matrix"
{
    Caption = 'Package Preacquisition Matrix';
    DataClassification = CustomerContent;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    TableType = Temporary;
    Access = Public;

    fields
    {
        field(1; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }

        field(2; "Line Type"; Enum "BET FN Package P. M. Line Type")
        {
            Caption = 'Line Type';
        }

        field(3; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies which type of information the line shows.';
        }

        field(4; "No. of Packages"; Integer)
        {
            Caption = 'No. of Packages';
            BlankZero = true;
            ToolTip = 'Specifies how many of these packages are assigned to this preacquisition.';
        }

        field(5; "Total Quantity"; Decimal)
        {
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
            BlankZero = true;
            ToolTip = 'Specifies which total quantity these packages have.';
        }

        field(6; Lenght; Decimal)
        {
            Caption = 'Length';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies which default length the packages should have in cm.';
        }

        field(7; Width; Decimal)
        {
            Caption = 'Width';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies which default width the packages should have in cm.';
        }

        field(8; Height; Decimal)
        {
            Caption = 'Height';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies which default height the packages should have in cm.';
        }

        field(9; "Net Weight"; Decimal)
        {
            Caption = 'Net Weight';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies which net weight the packages should have in kg.';
        }

        field(10; "Gross Weight"; Decimal)
        {
            Caption = 'Gross Weight';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies which gross weight the packages should have in kg.';
        }

        field(11; "Internal Package No."; Integer)
        {
            Caption = 'Internal Package No.';
        }

        field(12; "Package Preacquisition No."; Code[20])
        {
            Caption = 'Package Preacquisition No.';
            TableRelation = "BET FN Package Preacqu. Header";
        }

        field(13; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }

        field(14; Colour; Code[35])
        {
            Caption = 'Colour';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the colour of the matrix line.';
        }

        field(15; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the size run of the matrix line.';
        }

        field(16; "Line No. P. Order Qty."; Integer)
        {
            Caption = 'Line No. P. Order Qty.';
        }

        field(17; "Line No. Qty. to Pack"; Integer)
        {
            Caption = 'Line No. Qty. to Pack';
        }

        field(18; "Line No. Outst. Qty. to Pack"; Integer)
        {
            Caption = 'Line No. Outst. Qty. to Pack';
        }

        field(19; "Line No. Qty. Packed"; Integer)
        {
            Caption = 'Line No. Qty. Packed';
        }

        field(20; "Field 1"; Decimal)
        {
            Caption = 'Field 1';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies the value of the Field 1 field.';
        }

        field(21; "Field 2"; Decimal)
        {
            Caption = 'Field 2';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies the value of the Field 2 field.';
        }

        field(22; "Field 3"; Decimal)
        {
            Caption = 'Field 3';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies the value of the Field 3 field.';
        }

        field(23; "Field 4"; Decimal)
        {
            Caption = 'Field 4';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies the value of the Field 4 field.';
        }

        field(24; "Field 5"; Decimal)
        {
            Caption = 'Field 5';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies the value of the Field 5 field.';
        }

        field(25; "Field 6"; Decimal)
        {
            Caption = 'Field 6';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies the value of the Field 6 field.';
        }

        field(26; "Field 7"; Decimal)
        {
            Caption = 'Field 7';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies the value of the Field 7 field.';
        }

        field(27; "Field 8"; Decimal)
        {
            Caption = 'Field 8';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies the value of the Field 8 field.';
        }

        field(28; "Field 9"; Decimal)
        {
            Caption = 'Field 9';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies the value of the Field 9 field.';
        }

        field(29; "Field 10"; Decimal)
        {
            Caption = 'Field 10';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies the value of the Field 10 field.';
        }

        field(30; "Field 11"; Decimal)
        {
            Caption = 'Field 11';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies the value of the Field 11 field.';
        }

        field(31; "Field 12"; Decimal)
        {
            Caption = 'Field 12';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies the value of the Field 12 field.';
        }

        field(32; "Field 13"; Decimal)
        {
            Caption = 'Field 13';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies the value of the Field 13 field.';
        }

        field(33; "Field 14"; Decimal)
        {
            Caption = 'Field 14';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies the value of the Field 14 field.';
        }

        field(34; "Field 15"; Decimal)
        {
            Caption = 'Field 15';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies the value of the Field 15 field.';
        }

        field(35; "Field 16"; Decimal)
        {
            Caption = 'Field 16';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies the value of the Field 16 field.';
        }

        field(36; "Field 17"; Decimal)
        {
            Caption = 'Field 17';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies the value of the Field 17 field.';
        }

        field(37; "Field 18"; Decimal)
        {
            Caption = 'Field 18';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies the value of the Field 18 field.';
        }

        field(38; "Field 19"; Decimal)
        {
            Caption = 'Field 19';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies the value of the Field 19 field.';
        }

        field(39; "Field 20"; Decimal)
        {
            Caption = 'Field 20';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
            ToolTip = 'Specifies the value of the Field 20 field.';
        }

        field(40; "Lot Code"; Code[20])
        {
            Caption = 'Lot Code';
            TableRelation = "BET FN Lot Header"."Lot Code" where("Item No." = field("Item No."));
        }

        field(41; "Size Run Group"; Code[10])
        {
            Caption = 'Size Run Group';
            TableRelation = "BET FN Size Run Group";
        }

        field(42; "Size Run Sequence"; Integer)
        {
            Caption = 'Size Run Sequence';
        }

        field(43; Sequence; Integer)
        {
            Caption = 'Sequence';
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