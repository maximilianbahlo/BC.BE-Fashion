table 5079288 "BET FN Item Request Setup"
{
    Caption = 'Item Request Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(2; "Availability Location Group"; Code[10])
        {
            Caption = 'Location Group';
            TableRelation = "BET FN Location Group";

        }
        field(3; "Rejection Date Formula"; DateFormula)
        {
            Caption = 'Rejection Date Formula';
        }
        field(4; "Tranfer-from Location Calc."; Enum "BET FN Item Request Loc Calc")
        {
            Caption = 'Tranfer-from Location Calc.';
        }
        field(5; "Item Request Nos."; Code[20])
        {
            Caption = 'Item Request Nos.';
            TableRelation = "No. Series";
        }
        field(6; "Archive Document"; Boolean)
        {
            Caption = 'Archive Document';
            InitValue = true;
        }
        field(7; "Release Transfer Orders"; Boolean)
        {
            Caption = 'Release Transfer Orders';
            InitValue = true;
        }
        field(8; "Open Matrix for Scan"; Boolean)
        {
            Caption = 'Open Matrix for Scan';
            InitValue = true;
        }
        field(9; "Cancel Reason necessary"; Boolean)
        {
            Caption = 'Cancel Reason necessary';
        }
        field(20; "Salesperson mandatory"; Boolean)
        {
            Caption = 'Salesperson mandatory';
            InitValue = true;
        }
        field(21; "Address mandatory"; Boolean)
        {
            Caption = 'Address mandatory';
            InitValue = true;
        }
        field(22; "Post-Code mandatory"; Boolean)
        {
            Caption = 'Post-Code mandatory';
            InitValue = true;
        }
        field(23; "City mandatory"; Boolean)
        {
            Caption = 'City mandatory';
            InitValue = true;
        }
        field(24; "Country/Region mandatory"; Boolean)
        {
            Caption = 'Country/Region mandatory';
            InitValue = true;
        }
        field(25; "E-Mail mandatory"; Boolean)
        {
            Caption = 'E-Mail mandatory';
            InitValue = true;
        }
        field(26; "Phone No. mandatory"; Boolean)
        {
            Caption = 'Phone No. mandatory';
            InitValue = true;
        }
        field(27; "Forward Cancel Transfer Order"; Boolean)
        {
            Caption = 'Forward Canceled Transfer Order';
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }
}
