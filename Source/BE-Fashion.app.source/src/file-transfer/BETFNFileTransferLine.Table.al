#if ONPREM
/// <summary>
/// [file-transfer]
/// Modules: 
/// </summary>
table 5407799 "BET FN File Transfer Line"
{
    // beterna StK 13.10.17 - Erstellt

    Caption = 'File Transfer Line';

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            OptionCaption = 'Send,Receive';
            OptionMembers = Send,Receive;
        }
        field(4; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'On Hold,Ready,In Process,Error,Finished';
            OptionMembers = "On Hold",Ready,"In Process",Error,Finished;
        }
        field(5; Server; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Server';
        }
        field(6; Port; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Port';
            MaxValue = 65535;
            MinValue = 0;
        }
        field(9; "Local Folder"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Local Folder';
        }
        field(10; "Remote Folder"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Remote Folder';
        }
        field(12; "Sleep Time Between Files"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Sleep time between filetransfers (ms)';
        }
        field(13; "Max. No. of Filetransfers"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Max. No. of Filetransfers';
        }
        field(14; "Deactivate MD5 Check"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Deactivate MD5 check';
        }
        field(15; "Last Modification User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification User ID';
            Editable = false;
        }
        field(16; "Last Modification Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Date';
            Editable = false;
        }
        field(17; "Last Modification Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Time';
            Editable = false;
        }
        field(18; "File Filter"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source File Name';
            InitValue = '*';
        }
        field(19; "Overwrite Allowed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Overwrite Allowed';
            InitValue = true;
        }
        field(20; "Transfer Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Type';
            OptionCaption = ' ,Local,FTP,FTPS,SFTP';
            OptionMembers = " ","Local",FTP,FTPS,SFTP;
        }
        field(21; "Move Files"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Move Files';
        }
        field(22; "COMMIT Before Transfer"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'COMMIT before transfer';
        }
        field(23; "COMMIT After Transfer"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'COMMIT after transfer';
        }
        field(24; "Last DateTime Modified"; DateTime)
        {
            DataClassification = CustomerContent;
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
#endif