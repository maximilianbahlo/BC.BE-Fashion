/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
table 5407594 "BET FN Quality Check Type Crit"
{
    Caption = 'Quality Check Type Criteria';
    DrillDownPageId = "BET FN Quality Check Typ Crits";
    LookupPageId = "BET FN Quality Check Typ Crits";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Quality Check Type"; Code[20])
        {
            Caption = 'Quality Check Type';
            TableRelation = "BET FN Quality Check Type";
            ToolTip = 'Specifies the Quality Check Type.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the Line No.';
        }
        field(4; "Quality Check Criteria"; Code[10])
        {
            Caption = 'Quality Check Criteria';
            TableRelation = "BET FN Quality Check Criteria";
            ToolTip = 'Specifies the Quality Check Criteria.';
        }
        field(5; "Quality Check Criteria Desc."; Text[50])
        {

            CalcFormula = lookup("BET FN Quality Check Criteria".Description where(Code = field("Quality Check Criteria")));
            Caption = 'Quality Check Criteria Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Quality Check Criteria Desc.';
        }
        field(10; Sequence; Integer)
        {
            Caption = 'Sequence';
            ToolTip = 'Specifies the Sequence.';
        }
    }

    keys
    {
        key(Key1; "Quality Check Type", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Quality Check Type", Sequence)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

