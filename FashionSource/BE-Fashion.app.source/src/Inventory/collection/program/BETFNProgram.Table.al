/// <summary>
/// [program]
/// Modules: 
/// </summary>
table 5079228 "BET FN Program"
{

    Caption = 'Program';
    DataCaptionFields = "Code";
    DrillDownPageId = "BET FN Program";
    LookupPageId = "BET FN Program";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Programs Assigned" = rd;

    fields
    {
        field(1; "Code"; Code[20])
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
        field(3; "Description 2"; Text[30])
        {
            Caption = 'Description 2';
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

    trigger OnDelete()
    var
        ProgrAssi_LT: Record "BET FN Programs Assigned";
    begin
        ProgrAssi_LT.Reset();
        ProgrAssi_LT.SetRange("Program", Code);
        ProgrAssi_LT.DeleteAll();
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

