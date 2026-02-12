/// <summary>
/// [pdm]
/// Modules: 
/// </summary>
table 5138720 "BET FN Target Group"
{

    Caption = 'Target Group';
    DrillDownPageId = "BET FN Target Group";
    LookupPageId = "BET FN Target Group";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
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