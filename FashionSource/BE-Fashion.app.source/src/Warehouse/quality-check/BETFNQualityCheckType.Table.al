/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
table 5407593 "BET FN Quality Check Type"
{
    Caption = 'Quality Check Type';
    DrillDownPageId = "BET FN Quality Check Types";
    LookupPageId = "BET FN Quality Check Types";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "No. of Criterias"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("BET FN Quality Check Type Crit" where("Quality Check Type" = field(Code)));
            Caption = 'No. of Criterias';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Criterias.';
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

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

