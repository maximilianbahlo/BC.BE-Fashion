/// <summary>
/// [ingredient]
/// Modules: 
/// </summary>
table 5138712 "Ingredient Content"
{
    Caption = 'Ingredient Content';
    DrillDownPageID = "Ingredient Content";
    LookupPageID = "Ingredient Content";

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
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

