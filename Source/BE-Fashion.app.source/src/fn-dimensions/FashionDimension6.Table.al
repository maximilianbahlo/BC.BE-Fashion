table 5079362 "Fashion Dimension 6"
{
    Caption = 'Fashion Dimension 6';
    DrillDownPageID = "Fashion Dimension 6";
    LookupPageID = "Fashion Dimension 6";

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

