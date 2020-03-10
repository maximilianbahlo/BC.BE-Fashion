table 5079404 "Cancel Reason"
{
    Caption = 'Cancel Reason';
    DrillDownPageID = "Cancel Reason";
    LookupPageID = "Cancel Reason";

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

