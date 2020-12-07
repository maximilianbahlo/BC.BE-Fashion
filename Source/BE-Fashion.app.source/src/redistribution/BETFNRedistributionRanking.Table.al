/// <summary>
/// [redistribution]
/// Modules: 
/// </summary>
table 5079271 "BET FN Redistribution Ranking"
{
    Caption = 'Redistribution Ranking';
    DataCaptionFields = "Document No.", "Item No.";
    DrillDownPageID = "BET FN Redistribution Rank";
    LookupPageID = "BET FN Redistribution Rank";

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(2; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
        }
        field(3; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
        }
        field(4; "Sales Total"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Sales Total';
            DecimalPlaces = 0 : 0;
        }
        field(5; "Inventory Total"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Inventory Total';
            DecimalPlaces = 0 : 0;
        }
        field(6; Ranking; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Ranking';
        }
        field(7; Sequence; Integer)
        {
            DataClassification = CustomerContent;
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

