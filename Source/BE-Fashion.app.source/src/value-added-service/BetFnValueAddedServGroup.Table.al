/// <summary>
/// [value-added-services]
/// Modules: 
/// </summary>
table 5594072 "BET FN Value Added Serv. Group"
{
    // version FN,VAS

    // beterna FD 02.11.2021  - #16223 Value Added Services

    Caption = 'Value Added Service Group';
    DrillDownPageId = "BET FN Value Added Serv. Group";
    LookupPageId = "BET FN Value Added Serv. Group";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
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

