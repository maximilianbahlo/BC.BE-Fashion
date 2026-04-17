/// <summary>
/// [ingredient]
/// Modules: 
/// </summary>
table 5079378 "BET FN Fibre"
{
    Caption = 'Fibre';
    LookupPageId = "BET FN Fibre";
    DrillDownPageId = "BET FN Fibre";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
            OptimizeForTextSearch = true;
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
