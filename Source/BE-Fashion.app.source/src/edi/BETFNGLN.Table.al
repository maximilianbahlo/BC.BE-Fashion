/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407701 "BET FN GLN"
{
    Caption = 'GLN';
    DrillDownPageID = "BET FN GLN List";
    LookupPageID = "BET FN GLN List";
    DataClassification = CustomerContent;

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
            CalcFormula = Count("BET FN GLN Participants" WHERE(GLN = FIELD(GLN)));
            Caption = 'No. of GLN Participants';
            Editable = false;
            FieldClass = FlowField;
        }
        field(325; "Alt. Export Az Strg. Container"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Alternative Export Az Storage Container';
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