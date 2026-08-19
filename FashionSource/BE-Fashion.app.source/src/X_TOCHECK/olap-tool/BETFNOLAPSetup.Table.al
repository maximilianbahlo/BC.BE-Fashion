/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407609 "BET FN OLAP Setup"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    Caption = 'OLAP Setup';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN OLAP Setup List";
    DrillDownPageId = "BET FN OLAP Setup List";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "List ID"; Code[10])
        {
            Caption = 'List ID';
            Editable = false;
            NotBlank = true;
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; Server; Text[50])
        {
            Caption = 'Server';
        }
        field(4; Database; Text[50])
        {
            Caption = 'Database';
        }
        field(5; "OLEDB User"; Text[30])
        {
            Caption = 'OLEDB User';
            ToolTip = 'Specifies the OLEDB User.';
        }
        field(6; "OLEDB PW"; Text[30])
        {
            Caption = 'OLEDB PW';
            ExtendedDatatype = Masked;
            ToolTip = 'Specifies the OLEDB PW.';
        }
        field(7; "Connection Timeout"; Integer)
        {
            Caption = 'Connection Timeout';
            ToolTip = 'Specifies the Connection Timeout.';
        }
        field(8; "Command Timeout"; Integer)
        {
            Caption = 'Command Timeout';
            ToolTip = 'Specifies the Command Timeout.';
        }
        field(9; "SQL Procedure Analysis Month"; Text[30])
        {
            Caption = 'SQL Procedure Analysis Month';
        }
        field(10; "SQL Procedure Top 10"; Text[30])
        {
            Caption = 'SQL Procedure Top 10';
        }
        field(11; Processed; Boolean)
        {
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