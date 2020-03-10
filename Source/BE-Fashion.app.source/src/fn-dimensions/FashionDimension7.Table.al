table 5079363 "Fashion Dimension 7"
{
    Caption = 'Fashion Dimension 7';
    DrillDownPageID = "Fashion Dimension 7";
    LookupPageID = "Fashion Dimension 7";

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

