/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
table 5138695 "BET FN Admeasurement Col Tmplt"
{
    Caption = 'Admeas. Column Template';
    DrillDownPageId = "BET FN Admeasurement Col Tmplt";
    LookupPageId = "BET FN Admeasurement Col Tmplt";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Admeas Col Tmplt Ln" = rd;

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
        BETFNAdmeasColTmpltLn: Record "BET FN Admeas Col Tmplt Ln";
    begin
        BETFNAdmeasColTmpltLn.Reset();
        BETFNAdmeasColTmpltLn.SetRange("Admeas. Template Column Header", Code);
        BETFNAdmeasColTmpltLn.DeleteAll(true);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}
