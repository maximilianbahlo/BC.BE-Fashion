/// <summary>
/// [be-code]
/// </summary>
table 5079221 "BET FN BE-Code Setup"
{
    DataPerCompany = false;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            DataClassification = CustomerContent;
        }
        field(2; "Server-API-URL"; Text[250])
        {
            Caption = 'Server-API-URL';
            DataClassification = CustomerContent;
        }
        field(3; "Use BasicAuth"; Boolean)
        {
            Caption = 'Use BasicAuth';
            DataClassification = CustomerContent;
        }
        field(4; Username; Text[30])
        {
            Caption = 'Username';
            DataClassification = CustomerContent;
        }
        field(5; Password; Guid)
        {
            Caption = 'Password';
            DataClassification = CustomerContent;
        }
        field(6; "API Token"; Text[50])
        {
            Caption = 'API Token';
            DataClassification = CustomerContent;
        }
        field(7; "Enable Requests"; Boolean)
        {
            Caption = 'Send HTTP-Requests';
            DataClassification = CustomerContent;
            Editable = true;
        }
        field(8; "COMMIT Before Send"; Boolean)
        {
            Caption = 'COMMIT Before Send';
            DataClassification = CustomerContent;
        }
        field(9; "Pause between requests (ms)"; Integer)
        {
            BlankZero = true;
            Caption = 'Pause between requests (ms)';
            DataClassification = CustomerContent;
        }
        field(10; "Max No. of request retries"; Integer)
        {
            Caption = 'Max No. of request retries';
            DataClassification = CustomerContent;
        }
        field(11; "Connection checked"; Boolean)
        {
            Caption = 'Connection checked';
            DataClassification = CustomerContent;
        }
        field(20; "Enable Item Identifier Subs."; Boolean)
        {
            Caption = 'Item Identifier';
            DataClassification = CustomerContent;
        }
        field(21; "Item Identifier API Path"; Text[250])
        {
            Caption = 'Item Identifier API Path';
            DataClassification = CustomerContent;
        }
        field(23; "Item Identifier Parameters"; Text[2000])
        {
            Caption = 'Item Identifier Parameters';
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

