table 5079365 "Fashion Dimension 9"
{
    Caption = 'Fashion Dimension 9';
    DrillDownPageID = "Fashion Dimension 9";
    LookupPageID = "Fashion Dimension 9";

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            Description = 'USC 11.06.14 Text30 =>Text50';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

