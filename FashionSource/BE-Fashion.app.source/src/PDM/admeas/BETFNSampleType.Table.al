/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
table 5138718 "BET FN Sample Type"
{

    Caption = 'Sample Type';
    DrillDownPageId = "BET FN Sample Type";
    LookupPageId = "BET FN Sample Type";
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
        field(3; "Sample Order Type"; Option)
        {
            Caption = 'Sample Order Type';
            OptionCaption = 'Purchase,Sale';
            OptionMembers = Purchase,Sale;
            ToolTip = 'Specifies the Sample Order Type.';
        }
        field(4; "Order Type Code"; Code[10])
        {
            Caption = 'Order Type Code';
            NotBlank = true;
            TableRelation = "BET FN Order Type".Code where(Type = field("Sample Order Type"));
            ToolTip = 'Specifies the Order Type Code.';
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

