/// <summary>
/// [collection]
/// Modules: 
/// </summary>
table 5138707 "BET FN Collection Themes"
{
    Caption = 'Theme';
    DrillDownPageId = "BET FN Collection Themes";
    LookupPageId = "BET FN Collection Themes";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "First Delivery Date"; Date)
        {
            Caption = 'First Delivery Date';
            ToolTip = 'Specifies the First Delivery Date.';
            ObsoleteState = Pending;
            ObsoleteReason = '#35451 Pending removal - Reason: deprecated (will be removed in [30.4])';
            ObsoleteTag = '28.4';
        }
        field(4; "Last Delivery Date"; Date)
        {
            Caption = 'Last Delivery Date';
            ToolTip = 'Specifies the Last Delivery Date.';
            ObsoleteState = Pending;
            ObsoleteReason = '#35451 Pending removal - Reason: deprecated (will be removed in [30.4])';
            ObsoleteTag = '28.4';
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

