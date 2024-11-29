/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
table 5138718 "BET FN Sample Type"
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt

    Caption = 'Sample Type';
    DrillDownPageId = "BET FN Sample Type";
    LookupPageId = "BET FN Sample Type";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            Description = 'BEDAV USC 30.04.2013 Property NotBlank auf YES gesetzt';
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

