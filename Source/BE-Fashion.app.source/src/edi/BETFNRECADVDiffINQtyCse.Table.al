/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5232661 "BET FN RECADV Diff IN Qty Cse"
{
    // BEDAV USC 20.03.15 aus Pohland übernommen

    Caption = 'RECADV Diff. in Qty. Cause';
    DrillDownPageID = "BET FN RECADV Diff IN Qty Cse";
    LookupPageID = "BET FN RECADV Diff IN Qty Cse";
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
        field(3; "Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Reason Code';
            TableRelation = "BET FN RECADV Diff IN Qty Rsn";
        }
        field(4; Type; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            TableRelation = "BET FN RECADV Diff IN Qty Typ";
        }
        field(5; "Reason Description"; Text[50])
        {

            CalcFormula = lookup("BET FN RECADV Diff IN Qty Rsn".Description where(Code = field("Reason Code")));
            Caption = 'Reason Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Type Description"; Text[50])
        {

            CalcFormula = lookup("BET FN RECADV Diff IN Qty Typ".Description where(Code = field(Type)));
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