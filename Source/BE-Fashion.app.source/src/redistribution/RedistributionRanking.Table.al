table 5079271 "Redistribution Ranking"
{
    Caption = 'Redistribution Ranking';
    DataCaptionFields = "Document No.", "Item No.";
    DrillDownPageID = "Redistribution Rank";
    LookupPageID = "Redistribution Rank";

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
        }
        field(3; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
        }
        field(4; "Sales Total"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Total';
            DecimalPlaces = 0 : 0;
        }
        field(5; "Inventory Total"; Decimal)
        {
            BlankZero = true;
            Caption = 'Inventory Total';
            DecimalPlaces = 0 : 0;
        }
        field(6; Ranking; Integer)
        {
            Caption = 'Ranking';
        }
        field(7; Sequence; Integer)
        {
            Caption = 'Sequence';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Item No.", "Location Code")
        {
            Clustered = true;
        }
        key(Key2; "Document No.", "Item No.", "Sales Total", Sequence)
        {
        }
        key(Key3; "Document No.", "Item No.", Ranking, Sequence)
        {
        }
    }

    fieldgroups
    {
    }
}

