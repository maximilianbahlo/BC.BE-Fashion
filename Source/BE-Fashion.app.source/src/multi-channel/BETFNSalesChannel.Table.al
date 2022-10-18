/// <summary>
/// [multi-channel]
/// Modules: 
/// </summary>
table 5079296 "BET FN Sales Channel"
{
    Caption = 'Sales Channel';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Sales Channels";
    DrillDownPageId = "BET FN Sales Channels";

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
        field(10; "Use Receiving Address"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Receiving Address';
        }
    }
    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}
