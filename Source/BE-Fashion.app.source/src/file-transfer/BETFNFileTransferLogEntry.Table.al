#if ONPREM
/// <summary>
/// [file-transfer]
/// Modules: 
/// </summary>
table 5407800 "BET FN File Transfer Log Entry"
{
    // beterna StK 13.10.17 - Erstellt

    Caption = 'File Transfers Log Entry';

    fields
    {
        field(1; "Entry No."; BigInteger)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(2; "Transfer Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Type';
            OptionCaption = ' ,Local,FTP,FTPS,SFTP';
            OptionMembers = " ","Local",FTP,FTPS,SFTP;
        }
        field(3; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
        }
        field(4; "Source Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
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
        field(8; "Local Folder"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Local Folder';
        }
        field(9; "Remote Folder"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Remote Folder';
        }
        field(10; Filename; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Filename';
        }
        field(11; "File Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'File Date';
        }
        field(12; "File Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'File Time';
        }
        field(13; "File Moved"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'File moved ';
        }
        field(14; "Event Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Event Date';
        }
        field(15; "Event Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Event Time';
        }
        field(16; "Locale MD5-Checksum"; Code[32])
        {
            DataClassification = CustomerContent;
            Caption = 'Locale MD5-Checksum';
        }
        field(17; "Remote MD5-Checksum"; Code[32])
        {
            DataClassification = CustomerContent;
            Caption = 'Remote MD5-Checksum';
        }
        field(19; "Start Time"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Time';
        }
        field(20; "End Time"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'End Time';
        }
        field(21; "Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Has Error';
        }
        field(22; "Error Text"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Text';
        }
        field(23; "Successfully Transfered"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Successfully transfered';
        }
        field(24; "Transfered by User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfered by User ID';
            Editable = false;
        }
        field(25; "Target Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Target Type';
        }
        field(26; "Target Subtype"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Target Subtype';
            OptionCaption = '0,1,2,3,4,5,6,7,8,9';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9";
        }
        field(27; "Target No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Target No.';
        }
        field(28; "Event No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Vorgangsnr.';
        }
        field(29; Processed; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Processed';
        }
        field(30; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            OptionCaption = 'Send,Receive';
            OptionMembers = Send,Receive;
        }
        field(31; "Overwrite Allowed"; Boolean)
        {
            DataClassification = CustomerContent;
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
#endif