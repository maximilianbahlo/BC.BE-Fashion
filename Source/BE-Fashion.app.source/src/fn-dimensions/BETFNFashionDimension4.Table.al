/// <summary>
/// [fn-dimensions]
/// Modules: 
/// </summary>
table 5079360 "BET FN Fashion Dimension 4"
{
    Caption = 'Fashion Dimension 4';
    DrillDownPageID = "BET FN Fashion Dimension 4";
    LookupPageID = "BET FN Fashion Dimension 4";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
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

