/// <summary>
/// [helper]
/// Modules: 
/// </summary>
table 5079202 "BET FN Matrix Buffer"
{
    // BEDAV   USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV   THK 30.12.15 - Felder 15 und 16 hinzugefügt
    // BEDAV   THK 14.04.16 - "Lot Type": Options an "Lot Header" angepasst
    // Beterna ROP 11.06.18 - #1141, Fields 1021..1040
    // Beterna ROP 26.06.18 - #1139, Option "Line Type" erweitert ("Reference Size")

    Caption = 'Matrix Buffer';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(2; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(3; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
            ValidateTableRelation = false;
        }
        field(4; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Total";
        }
        field(5; Price; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Price';
            DecimalPlaces = 2 : 2;
        }
        field(6; "Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Discount %';
            DecimalPlaces = 0 : 5;
            MaxValue = 100;
            MinValue = 0;
        }
        field(7; "Delivery Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Date';
        }
        field(8; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));
        }
        field(9; "Delivery Date 2"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Date 2';
        }
        field(10; "Price 2"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Price 2';
            DecimalPlaces = 2 : 2;
        }
        field(11; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(12; "Description 2"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 2';
        }
        field(13; "Description 3"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 3';
        }
        field(14; Picture; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture';
            Description = 'PDM';
            SubType = Bitmap;
        }
        field(15; "Vendor Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Code';
            Description = 'BEDAV THK 30.12.15';
        }
        field(16; "Vendor Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Description';
            Description = 'BEDAV THK 30.12.15';
        }
        field(501; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            Description = 'Fashion EKM';
            Editable = false;
            OptionCaption = 'Quantity,Size,Total,----------,Price,Quantity to Receive,Total Receipt,Quantity Lot Base,Reference Size';
            OptionMembers = Quantity,Size,Total,Space,Price,"Quantity to Receive","Total Receipt","Quantity Lot Base","Reference Size";
        }
        field(502; "Entry No. Size"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No. Size';
        }
        field(503; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
        }
        field(504; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Editable = false;
        }
        field(505; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
        }
        field(506; "Line Modified"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Modified';
        }
        field(1001; "Field 1"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 1';
        }
        field(1002; "Field 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 2';
        }
        field(1003; "Field 3"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 3';
        }
        field(1004; "Field 4"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 4';
        }
        field(1005; "Field 5"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 5';
        }
        field(1006; "Field 6"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 6';
        }
        field(1007; "Field 7"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 7';
        }
        field(1008; "Field 8"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 8';
        }
        field(1009; "Field 9"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 9';
        }
        field(1010; "Field 10"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 10';
        }
        field(1011; "Field 11"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 11';
        }
        field(1012; "Field 12"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 12';
        }
        field(1013; "Field 13"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 13';
        }
        field(1014; "Field 14"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 14';
        }
        field(1015; "Field 15"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 15';
        }
        field(1016; "Field 16"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 16';
        }
        field(1017; "Field 17"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 17';
        }
        field(1018; "Field 18"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 18';
        }
        field(1019; "Field 19"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 19';
        }
        field(1020; "Field 20"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 20';
        }
        field(1021; "Field 21"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 21';
        }
        field(1022; "Field 22"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 22';
        }
        field(1023; "Field 23"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 23';
        }
        field(1024; "Field 24"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 24';
        }
        field(1025; "Field 25"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 25';
        }
        field(1026; "Field 26"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 26';
        }
        field(1027; "Field 27"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 27';
        }
        field(1028; "Field 28"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 28';
        }
        field(1029; "Field 29"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 29';
        }
        field(1030; "Field 30"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 30';
        }
        field(1031; "Field 31"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 31';
        }
        field(1032; "Field 32"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 32';
        }
        field(1033; "Field 33"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 33';
        }
        field(1034; "Field 34"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 34';
        }
        field(1035; "Field 35"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 35';
        }
        field(1036; "Field 36"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 36';
        }
        field(1037; "Field 37"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 37';
        }
        field(1038; "Field 38"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 38';
        }
        field(1039; "Field 39"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 39';
        }
        field(1040; "Field 40"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 40';
        }
        field(2001; "Quantity Total"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Total';
            DecimalPlaces = 0 : 5;
        }
        field(2002; "Amount Total"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Amount Total';
            DecimalPlaces = 2 : 2;
        }
        field(17; "Lot Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Code';
            Description = 'Fashion EKM';
        }
        field(18; "Lot Quantity"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Number of Lots';
            Description = 'Fashion EKM';
        }
        field(19; "Lot Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Type';
            Description = 'Fashion EKM   BEDAV THK 14.04.16 - Anpassung an "Lot Header"';
            OptionCaption = 'Single Colour,Multi Colour';
            OptionMembers = "Single Colour","Multi Colour";
        }
        field(20; "Lot Exists"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Lot exists';
            Description = 'Fashion EKM';
        }
        field(21; "Entry No. Price"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No. Price';
            Description = 'Fashion EKM';
        }
        field(22; Rest; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Rest';
            Description = 'Fashion EKM';
        }
        field(23; "Origin Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Origin Order No.';
            Description = 'Fashion EKM';
        }
        field(24; "Item No. (Old)"; Code[20])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Item No." WHERE("Item No." = FIELD("Item No."),
                                                                      "Colour Code" = FIELD(Colour)));
            Caption = 'Item No. (Old)';
            Description = 'Fashion EKM';
            Editable = false;
            FieldClass = FlowField;
        }
        field(25; "Item No. Filter"; Code[20])
        {

            Caption = 'Item Filter';
            Description = 'Fashion EKM';
            FieldClass = FlowFilter;
            TableRelation = Item;
        }
        field(26; "Date Filter Txt"; Text[30])
        {

            Caption = 'Date Filter';
            Description = 'Fashion EKM';
            FieldClass = FlowFilter;
        }
        field(27; "Item Colour Filter"; Code[35])
        {

            Caption = 'Colour Filter';
            Description = 'Fashion EKM BEDAV USC 15.10.15 Code10 => Code35';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(28; "Size Run Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Group';
            Description = 'Fashion EKM';
        }
        field(29; "Statistic Colour Code"; Code[10])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Statistic Colour Code" WHERE("Item No." = FIELD("Item No."),
                                                                                   "Colour Code" = FIELD(Colour)));
            Caption = 'Statistic Colour Code';
            Description = 'BEDAV USC 15.10.15';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", Colour, "Size Run", "Delivery Date")
        {
        }
        key(Key3; "Item No.", "Lot Code")
        {
        }
        key(Key4; "Item No.", "Size Run", Colour)
        {
        }
    }

    fieldgroups
    {
    }
}

