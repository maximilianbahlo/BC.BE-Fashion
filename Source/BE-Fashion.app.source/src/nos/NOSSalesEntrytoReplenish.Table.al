table 5079398 "NOS Sales Entry to Replenish"
{
    // Fashion NOS
    // 
    // BEDAV USC 29.10.15 Anpassung an neues Farbdatenmodell

    Caption = 'NOS Default Quantities to Replenish';
    DrillDownPageID = "NOS Sales Entry to Replenish";
    LookupPageID = "NOS Sales Entry to Replenish";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(2; "Item Ledger Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Ledger Entry No.';
        }
        field(3; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(4; "Entry Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry Type';
            OptionCaption = 'Purchase,Sale,Positive Adjmt.,Negative Adjmt.,Transfer,Consumption,Output, ,Assembly Consumption,Assembly Output';
            OptionMembers = Purchase,Sale,"Positive Adjmt.","Negative Adjmt.",Transfer,Consumption,Output," ","Assembly Consumption","Assembly Output";
        }
        field(5; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(6; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(7; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "Size Runs Total";
        }
        field(8; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(9; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 29.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(10; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(11; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(12; "Source Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
            OptionCaption = 'Item Ledger Entry,Replenishment';
            OptionMembers = "Item Ledger Entry",Replenishment;
        }
        field(13; "In Replenishment No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'In Replenishment No.';
            TableRelation = "Replenishment Header";
        }
        field(14; "In Replenishment Line No."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'In Replenishment Lineno.';
        }
        field(15; "From Replenishment No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'From Replenishment No.';
            TableRelation = "Replenishment Header";
        }
        field(16; "From Replenishment Line No."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'From Replenishment Lineno.';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Posting Date", "Location Code", "Item No.", Colour)
        {
        }
        key(Key3; "Item No.")
        {
        }
        key(Key4; "In Replenishment No.", "In Replenishment Line No.")
        {
        }
        key(Key5; "Source Type", "Item No.", "Variant Code", "Location Code")
        {
        }
    }

    fieldgroups
    {
    }
}

