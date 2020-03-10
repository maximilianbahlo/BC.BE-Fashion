table 5407559 "Webshop Line Type"
{
    // BE.Commerce

    Caption = 'Webshop Line Type';
    DrillDownPageID = "Webshop Line Types";
    LookupPageID = "Webshop Line Types";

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

