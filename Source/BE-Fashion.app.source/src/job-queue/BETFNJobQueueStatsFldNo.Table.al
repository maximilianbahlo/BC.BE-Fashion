/// <summary>
/// [job-queue]
/// Modules: 
/// </summary>
table 5079232 "BET FN Job Queue Stats Fld No"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#27632 - Job Queue Statistic will be removed.';
    ObsoleteTag = '22.5';

    Caption = 'Job Queue Statistic';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Queue Code"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Field No."; Integer)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Queue Code")
        {
            Clustered = true;
        }
        key(Key2; "Field No.")
        {
        }
    }

    fieldgroups
    {
    }
}

