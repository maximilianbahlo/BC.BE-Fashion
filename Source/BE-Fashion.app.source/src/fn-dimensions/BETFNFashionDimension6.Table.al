/// <summary>
/// [fn-dimensions]
/// Modules: 
/// </summary>
table 5079362 "BET FN Fashion Dimension 6"
{
    Caption = 'Fashion Dimension 6';
    DrillDownPageId = "BET FN Fashion Dimension 6";
    LookupPageId = "BET FN Fashion Dimension 6";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            Description = 'USC 11.06.14 Text30 =>Text50';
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

