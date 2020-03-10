table 5407800 "File Transfer Log Entry"
{
    // beterna StK 13.10.17 - Erstellt

    Caption = 'File Transfers Log Entry';

    fields
    {
        field(1; "Entry No."; BigInteger)
        {
            Caption = 'Entry No.';
        }
        field(2; "Transfer Type"; Option)
        {
            Caption = 'Transfer Type';
            OptionCaption = ' ,Local,FTP,FTPS,SFTP';
            OptionMembers = " ","Local",FTP,FTPS,SFTP;
        }
        field(3; "Source No."; Code[20])
        {
            Caption = 'Source No.';
        }
        field(4; "Source Line No."; Integer)
        {
            Caption = 'Line No.';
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
        field(8; "Local Folder"; Text[250])
        {
            Caption = 'Local Folder';
        }
        field(9; "Remote Folder"; Text[250])
        {
            Caption = 'Remote Folder';
        }
        field(10; Filename; Text[250])
        {
            Caption = 'Filename';
        }
        field(11; "File Date"; Date)
        {
            Caption = 'File Date';
        }
        field(12; "File Time"; Time)
        {
            Caption = 'File Time';
        }
        field(13; "File Moved"; Boolean)
        {
            Caption = 'File moved ';
        }
        field(14; "Event Date"; Date)
        {
            Caption = 'Event Date';
        }
        field(15; "Event Time"; Time)
        {
            Caption = 'Event Time';
        }
        field(16; "Locale MD5-Checksum"; Code[32])
        {
            Caption = 'Locale MD5-Checksum';
        }
        field(17; "Remote MD5-Checksum"; Code[32])
        {
            Caption = 'Remote MD5-Checksum';
        }
        field(19; "Start Time"; DateTime)
        {
            Caption = 'Start Time';
        }
        field(20; "End Time"; DateTime)
        {
            Caption = 'End Time';
        }
        field(21; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
        }
        field(22; "Error Text"; Text[250])
        {
            Caption = 'Error Text';
        }
        field(23; "Successfully Transfered"; Boolean)
        {
            Caption = 'Successfully transfered';
        }
        field(24; "Transfered by User ID"; Code[50])
        {
            Caption = 'Transfered by User ID';
            Editable = false;
        }
        field(25; "Target Type"; Integer)
        {
            Caption = 'Target Type';
        }
        field(26; "Target Subtype"; Option)
        {
            Caption = 'Target Subtype';
            OptionCaption = '0,1,2,3,4,5,6,7,8,9';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9";
        }
        field(27; "Target No."; Code[20])
        {
            Caption = 'Target No.';
        }
        field(28; "Event No."; Integer)
        {
            Caption = 'Vorgangsnr.';
        }
        field(29; Processed; Boolean)
        {
            Caption = 'Processed';
        }
        field(30; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Send,Receive';
            OptionMembers = Send,Receive;
        }
        field(31; "Overwrite Allowed"; Boolean)
        {
            Caption = 'Overwrite Allowed';
            InitValue = true;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Source No.", "Source Line No.", "Event Date", "Has Error")
        {
        }
        key(Key3; "Target Type", "Target Subtype", "Target No.")
        {
        }
        key(Key4; "Event No.", "Event Date")
        {
        }
    }

    fieldgroups
    {
    }
}

