/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5232665 "BET FN RECADV Diff IN Qty Typ"
{
    // BEDAV USC 20.03.15 aus Pohland übernommen

    Caption = 'RECADV Diff. in Qty. Type';
    DrillDownPageID = "BET FN RECADV Diff IN Qty Typ";
    LookupPageID = "BET FN RECADV Diff IN Qty Typ";
    DataClassification = CustomerContent;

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