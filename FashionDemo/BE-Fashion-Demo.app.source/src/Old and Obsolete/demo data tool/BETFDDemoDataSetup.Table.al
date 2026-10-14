#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AL0717
#pragma warning disable AA0247
table 5594430 "BET FD Demo Data Setup"
{
    ObsoleteState = Removed;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';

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
            // TableRelation = "Windows Language" WHERE("Globally Enabled" = CONST(true),
            //   "STX File Exist" = CONST(true));
            InitValue = 1031;

            trigger OnValidate()
            begin
                // CalcFields("Data Language Name");
                // WindowsLanguage.Reset();
                // WindowsLanguage.Get("Data Language ID");
                // Validate("Language Code", WindowsLanguage."Abbreviated Name");
            end;
        }
        field(8; "Data Language Name"; Text[80])
        {
            // CalcFormula = Lookup("Windows Language".Name WHERE("Language ID" = FIELD("Data Language ID")));
            Caption = 'Data Language Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(9; "Data Type"; Enum "BET FD Data Type")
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

    // var
    // WindowsLanguage: Record "Windows Language";
    // XRETAILTxt: Label 'RETAIL';

    procedure RetailCode(): Code[10]
    begin
        // exit(XRETAILTxt);
    end;
}

