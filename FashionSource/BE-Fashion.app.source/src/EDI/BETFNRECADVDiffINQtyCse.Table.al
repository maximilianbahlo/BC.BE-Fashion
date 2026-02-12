/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5232661 "BET FN RECADV Diff IN Qty Cse"
{

    Caption = 'RECADV Diff. in Qty. Cause';
    DrillDownPageId = "BET FN RECADV Diff IN Qty Cse";
    LookupPageId = "BET FN RECADV Diff IN Qty Cse";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    ObsoleteState = Pending;
    ObsoleteReason = '#37393 Pending - OUT RECADV message will be omitted from the system.';
    ObsoleteTag = '25.5';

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
        field(3; "Reason Code"; Code[10])
        {
            Caption = 'Reason Code';
            TableRelation = "BET FN RECADV Diff IN Qty Rsn";
            ToolTip = 'Specifies the Reason Code.';
        }
        field(4; Type; Code[10])
        {
            Caption = 'Type';
            TableRelation = "BET FN RECADV Diff IN Qty Typ";
            ToolTip = 'Specifies the Type.';
        }
        field(5; "Reason Description"; Text[50])
        {

            CalcFormula = lookup("BET FN RECADV Diff IN Qty Rsn".Description where(Code = field("Reason Code")));
            Caption = 'Reason Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Reason Description.';
        }
        field(6; "Type Description"; Text[50])
        {

            CalcFormula = lookup("BET FN RECADV Diff IN Qty Typ".Description where(Code = field(Type)));
            Caption = 'Type Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Type Description.';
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