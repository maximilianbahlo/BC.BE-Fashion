/// <summary>
/// [fn-dimensions]
/// Modules: 
/// </summary>
table 5079360 "BET FN Fashion Dimension 4"
{
    Caption = 'Fashion Dimension 4';
    DrillDownPageId = "BET FN Fashion Dimension 4";
    LookupPageId = "BET FN Fashion Dimension 4";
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

