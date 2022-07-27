/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
table 5079264 "BET FN Price Mgt Date"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV FD 29.04.16  TableRelation Colour bei "Document No." entfernt, Feldlänge auf 20 erhöht

    Caption = 'Price Management Date';
    DrillDownPageID = "BET FN Price Mgt Dates";
    LookupPageID = "BET FN Price Mgt Dates";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(2; "Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colour";
        }
        field(3; "Reduction Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Reduction Date';
        }
        field(4; "New Gross Sales Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'New Gross Sales Price (LCY)';
        }
        field(5; "Old Gross Sales Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Old Gross Sales Price (LCY)';
        }
        field(6; "First Reduction"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'First Reduction';
        }
        field(7; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
            Editable = false;
        }
        field(8; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            Description = 'BEDAV FD 29.04.16 TableRelation';
        }
        field(9; "Reduction Level"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Reduction Level';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Item No.", "Colour Code", "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Reduction Date")
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; "Reduction Date", "Item No.", "Colour Code")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }
}

