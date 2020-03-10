table 5232665 "RECADV Diff. in Qty. Type"
{
    // BEDAV USC 20.03.15 aus Pohland übernommen

    Caption = 'RECADV Diff. in Qty. Type';
    DrillDownPageID = "RECADV Diff. in Qty. Type";
    LookupPageID = "RECADV Diff. in Qty. Type";

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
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

