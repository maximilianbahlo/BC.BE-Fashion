table 5079442 "EDI File Browser"
{
    Caption = 'EDI File Browser';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "File Name"; Text[200])
        {
            Caption = 'File Name';
        }
        field(3; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
        }
        field(4; "Message Name"; Text[6])
        {
            Caption = 'Message Name';
        }
        field(5; "ID Receiver"; Text[35])
        {
            Caption = 'ID Receiver';
        }
        field(6; "ID Sender"; Text[35])
        {
            Caption = 'ID Sender';
        }
        field(7; Priority; Integer)
        {
            Caption = 'Priority';
        }
        field(8; "For Current Company"; Boolean)
        {
            Caption = 'For Current Company';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "File Name")
        {
        }
        key(Key3; "Message Name")
        {
        }
        key(Key4; Priority)
        {
        }
    }

    fieldgroups
    {
    }
}

