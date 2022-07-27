/// <summary>
/// [import-export-interface]
/// Modules: 
/// </summary>
table 5407539 "BET FN Import Export Path"
{
    // # 1077

    Caption = 'Import/Export Path';
    DrillDownPageID = "BET FN Import Export Paths";
    LookupPageID = "BET FN Import Export Paths";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "Productive Path"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Productive Path';

            trigger OnValidate()
            begin
                if (CopyStr("Productive Path", StrLen("Productive Path"), 1) <> '\') and not "File Name" then
                    "Productive Path" += '\';
            end;
        }
        field(4; "Test Path"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Test Path';

            trigger OnValidate()
            begin
                if (CopyStr("Test Path", StrLen("Test Path"), 1) <> '\') and not "File Name" then
                    "Test Path" += '\';
            end;
        }
        field(5; "File Name"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Dateiname';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

