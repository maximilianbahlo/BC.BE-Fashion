table 5407572 "HTTP Request Event Journal"
{
    // BE.Commerce
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 2 No. Series

    Caption = 'HTTP Request Event Journal';
    DrillDownPageID = "HTTP Request Event Journal";
    LookupPageID = "HTTP Request Event Journal";

    fields
    {
        field(1; "Event No."; Code[20])
        {
            Caption = 'Event No.';
        }
        field(2; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(3; "Event Date"; Date)
        {
            Caption = 'Event Date';
        }
        field(4; "Event Time"; Time)
        {
            Caption = 'Event Time';
        }
        field(5; "HTTP-Request Password"; Text[30])
        {
            Caption = 'HTTP-Request Password';
            ExtendedDatatype = Masked;
        }
        field(6; "HTTP-Request Url"; Text[250])
        {
            Caption = 'HTTP-Request Url';
        }
        field(7; "HTTP-Request User"; Text[30])
        {
            Caption = 'HTTP-Request User';
        }
        field(8; "HTTP-Request BasicAuth"; Boolean)
        {
            Caption = 'HTTP-Request BasicAuth';
        }
        field(9; "HTTP-Request Module"; Text[30])
        {
            Caption = 'HTTP-Request Module';
            InitValue = 'DynamicsGate';
        }
        field(10; "HTTP-Request Command"; Text[250])
        {
        }
        field(11; Parameter; Text[250])
        {
        }
        field(14; "Nos. Sent"; Integer)
        {
            Caption = 'Nos. Sent';
        }
        field(15; Request; Text[50])
        {
            Caption = 'Request';
            TableRelation = "HTTP Request Command".Request;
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

