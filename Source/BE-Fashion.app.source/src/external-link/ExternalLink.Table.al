table 5407840 "External Link"
{
    // beterna GVO 09.11.2018 - Anlage Objekt

    Caption = 'External Link';
    LookupPageID = "External Links";

    fields
    {
        field(1; "Table ID"; Integer)
        {
            Caption = 'Table ID';
            DataClassification = ToBeClassified;
            TableRelation = "Object Metadata"."Object ID" WHERE("Object Type" = FILTER(Table));
        }
        field(2; "Code"; Code[20])
        {
            Caption = 'Code';
            DataClassification = ToBeClassified;
        }
        field(3; Type; Option)
        {
            Caption = 'Type';
            DataClassification = ToBeClassified;
            InitValue = PATH;
            OptionCaption = 'URL,Path';
            OptionMembers = URL,PATH;
        }
        field(11; Path1; Text[250])
        {
            Caption = 'Path 1';
            DataClassification = ToBeClassified;
        }
        field(12; Path2; Text[250])
        {
            Caption = 'Path 2';
            DataClassification = ToBeClassified;
        }
        field(13; Path3; Text[250])
        {
            Caption = 'Path 3';
            DataClassification = ToBeClassified;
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

