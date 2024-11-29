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
    DrillDownPageId = "BET FN Price Mgt Dates";
    LookupPageId = "BET FN Price Mgt Dates";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(2; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colour";
            ToolTip = 'Specifies the Colour Code.';
        }
        field(3; "Reduction Date"; Date)
        {
            Caption = 'Reduction Date';
            ToolTip = 'Specifies the Reduction Date.';
        }
        field(4; "New Gross Sales Price (LCY)"; Decimal)
        {
            Caption = 'New Gross Sales Price (LCY)';
            ToolTip = 'Specifies the New Gross Sales Price (LCY).';
        }
        field(5; "Old Gross Sales Price (LCY)"; Decimal)
        {
            Caption = 'Old Gross Sales Price (LCY)';
            ToolTip = 'Specifies the Old Gross Sales Price (LCY).';
        }
        field(6; "First Reduction"; Boolean)
        {
            Caption = 'First Reduction';
            ToolTip = 'Specifies the First Reduction.';
        }
        field(7; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            Editable = false;
            ToolTip = 'Specifies the Entry No.';
        }
        field(8; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            Description = 'BEDAV FD 29.04.16 TableRelation';
            ToolTip = 'Specifies the Document No.';
        }
        field(9; "Reduction Level"; Integer)
        {
            Caption = 'Reduction Level';
            Editable = false;
            ToolTip = 'Specifies the Reduction Level.';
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
            MaintainSiftIndex = false;
        }
        key(Key3; "Reduction Date", "Item No.", "Colour Code")
        {
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }
}

