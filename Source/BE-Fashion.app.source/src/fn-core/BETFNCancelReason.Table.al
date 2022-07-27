/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079404 "BET FN Cancel Reason"
{
    Caption = 'Cancel Reason';
    DrillDownPageID = "BET FN Cancel Reason";
    LookupPageID = "BET FN Cancel Reason";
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

