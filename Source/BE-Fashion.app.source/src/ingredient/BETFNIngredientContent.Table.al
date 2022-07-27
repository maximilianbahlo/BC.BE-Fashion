/// <summary>
/// [ingredient]
/// Modules: 
/// </summary>
table 5138712 "BET FN Ingredient Content"
{
    Caption = 'Ingredient Content';
    DrillDownPageID = "BET FN Ingredient Content";
    LookupPageID = "BET FN Ingredient Content";
    DataClassification = CustomerContent;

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

