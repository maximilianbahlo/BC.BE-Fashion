/// <summary>
/// [ingredient]
/// Modules: 
/// </summary>
table 5138712 "BET FN Ingredient Content"
{
    Caption = 'Ingredient Content';
    DrillDownPageId = "BET FN Ingredient Content";
    LookupPageId = "BET FN Ingredient Content";
    DataClassification = CustomerContent;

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

