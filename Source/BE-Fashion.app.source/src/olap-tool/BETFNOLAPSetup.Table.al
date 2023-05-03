/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407609 "BET FN OLAP Setup"
{
    Caption = 'OLAP Setup';
    DataClassification = CustomerContent;
    fields
    {
        field(1; "List ID"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'List ID';
            Editable = false;
        }
        field(2; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; Server; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Server';
        }
        field(4; Database; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Database';
        }
        field(5; "OLEDB User"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'OLEDB User';
        }
        field(6; "OLEDB PW"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'OLEDB PW';
            ExtendedDatatype = Masked;
        }
        field(7; "Connection Timeout"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Connection Timeout';
        }
        field(8; "Command Timeout"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Command Timeout';
        }
        field(9; "SQL Procedure Analysis Month"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'SQL Procedure Analysis Month';
        }
        field(10; "SQL Procedure Top 10"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'SQL Procedure Top 10';
        }
        field(11; Processed; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Processed';
        }
    }

    keys
    {
        key(Key1; "List ID")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}