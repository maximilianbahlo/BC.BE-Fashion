/// <summary>
/// [import-export-interface]
/// Modules: 
/// </summary>
table 5407539 "BET FN Import Export Path"
{
    // # 1077

    Caption = 'Import/Export Path';
    DrillDownPageId = "BET FN Import Export Paths";
    LookupPageId = "BET FN Import Export Paths";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "Productive Path"; Text[250])
        {
            Caption = 'Productive Path';
            ToolTip = 'Specifies the Productive Path.';
            trigger OnValidate()
            begin
                if (CopyStr("Productive Path", StrLen("Productive Path"), 1) <> '\') and not "File Name" then
                    "Productive Path" += '\';
            end;
        }
        field(4; "Test Path"; Text[250])
        {
            Caption = 'Test Path';
            ToolTip = 'Specifies the Test Path.';
            trigger OnValidate()
            begin
                if (CopyStr("Test Path", StrLen("Test Path"), 1) <> '\') and not "File Name" then
                    "Test Path" += '\';
            end;
        }
        field(5; "File Name"; Boolean)
        {
            Caption = 'Dateiname';
            ToolTip = 'Specifies the File Name.';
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

