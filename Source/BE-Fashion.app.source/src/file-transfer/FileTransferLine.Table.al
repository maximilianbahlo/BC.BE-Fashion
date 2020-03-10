table 5407799 "File Transfer Line"
{
    // beterna StK 13.10.17 - Erstellt

    Caption = 'File Transfer Line';

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Send,Receive';
            OptionMembers = Send,Receive;
        }
        field(4; Status; Option)
        {
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'On Hold,Ready,In Process,Error,Finished';
            OptionMembers = "On Hold",Ready,"In Process",Error,Finished;
        }
        field(5; Server; Text[30])
        {
            Caption = 'Server';
        }
        field(6; Port; Integer)
        {
            Caption = 'Port';
            MaxValue = 65535;
            MinValue = 0;
        }
        field(9; "Local Folder"; Text[250])
        {
            Caption = 'Local Folder';
        }
        field(10; "Remote Folder"; Text[250])
        {
            Caption = 'Remote Folder';
        }
        field(12; "Sleep Time Between Files"; Integer)
        {
            BlankZero = true;
            Caption = 'Sleep time between filetransfers (ms)';
        }
        field(13; "Max. No. of Filetransfers"; Integer)
        {
            Caption = 'Max. No. of Filetransfers';
        }
        field(14; "Deactivate MD5 Check"; Boolean)
        {
            Caption = 'Deactivate MD5 check';
        }
        field(15; "Last Modification User ID"; Code[50])
        {
            Caption = 'Last Modification User ID';
            Editable = false;
        }
        field(16; "Last Modification Date"; Date)
        {
            Caption = 'Last Modification Date';
            Editable = false;
        }
        field(17; "Last Modification Time"; Time)
        {
            Caption = 'Last Modification Time';
            Editable = false;
        }
        field(18; "File Filter"; Text[20])
        {
            Caption = 'Source File Name';
            InitValue = '*';
        }
        field(19; "Overwrite Allowed"; Boolean)
        {
            Caption = 'Overwrite Allowed';
            InitValue = true;
        }
        field(20; "Transfer Type"; Option)
        {
            Caption = 'Transfer Type';
            OptionCaption = ' ,Local,FTP,FTPS,SFTP';
            OptionMembers = " ","Local",FTP,FTPS,SFTP;
        }
        field(21; "Move Files"; Boolean)
        {
            Caption = 'Move Files';
        }
        field(22; "COMMIT Before Transfer"; Boolean)
        {
            Caption = 'COMMIT before transfer';
        }
        field(23; "COMMIT After Transfer"; Boolean)
        {
            Caption = 'COMMIT after transfer';
        }
        field(24; "Last DateTime Modified"; DateTime)
        {
            Caption = 'Last DateTime Modified';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

