/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5232664 "BET FN RECADV Diff IN Qty Rsn"
{
    // BEDAV USC 20.03.15 aus Pohland übernommen

    Caption = 'RECADV Diff. in Qty. Reason';
    DrillDownPageId = "BET FN RECADV Diff IN Qty Rsn";
    LookupPageId = "BET FN RECADV Diff IN Qty Rsn";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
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