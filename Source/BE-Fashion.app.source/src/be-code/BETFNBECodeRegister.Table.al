table 5079225 "BET FN BE-Code Register"
{
    Caption = 'BET FN BE-Code Register';

    fields
    {
        field(1; "Primary Key"; Guid)
        {
            DataClassification = CustomerContent;
        }
        field(2; Content; Text[1000])
        {
            Caption = 'Content';
            DataClassification = CustomerContent;
        }
        field(3; Baseurl; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(4; Path; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(5; Parameters; Text[2000])
        {
            DataClassification = CustomerContent;
        }
        field(6; Image; BLOB)
        {
            Caption = 'Image';
            DataClassification = CustomerContent;
            SubType = Bitmap;
        }
        field(7; Picture; MediaSet)
        {
            Caption = 'Picture';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(1000; "Sent Count"; Integer)
        {
            BlankZero = true;
            Caption = 'Sent Count';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(1001; "Last Date Sent"; Date)
        {
            Caption = 'Last Date Sent';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(1002; "Last Time Sent"; Time)
        {
            Caption = 'Last Time Sent';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(1004; Request; BLOB)
        {
            Caption = 'Request';
            Compressed = false;
            DataClassification = CustomerContent;
        }
        field(1005; Response; BLOB)
        {
            Caption = 'Response';
            Compressed = false;
            DataClassification = CustomerContent;
            SubType = Json;
        }
        field(1006; "Request Preview"; Text[250])
        {
            Caption = 'Text Short Preview';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(1007; "Response Preview"; Text[250])
        {
            Caption = 'Text Long Preview';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(1008; "Date Time"; DateTime)
        {
            Caption = 'Date Time';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(1009; "Last Modification User ID"; Code[50])
        {
            Caption = 'Last Modification User ID';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(1010; "Last Modification Date"; Date)
        {
            Caption = 'Last Modification Date';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(1011; "Last Modification Time"; Time)
        {
            Caption = 'Last Modification Time';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(1013; "Request Processed"; Boolean)
        {
            Caption = 'Request Processed';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(1014; "Request Failed"; Boolean)
        {
            Caption = 'Request Failed';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(1015; "Resp. Message"; Text[250])
        {
            Caption = 'Message';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        "Primary Key" := CreateGuid();
    end;
}

