/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
table 5407593 "Quality Check Type"
{
    Caption = 'Quality Check Type';
    DrillDownPageID = "Quality Check Types";
    LookupPageID = "Quality Check Types";

    fields
    {
        field(1; "Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "No. of Criterias"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count ("Quality Check Type Criteria" WHERE("Quality Check Type" = FIELD(Code)));
            Caption = 'No. of Criterias';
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

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

