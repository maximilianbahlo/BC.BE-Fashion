/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079442 "BET FN EDI File Browser"
{
    Caption = 'EDI File Browser';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "File Name"; Text[250])
        {
            Caption = 'File Name';
            ToolTip = 'Specifies the File Name.';
        }
        field(3; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            ToolTip = 'Specifies the Record Key.';
        }
        field(4; "Message Name"; Text[6])
        {
            Caption = 'Message Name';
            ToolTip = 'Specifies the Message Name.';
        }
        field(5; "ID Receiver"; Text[35])
        {
            Caption = 'ID Receiver';
            ToolTip = 'Specifies the Receiver ID.';
        }
        field(6; "ID Sender"; Text[35])
        {
            Caption = 'ID Sender';
            ToolTip = 'Specifies the Sender ID.';
        }
        field(7; Priority; Integer)
        {
            Caption = 'Priority';
        }
        field(8; "For Current Company"; Boolean)
        {
            Caption = 'For Current Company';
            ToolTip = 'Specifies whether the file is intended for the current company.';
        }
        field(9; "Full File Name"; Text[2048])
        {
            Caption = 'Full File Name';
            ToolTip = 'Specifies the Full File Name.';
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