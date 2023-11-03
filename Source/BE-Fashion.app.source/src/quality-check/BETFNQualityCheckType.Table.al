/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
table 5407593 "BET FN Quality Check Type"
{
    Caption = 'Quality Check Type';
    DrillDownPageID = "BET FN Quality Check Types";
    LookupPageID = "BET FN Quality Check Types";
    DataClassification = CustomerContent;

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
            CalcFormula = count("BET FN Quality Check Type Crit" where("Quality Check Type" = field(Code)));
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

