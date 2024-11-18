/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079404 "BET FN Cancel Reason"
{
    Caption = 'Cancel Reason';
    DrillDownPageId = "BET FN Cancel Reason";
    LookupPageId = "BET FN Cancel Reason";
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

