/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079442 "BET FN EDI File Browser"
{
    Caption = 'EDI File Browser';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(2; "File Name"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'File Name';
        }
        field(3; "Record Key"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key';
        }
        field(4; "Message Name"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Message Name';
        }
        field(5; "ID Receiver"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'ID Receiver';
        }
        field(6; "ID Sender"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'ID Sender';
        }
        field(7; Priority; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Priority';
        }
        field(8; "For Current Company"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'For Current Company';
        }
        field(9; "Full File Name"; Text[2048])
        {
            DataClassification = CustomerContent;
            Caption = 'Full File Name';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Full File Name")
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