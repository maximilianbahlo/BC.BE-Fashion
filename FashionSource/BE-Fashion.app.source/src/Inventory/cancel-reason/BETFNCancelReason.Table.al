/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079404 "BET FN Cancel Reason"
{
    Caption = 'Cancel Reason';
    DrillDownPageId = "BET FN Cancel Reason";
    LookupPageId = "BET FN Cancel Reason";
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

