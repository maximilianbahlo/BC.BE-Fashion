table 5407801 "File Transfer Setup"
{
    // beterna USC 05.02.18 alle Nummernserie-Felder auf Code20 umgestellt (Upgrade NAV2018)

    Caption = 'File Transfer Setup';

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            Editable = false;
        }
        field(2; "File Transfer is active"; Boolean)
        {
            Caption = 'File Transfer is active';
        }
        field(3; "File Transfer Nos."; Code[20])
        {
            Caption = 'File Transfer Nos.';
            TableRelation = "No. Series";
        }
        field(4; "Default Sleep Time Betw. Files"; Integer)
        {
            BlankZero = true;
            Caption = 'Default Sleep time between filetransfers (ms)';
        }
        field(5; "Default Max. No. of Filetrans."; Integer)
        {
            Caption = 'Default Max. No. of Filetransfers';
        }
        field(6; "Default Deactivate MD5 Check"; Boolean)
        {
            Caption = 'Default Deactivate MD5 check';
        }
        field(7; "Only Allow Transfers By UserID"; Code[50])
        {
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

