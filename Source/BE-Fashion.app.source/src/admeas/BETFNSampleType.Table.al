/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
table 5138718 "BET FN Sample Type"
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt

    Caption = 'Sample Type';
    DrillDownPageID = "BET FN Sample Type";
    LookupPageID = "BET FN Sample Type";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            Description = 'BEDAV USC 30.04.2013 Property NotBlank auf YES gesetzt';
            NotBlank = true;
        }
        field(2; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "Sample Order Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Sample Order Type';
            OptionCaption = 'Purchase,Sale';
            OptionMembers = Purchase,Sale;
        }
        field(4; "Order Type Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type Code';
            NotBlank = true;
            TableRelation = "BET FN Order Type".Code where(Type = field("Sample Order Type"));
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

