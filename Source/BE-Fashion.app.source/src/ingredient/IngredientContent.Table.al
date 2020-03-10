table 5138712 "Ingredient Content"
{
    Caption = 'Ingredient Content';
    DrillDownPageID = "Ingredient Content";
    LookupPageID = "Ingredient Content";

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
        }
        field(2; Description; Text[50])
        {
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

