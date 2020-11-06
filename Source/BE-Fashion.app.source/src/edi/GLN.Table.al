/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407701 GLN
{
    Caption = 'GLN';
    DrillDownPageID = "GLN List";
    LookupPageID = "GLN List";

    fields
    {
        field(1; GLN; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN';
            NotBlank = true;
        }
        field(10; "No. of GLN Participants"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count ("GLN Participants" WHERE(GLN = FIELD(GLN)));
            Caption = 'No. of GLN Participants';
            Editable = false;
            FieldClass = FlowField;
        }
        field(325; "Alternative Export Path"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Alternative Export Path';
        }
    }

    keys
    {
        key(Key1; GLN)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    begin
        Error('Verboten.');
    end;
}

