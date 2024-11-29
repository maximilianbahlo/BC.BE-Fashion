/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079224 "BET FN Division"
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 5079312 Def. No. Series

    Caption = 'Division';
    DrillDownPageId = "BET FN Division";
    LookupPageId = "BET FN Division";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            Description = 'BEDAV USC 30.04.2013 Property NotBlank auf YES gesetzt';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(5079312; "Def. No. Series"; Code[20])
        {
            Caption = 'Def. No. Series';
            Description = 'PDM, beterna CLI 15.08.19 #1334 Code10 > Code20';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the default number series.';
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
        FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_LTR: RecordRef;
    begin
        RecRefToCheck_LTR.GetTable(Rec);
        FashionCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

