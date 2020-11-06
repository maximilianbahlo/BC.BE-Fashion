/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5232664 "RECADV Diff. in Qty. Reason"
{
    // BEDAV USC 20.03.15 aus Pohland übernommen

    Caption = 'RECADV Diff. in Qty. Reason';
    DrillDownPageID = "RECADV Diff. in Qty. Reason";
    LookupPageID = "RECADV Diff. in Qty. Reason";

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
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

