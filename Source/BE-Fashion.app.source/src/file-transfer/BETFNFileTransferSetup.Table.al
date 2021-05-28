#if ONPREM
/// <summary>
/// [file-transfer]
/// Modules: 
/// </summary>
table 5407801 "BET FN File Transfer Setup"
{
    // beterna USC 05.02.18 alle Nummernserie-Felder auf Code20 umgestellt (Upgrade NAV2018)

    Caption = 'File Transfer Setup';

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Primary Key';
            Editable = false;
        }
        field(2; "File Transfer is active"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'File Transfer is active';
        }
        field(3; "File Transfer Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'File Transfer Nos.';
            TableRelation = "No. Series";
        }
        field(4; "Default Sleep Time Betw. Files"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Default Sleep time between filetransfers (ms)';
        }
        field(5; "Default Max. No. of Filetrans."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Default Max. No. of Filetransfers';
        }
        field(6; "Default Deactivate MD5 Check"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Default Deactivate MD5 check';
        }
        field(7; "Only Allow Transfers By UserID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Only Allow Transfers By UserID';
            TableRelation = User."User Name";
            ValidateTableRelation = false;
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
}
#endif