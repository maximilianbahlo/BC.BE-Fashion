/// <summary>
/// [fn-dimensions]
/// Modules: 
/// </summary>
table 5079363 "BET FN Fashion Dimension 7"
{
    Caption = 'Fashion Dimension 7';
    DrillDownPageId = "BET FN Fashion Dimension 7";
    LookupPageId = "BET FN Fashion Dimension 7";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            Description = 'USC 11.06.14 Text30 =>Text50';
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

