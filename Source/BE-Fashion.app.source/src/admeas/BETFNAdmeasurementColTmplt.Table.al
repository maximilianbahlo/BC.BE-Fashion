/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
//#pragma implicitwith disable
table 5138695 "BET FN Admeasurement Col Tmplt"
{
    Caption = 'Admeas. Column Template';
    DrillDownPageID = "BET FN Admeasurement Col Tmplt";
    LookupPageID = "BET FN Admeasurement Col Tmplt";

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
        "Admeas.TemplateColumnLine_LT": Record "BET FN Admeas Col Tmplt Ln";
    begin
        "Admeas.TemplateColumnLine_LT".Reset();
        "Admeas.TemplateColumnLine_LT".SetRange("Admeas. Template Column Header", Code);
        "Admeas.TemplateColumnLine_LT".DeleteAll(true);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

//#pragma implicitwith restore

