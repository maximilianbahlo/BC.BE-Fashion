/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407701 "BET FN GLN"
{
    Caption = 'GLN';
    DrillDownPageId = "BET FN GLN List";
    LookupPageId = "BET FN GLN List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; GLN; Text[13])
        {
            Caption = 'GLN';
            NotBlank = true;
            ToolTip = 'Specifies the GLN.';
        }
        field(10; "No. of GLN Participants"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("BET FN GLN Participants" where(GLN = field(GLN)));
            Caption = 'No. of GLN Participants';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of GLN Participants.';
        }
        field(325; "Alt. Export Az Strg. Container"; Text[250])
        {
            Caption = 'Alternative Export Az Storage Container';
            ToolTip = 'Specifies if an alternative azure blob storage container should be used for this GLN.';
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
#pragma warning disable LC0048
        Error('Verboten.');
#pragma warning restore LC0048
    end;
}