/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5232661 "RECADV Diff. in Qty. Cause"
{
    // BEDAV USC 20.03.15 aus Pohland übernommen

    Caption = 'RECADV Diff. in Qty. Cause';
    DrillDownPageID = "RECADV Diff. in Qty. Cause";
    LookupPageID = "RECADV Diff. in Qty. Cause";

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
        field(3; "Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Reason Code';
            TableRelation = "RECADV Diff. in Qty. Reason";
        }
        field(4; Type; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            TableRelation = "RECADV Diff. in Qty. Type";
        }
        field(5; "Reason Description"; Text[50])
        {

            CalcFormula = Lookup ("RECADV Diff. in Qty. Reason".Description WHERE(Code = FIELD("Reason Code")));
            Caption = 'Reason Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Type Description"; Text[50])
        {

            CalcFormula = Lookup ("RECADV Diff. in Qty. Type".Description WHERE(Code = FIELD(Type)));
            Caption = 'Type Description';
            Editable = false;
            FieldClass = FlowField;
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

