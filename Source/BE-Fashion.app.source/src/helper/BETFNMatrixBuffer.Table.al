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
            Caption = 'Entry No.';
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(3; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Colour.';
        }
        field(4; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run.';
        }
        field(5; Price; Decimal)
        {
            BlankZero = true;
            Caption = 'Price';
            DecimalPlaces = 2 : 2;
            ToolTip = 'Specifies the Price.';
        }
        field(6; "Discount %"; Decimal)
        {
            BlankZero = true;
            Caption = 'Discount %';
            DecimalPlaces = 0 : 5;
            MaxValue = 100;
            MinValue = 0;
            ToolTip = 'Specifies the Discount %.';
        }
        field(7; "Delivery Date"; Date)
        {
            Caption = 'Delivery Date';
            ToolTip = 'Specifies the Delivery Date.';
        }
        field(8; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the Location Code.';
        }
        field(9; "Delivery Date 2"; Date)
        {
            Caption = 'Delivery Date 2';
        }
        field(10; "Price 2"; Decimal)
        {
            BlankZero = true;
            Caption = 'Price 2';
            DecimalPlaces = 2 : 2;
        }
        field(11; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Item Description.';
        }
        field(12; "Description 2"; Text[80])
        {
            Caption = 'Description 2';
            ToolTip = 'Specifies the Colour Description.';
        }
        field(13; "Description 3"; Text[80])
        {
            Caption = 'Description 3';
            ToolTip = 'Specifies the Description 3.';
        }
        field(14; Picture; Blob)
        {
            Caption = 'Picture';
            Description = 'PDM';
            Subtype = Bitmap;
            ToolTip = 'Specifies the Picture.';
        }
        field(15; "Vendor Colour Code"; Code[35])
        {
            Caption = 'Vendor Colour Code';
            Description = 'BEDAV THK 30.12.15';
        }
        field(16; "Vendor Colour Description"; Text[50])
        {
            Caption = 'Vendor Colour Description';
            Description = 'BEDAV THK 30.12.15';
        }
        field(501; "Line Type"; Option)
        {
            Caption = 'Line Type';
            Description = 'Fashion EKM';
            Editable = false;
            OptionCaption = 'Quantity,Size,Total,----------,Price,Quantity to Receive,Total Receipt,Quantity Lot Base,Reference Size';
            OptionMembers = Quantity,Size,Total,Space,Price,"Quantity to Receive","Total Receipt","Quantity Lot Base","Reference Size";
            ToolTip = 'Specifies the Line Type.';
        }
        field(502; "Entry No. Size"; Integer)
        {
            Caption = 'Entry No. Size';
        }
        field(503; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Editable = false;
        }
        field(504; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
            Editable = false;
        }
        field(505; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
        }
        field(506; "Line Modified"; Boolean)
        {
            Caption = 'Line Modified';
        }
        field(1001; "Field 1"; Code[10])
        {
            Caption = 'Size 1';
            ToolTip = 'Specifies the Field 1.';
        }
        field(1002; "Field 2"; Code[10])
        {
            Caption = 'Size 2';
            ToolTip = 'Specifies the Field 2.';
        }
        field(1003; "Field 3"; Code[10])
        {
            Caption = 'Size 3';
            ToolTip = 'Specifies the Field 3.';
        }
        field(1004; "Field 4"; Code[10])
        {
            Caption = 'Size 4';
            ToolTip = 'Specifies the Field 4.';
        }
        field(1005; "Field 5"; Code[10])
        {
            Caption = 'Size 5';
            ToolTip = 'Specifies the Field 5.';
        }
        field(1006; "Field 6"; Code[10])
        {
            Caption = 'Size 6';
            ToolTip = 'Specifies the Field 6.';
        }
        field(1007; "Field 7"; Code[10])
        {
            Caption = 'Size 7';
            ToolTip = 'Specifies the Field 7.';
        }
        field(1008; "Field 8"; Code[10])
        {
            Caption = 'Size 8';
            ToolTip = 'Specifies the Field 8.';
        }
        field(1009; "Field 9"; Code[10])
        {
            Caption = 'Size 9';
            ToolTip = 'Specifies the Field 9.';
        }
        field(1010; "Field 10"; Code[10])
        {
            Caption = 'Size 10';
            ToolTip = 'Specifies the Field 10.';
        }
        field(1011; "Field 11"; Code[10])
        {
            Caption = 'Size 11';
            ToolTip = 'Specifies the Field 11.';
        }
        field(1012; "Field 12"; Code[10])
        {
            Caption = 'Size 12';
            ToolTip = 'Specifies the Field 12.';
        }
        field(1013; "Field 13"; Code[10])
        {
            Caption = 'Size 13';
            ToolTip = 'Specifies the Field 13.';
        }
        field(1014; "Field 14"; Code[10])
        {
            Caption = 'Size 14';
            ToolTip = 'Specifies the Field 14.';
        }
        field(1015; "Field 15"; Code[10])
        {
            Caption = 'Size 15';
            ToolTip = 'Specifies the Field 15.';
        }
        field(1016; "Field 16"; Code[10])
        {
            Caption = 'Size 16';
            ToolTip = 'Specifies the Field 16.';
        }
        field(1017; "Field 17"; Code[10])
        {
            Caption = 'Size 17';
            ToolTip = 'Specifies the Field 17.';
        }
        field(1018; "Field 18"; Code[10])
        {
            Caption = 'Size 18';
            ToolTip = 'Specifies the Field 18.';
        }
        field(1019; "Field 19"; Code[10])
        {
            Caption = 'Size 19';
            ToolTip = 'Specifies the Field 19.';
        }
        field(1020; "Field 20"; Code[10])
        {
            Caption = 'Size 20';
            ToolTip = 'Specifies the Field 20.';
        }
        field(1021; "Field 21"; Code[10])
        {
            Caption = 'Size 21';
            ToolTip = 'Specifies the Field 21.';
        }
        field(1022; "Field 22"; Code[10])
        {
            Caption = 'Size 22';
            ToolTip = 'Specifies the Field 22.';
        }
        field(1023; "Field 23"; Code[10])
        {
            Caption = 'Size 23';
            ToolTip = 'Specifies the Field 23.';
        }
        field(1024; "Field 24"; Code[10])
        {
            Caption = 'Size 24';
            ToolTip = 'Specifies the Field 24.';
        }
        field(1025; "Field 25"; Code[10])
        {
            Caption = 'Size 25';
            ToolTip = 'Specifies the Field 25.';
        }
        field(1026; "Field 26"; Code[10])
        {
            Caption = 'Size 26';
            ToolTip = 'Specifies the Field 26.';
        }
        field(1027; "Field 27"; Code[10])
        {
            Caption = 'Size 27';
            ToolTip = 'Specifies the Field 27.';
        }
        field(1028; "Field 28"; Code[10])
        {
            Caption = 'Size 28';
            ToolTip = 'Specifies the Field 28.';
        }
        field(1029; "Field 29"; Code[10])
        {
            Caption = 'Size 29';
            ToolTip = 'Specifies the Field 29.';
        }
        field(1030; "Field 30"; Code[10])
        {
            Caption = 'Size 30';
            ToolTip = 'Specifies the Field 30.';
        }
        field(1031; "Field 31"; Code[10])
        {
            Caption = 'Size 31';
            ToolTip = 'Specifies the Field 31.';
        }
        field(1032; "Field 32"; Code[10])
        {
            Caption = 'Size 32';
            ToolTip = 'Specifies the Field 32.';
        }
        field(1033; "Field 33"; Code[10])
        {
            Caption = 'Size 33';
            ToolTip = 'Specifies the Field 33.';
        }
        field(1034; "Field 34"; Code[10])
        {
            Caption = 'Size 34';
            ToolTip = 'Specifies the Field 34.';
        }
        field(1035; "Field 35"; Code[10])
        {
            Caption = 'Size 35';
            ToolTip = 'Specifies the Field 35.';
        }
        field(1036; "Field 36"; Code[10])
        {
            Caption = 'Size 36';
            ToolTip = 'Specifies the Field 36.';
        }
        field(1037; "Field 37"; Code[10])
        {
            Caption = 'Size 37';
            ToolTip = 'Specifies the Field 37.';
        }
        field(1038; "Field 38"; Code[10])
        {
            Caption = 'Size 38';
            ToolTip = 'Specifies the Field 38.';
        }
        field(1039; "Field 39"; Code[10])
        {
            Caption = 'Size 39';
            ToolTip = 'Specifies the Field 39.';
        }
        field(1040; "Field 40"; Code[10])
        {
            Caption = 'Size 40';
            ToolTip = 'Specifies the Field 40.';
        }
        field(2001; "Quantity Total"; Decimal)
        {
            Caption = 'Quantity Total';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the total quantity.';
        }
        field(2002; "Amount Total"; Decimal)
        {
            BlankZero = true;
            Caption = 'Amount Total';
            DecimalPlaces = 2 : 2;
            ToolTip = 'Specifies the Amount Total.';
        }
        field(17; "Lot Code"; Code[10])
        {
            Caption = 'Lot Code';
            Description = 'Fashion EKM';
            ToolTip = 'Specifies the Lot Code.';
        }
        field(18; "Lot Quantity"; Integer)
        {
            BlankZero = true;
            Caption = 'Number of Lots';
            Description = 'Fashion EKM';
            ToolTip = 'Specifies the Lot Quantity.';
        }
        field(19; "Lot Type"; Option)
        {
            Caption = 'Lot Type';
            Description = 'Fashion EKM   BEDAV THK 14.04.16 - Anpassung an "Lot Header"';
            OptionCaption = 'Single Colour,Multi Colour';
            OptionMembers = "Single Colour","Multi Colour";
        }
        field(20; "Lot Exists"; Boolean)
        {
            Caption = 'Lot exists';
            Description = 'Fashion EKM';
        }
        field(21; "Entry No. Price"; Integer)
        {
            Caption = 'Entry No. Price';
            Description = 'Fashion EKM';
        }
        field(22; Rest; Boolean)
        {
            Caption = 'Rest';
            Description = 'Fashion EKM';
        }
        field(23; "Origin Order No."; Code[20])
        {
            Caption = 'Origin Order No.';
            Description = 'Fashion EKM';
        }
        field(24; "Item No. (Old)"; Code[20])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Item No." where("Item No." = field("Item No."),
                                                                      "Colour Code" = field(Colour)));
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
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(28; "Size Run Group"; Code[10])
        {
            Caption = 'Size Run Group';
            Description = 'Fashion EKM';
        }
        field(29; "Statistic Colour Code"; Code[10])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Statistic Colour Code" where("Item No." = field("Item No."),
                                                                                   "Colour Code" = field(Colour)));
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

