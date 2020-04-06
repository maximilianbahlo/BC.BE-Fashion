table 5079322 "Printjob Entry"
{
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna MTH 15.02.17 #1083 Feld 113 "Size Sequence"

    Caption = 'Printjob Entry';
    DataCaptionFields = "Document No.", "Item No.";
    DrillDownPageID = "Printjob Entries";
    LookupPageID = "Printjob Entries";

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
        }
        field(3; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(4; "Entry Type"; Option)
        {
            Caption = 'Entry Type';
            OptionCaption = 'Purchase,Sale,Pos. Adjmt.,Neg. Adjmt.,Transfer';
            OptionMembers = Purchase,Sale,"Pos. Adjmt.","Neg. Adjmt.",Transfer;
        }
        field(5; "Source No."; Code[20])
        {
            Caption = 'Source No.';
        }
        field(6; "Source Document No."; Code[20])
        {
            Caption = 'Source Document No.';
        }
        field(8; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(12; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(100; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(110; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
        }
        field(111; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
        }
        field(112; Size; Code[10])
        {
            Caption = 'Size';
        }
        field(113; "Size Sequence"; Integer)
        {
            Caption = 'Size Sequence';
            Description = 'beterna MTH 15.02.17';
        }
        field(114; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
        }
        field(115; Season; Code[10])
        {
            Caption = 'Season Code';
        }
        field(116; Material; Code[10])
        {
            Caption = 'Material';
        }
        field(117; Pattern; Code[10])
        {
            Caption = 'Pattern';
        }
        field(125; "Label Type"; Code[10])
        {
            Caption = 'Label Type';
            TableRelation = "Label Type";
        }
        field(129; Supplier; Code[20])
        {
            Caption = 'Supplier';
        }
        field(136; "Ident Numbers Type"; Option)
        {
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
        }
        field(137; "Lot No."; Code[20])
        {
            Caption = 'Lot No.';
        }
        field(138; "EAN-Code"; Code[20])
        {
            Caption = 'EAN-Code';
            Description = 'USC 13.04.11 Code13 => Code20, TableRelation';
            TableRelation = EAN;
            ValidateTableRelation = false;
        }
        field(139; "Serial No."; Code[20])
        {
            Caption = 'Serial No.';
        }
        field(141; "Label Price"; Decimal)
        {
            Caption = 'Label Price';
        }
        field(161; Printed; Integer)
        {
            Caption = 'Printed';
        }
        field(180; "Source Document Line No."; Integer)
        {
            Caption = 'Source Document Line No.';
        }
        field(181; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(182; "Reservation Entry No."; Integer)
        {
            Caption = 'Reservation Entry No.';
        }
        field(183; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(184; "Barcode Picture"; BLOB)
        {
            Caption = 'Barcode Picture';
            SubType = Bitmap;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Document No.", "Item No.", Printed)
        {
            SumIndexFields = Quantity;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        PrintjobEntryPrices_LT: Record "Printjob Entry Prices";
    begin
        PrintjobEntryPrices_LT.Reset();
        PrintjobEntryPrices_LT.SetRange("Document No.", "Document No.");
        PrintjobEntryPrices_LT.SetRange("Entry No.", "Entry No.");
        if not PrintjobEntryPrices_LT.IsEmpty() then
            PrintjobEntryPrices_LT.DeleteAll(true);
    end;
}

