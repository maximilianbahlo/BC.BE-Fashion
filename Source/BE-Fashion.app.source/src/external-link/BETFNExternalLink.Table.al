/// <summary>
/// [external-link]
/// Modules: 
/// </summary>
table 5407840 "BET FN External Link"
{
    // beterna GVO 09.11.2018 - Anlage Objekt

    Caption = 'External Link';
    LookupPageId = "BET FN External Links";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Table ID"; Integer)
        {

            Caption = 'Table ID';
            TableRelation = "AllObj"."Object ID" where("Object Type" = filter(Table));
        }
        field(2; "Code"; Code[20])
        {

            Caption = 'Code';
        }
        field(3; Type; Option)
        {

            Caption = 'Type';
            InitValue = PATH;
            OptionCaption = 'URL,Path';
            OptionMembers = URL,PATH;
        }
        field(11; Path1; Text[250])
        {

            Caption = 'Path 1';
        }
        field(12; Path2; Text[250])
        {

            Caption = 'Path 2';
        }
        field(13; Path3; Text[250])
        {

            Caption = 'Path 3';
        }
    }

    keys
    {
        key(Key1; "Table ID", "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

