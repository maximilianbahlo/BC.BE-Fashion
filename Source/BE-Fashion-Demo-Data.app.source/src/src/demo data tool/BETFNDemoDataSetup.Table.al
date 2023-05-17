table 50500 "BET FN Demo Data Setup"
{
    Caption = 'Demo Data Setup';
    DataPerCompany = false;
    ReplicateData = false;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Primary Key';
        }
        field(2; "Country/Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Country/Region Code';
            Editable = false;
        }
        field(3; "Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
        }
        field(4; "Language Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Language Code';
        }
        field(5; "Starting Year"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Starting Year';

            trigger OnValidate()
            begin
                "Working Date" := DMY2Date(1, 1, "Starting Year");
            end;
        }
        field(6; "Working Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Working Date';
        }
        field(7; "Data Language ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Data Language ID';
            TableRelation = "Windows Language" WHERE("Globally Enabled" = CONST(true),
                                                      "STX File Exist" = CONST(true));
            InitValue = 1031;

            trigger OnValidate()
            begin
                CalcFields("Data Language Name");
                WindLanguage.Reset();
                WindLanguage.Get("Data Language ID");
                Validate("Language Code", WindLanguage."Abbreviated Name");
            end;
        }
        field(8; "Data Language Name"; Text[80])
        {
            CalcFormula = Lookup("Windows Language".Name WHERE("Language ID" = FIELD("Data Language ID")));
            Caption = 'Data Language Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(9; "Data Type"; Enum "BET FN Data Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Data Type';
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    var
        WindLanguage: Record "Windows Language";
        XRETAIL: Label 'RETAIL';

    procedure RetailCode(): Code[10]
    begin
        exit(XRETAIL);
    end;
}

