/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
table 5407594 "Quality Check Type Criteria"
{
    Caption = 'Quality Check Type Criteria';
    DrillDownPageID = "Quality Check Type Criterias";
    LookupPageID = "Quality Check Type Criterias";

    fields
    {
        field(1; "Quality Check Type"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Quality Check Type';
            TableRelation = "Quality Check Type";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(4; "Quality Check Criteria"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Quality Check Criteria';
            TableRelation = "Quality Check Criteria";
        }
        field(5; "Quality Check Criteria Desc."; Text[50])
        {

            CalcFormula = Lookup ("Quality Check Criteria".Description WHERE(Code = FIELD("Quality Check Criteria")));
            Caption = 'Quality Check Criteria Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; Sequence; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sequence';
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

