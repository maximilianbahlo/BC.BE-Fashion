/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407572 "BET FN Http Request Event Jnl"
{
    // [be-commerce]
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 2 No. Series

    Caption = 'HTTP Request Event Journal';
    DrillDownPageID = "BET FN Http Request Event Jnl";
    LookupPageID = "BET FN Http Request Event Jnl";

    fields
    {
        field(1; "Event No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Event No.';
        }
        field(2; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(3; "Event Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Event Date';
        }
        field(4; "Event Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Event Time';
        }
        field(5; "HTTP-Request Password"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'HTTP-Request Password';
            ExtendedDatatype = Masked;
        }
        field(6; "HTTP-Request Url"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'HTTP-Request Url';
        }
        field(7; "HTTP-Request User"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'HTTP-Request User';
        }
        field(8; "HTTP-Request BasicAuth"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'HTTP-Request BasicAuth';
        }
        field(9; "HTTP-Request Module"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'HTTP-Request Module';
            InitValue = 'DynamicsGate';
        }
        field(10; "HTTP-Request Command"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(11; Parameter; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(14; "Nos. Sent"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Nos. Sent';
        }
        field(15; Request; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Request';
            TableRelation = "BET FN Http Request Command".Request;
        }
    }

    keys
    {
        key(Key1; "Event No.")
        {
            Clustered = true;
        }
        key(Key2; "Nos. Sent")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnModify()
    begin
        TestField("HTTP-Request Command");
    end;
}

