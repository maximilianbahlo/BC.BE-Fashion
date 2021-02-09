/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407572 "BET FN HTTP Request Entry"
{

    Caption = 'HTTP Request Entry';
    DrillDownPageID = "BET FN HTTP Request Entries";
    LookupPageID = "BET FN HTTP Request Entries";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(2; "WS Change Queue Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'WS Change Queue Entry No.';
            Editable = false;
        }
        field(3; "URL"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'HTTP Request URL';
        }
        field(4; "HTTP Status Code"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'HTTP Status Code';
        }
        field(5; "HTTP Status Successful"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'HTTP Status Successful';
        }
        field(6; "Endpoint Response"; Text[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Endpoint Response';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

