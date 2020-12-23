/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407559 "BET FN WS Line Type"
{
    // [be-commerce]

    Caption = 'Webshop Line Type';
    DrillDownPageID = "BET FN WS Line Types";
    LookupPageID = "BET FN WS Line Types";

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

