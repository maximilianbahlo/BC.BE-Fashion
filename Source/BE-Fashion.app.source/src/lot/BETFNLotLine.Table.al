/// <summary>
/// [lot]
/// Modules: 
/// </summary>
table 5079212 "BET FN Lot Line"
{
    // BEDAV   USC 06.08.12 - Feld 15 Size Line No. angelegt
    // BEDAV   USC 15.10.15 - Anpassungen an neues Farbdatenmodell
    // BEDAV   THK 14.04.16 - Ticket 665: Anpassung Lot-Datenmodell -> Tabelle wird nur noch temp. genutzt
    // Beterna ROP 11.06.18 - #1141: Field 30..49 --> 101..120, New Fields: 121..140

    Caption = 'Lot Line';
    DataCaptionFields = "Item No.", "Lot Code";
    DrillDownPageID = "BET FN Lot Line Subpage";
    LookupPageID = "BET FN Lot Line Subpage";
    DataClassification = CustomerContent;

    fields
    {
        field(3; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            NotBlank = true;
            TableRelation = Item;
        }
        field(4; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
            NotBlank = true;
        }
        field(5; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            OptionCaption = 'Colour,Size';
            OptionMembers = Colour,Size;
        }
        field(6; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(7; "Packing Units"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Packing Units';
        }
        field(8; "Lot Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Code';
            NotBlank = true;
        }
        field(9; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = field("Item No."));
        }
        field(10; Text; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Text';
        }
        field(11; "Unit Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Cost';
        }
        field(12; "Gross Sales Price"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Gross Sales Price';
        }
        field(13; "Vendor Item No."; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            Description = 'Fashion Code20 -> Code35';
        }
        field(15; "Size Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Size Run Colour Loc';
            Description = 'Fashion USC 06.08.12';
        }
        field(60; "Qty. per Lot Colour"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. per Lot Colour';
            DecimalPlaces = 0 : 3;
        }
        field(61; "Quantity per Lot"; Decimal)
        {

            CalcFormula = sum("BET FN Lot Line"."Qty. per Lot Colour" WHERE("Item No." = FIELD("Item No."),
                                                                      "Lot Code" = field("Lot Code"),
                                                                      "Line Type" = CONST(Colour)));
            Caption = 'Quantity per Lot';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
        }
        field(62; "Amount per Lot Colour"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Amount per Lot Colour';
        }
        field(63; "Sales Amount per Lot"; Decimal)
        {

            AutoFormatType = 2;
            BlankZero = true;
            CalcFormula = Sum("BET FN Lot Line"."Amount per Lot Colour" where("Item No." = FIELD("Item No."),
                                                                        "Lot Code" = field("Lot Code"),
                                                                        "Line Type" = const(Colour)));
            Caption = 'Sales Amount per Lot';
            Editable = false;
            FieldClass = FlowField;
        }
        field(65; "Total Quantity (Colour,Base)"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
            Description = 'BEDAV THK 14.04.16 Caption geändert';
        }
        field(66; "Sales Amount (Colour,Base)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Sales Amount (Colour,Base)';
        }
        field(68; "Purchase Amount (Colour,Base)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Purchase Amount (Colour,Base)';
        }
        field(72; "Unit Price"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Unit Price';
        }
        field(101; "Field 1"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 1';
        }
        field(102; "Field 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 2';
        }
        field(103; "Field 3"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 3';
        }
        field(104; "Field 4"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 4';
        }
        field(105; "Field 5"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 5';
        }
        field(106; "Field 6"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 6';
        }
        field(107; "Field 7"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 7';
        }
        field(108; "Field 8"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 8';
        }
        field(109; "Field 9"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 9';
        }
        field(110; "Field 10"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 10';
        }
        field(111; "Field 11"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 11';
        }
        field(112; "Field 12"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 12';
        }
        field(113; "Field 13"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 13';
        }
        field(114; "Field 14"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 14';
        }
        field(115; "Field 15"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 15';
        }
        field(116; "Field 16"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 16';
        }
        field(117; "Field 17"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 17';
        }
        field(118; "Field 18"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 18';
        }
        field(119; "Field 19"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 19';
        }
        field(120; "Field 20"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 20';
        }
        field(121; "Field 21"; Code[10])
        {

            Caption = 'Size 21';
            DataClassification = CustomerContent;
        }
        field(122; "Field 22"; Code[10])
        {

            Caption = 'Size 22';
            DataClassification = CustomerContent;
        }
        field(123; "Field 23"; Code[10])
        {

            Caption = 'Size 23';
            DataClassification = CustomerContent;
        }
        field(124; "Field 24"; Code[10])
        {

            Caption = 'Size 24';
            DataClassification = CustomerContent;
        }
        field(125; "Field 25"; Code[10])
        {

            Caption = 'Size 25';
            DataClassification = CustomerContent;
        }
        field(126; "Field 26"; Code[10])
        {

            Caption = 'Size 26';
            DataClassification = CustomerContent;
        }
        field(127; "Field 27"; Code[10])
        {

            Caption = 'Size 27';
            DataClassification = CustomerContent;
        }
        field(128; "Field 28"; Code[10])
        {

            Caption = 'Size 28';
            DataClassification = CustomerContent;
        }
        field(129; "Field 29"; Code[10])
        {

            Caption = 'Size 29';
            DataClassification = CustomerContent;
        }
        field(130; "Field 30"; Code[10])
        {

            Caption = 'Size 30';
            DataClassification = CustomerContent;
        }
        field(131; "Field 31"; Code[10])
        {

            Caption = 'Size 31';
            DataClassification = CustomerContent;
        }
        field(132; "Field 32"; Code[10])
        {

            Caption = 'Size 32';
            DataClassification = CustomerContent;
        }
        field(133; "Field 33"; Code[10])
        {

            Caption = 'Size 33';
            DataClassification = CustomerContent;
        }
        field(134; "Field 34"; Code[10])
        {

            Caption = 'Size 34';
            DataClassification = CustomerContent;
        }
        field(135; "Field 35"; Code[10])
        {

            Caption = 'Size 35';
            DataClassification = CustomerContent;
        }
        field(136; "Field 36"; Code[10])
        {

            Caption = 'Size 36';
            DataClassification = CustomerContent;
        }
        field(137; "Field 37"; Code[10])
        {

            Caption = 'Size 37';
            DataClassification = CustomerContent;
        }
        field(138; "Field 38"; Code[10])
        {

            Caption = 'Size 38';
            DataClassification = CustomerContent;
        }
        field(139; "Field 39"; Code[10])
        {

            Caption = 'Size 39';
            DataClassification = CustomerContent;
        }
        field(140; "Field 40"; Code[10])
        {

            Caption = 'Size 40';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Item No.", "Lot Code", "Line No.")
        {
            Clustered = true;
            SumIndexFields = "Packing Units", "Qty. per Lot Colour", "Amount per Lot Colour";
        }
        key(Key2; "Item No.", "Line Type", "Lot Code", Colour)
        {
            SumIndexFields = "Packing Units", "Qty. per Lot Colour", "Amount per Lot Colour", "Total Quantity (Colour,Base)", "Sales Amount (Colour,Base)";
        }
    }

    fieldgroups
    {
    }
}

