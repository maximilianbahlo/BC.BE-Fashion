table 5079276 "Price Management Entry"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen

    Caption = 'Price Management Entry';
    DrillDownPageID = "Price Management Entries";
    LookupPageID = "Price Management Entries";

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
        field(3; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(4; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(5; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(6; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(7; "Preparing Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Preparing Date';
        }
        field(8; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
        }
        field(9; "Source Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Line No.';
        }
        field(10; "Item Ledger Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Ledger Entry No.';
            TableRelation = "Item Ledger Entry";
        }
        field(11; "Curr. Gross Sales Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Curr. Gross Sales Price (LCY)';
        }
        field(12; "New Gross Sales Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'New Gross Sales Price (LCY)';
        }
        field(14; "Remaining Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Remaining Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(15; "New Inventory Sales Value"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'New Inventory Sales Value';
        }
        field(16; "Reduction Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Reduction Amount';
        }
        field(17; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(18; "Equation Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Equation Location Code';
            TableRelation = Location;
        }
        field(19; "Item Ledger Entry Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Ledger Entry Type';
            OptionCaption = 'Purchase,Sale,Positive Adjmt.,Negative Adjmt.,Transfer,Consumption,Output, ,Assembly Consumption,Assembly Output';
            OptionMembers = Purchase,Sale,"Positive Adjmt.","Negative Adjmt.",Transfer,Consumption,Output," ","Assembly Consumption","Assembly Output";
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

