/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079281 "BET FN Main Waregroup"
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 5079312 Def. No. Series

    Caption = 'Main Waregroup';
    DrillDownPageId = "BET FN Main Waregroup";
    LookupPageId = "BET FN Main Waregroup";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            Description = 'BEDAV USC 30.04.2013 Property NotBlank YES';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; Division; Code[10])
        {
            Caption = 'Divison Code';
            TableRelation = "BET FN Division";
            ToolTip = 'Specifies the Division.';
        }
        field(4; "Division Description"; Text[30])
        {

            CalcFormula = lookup("BET FN Division".Description where(Code = field(Division)));
            Caption = 'Division Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Division Description.';
        }
        field(5079312; "Def. No. Series"; Code[20])
        {
            Caption = 'Def. No. Series';
            Description = 'PDM, beterna CLI 15.08.19 #1334 Code10 > Code20';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the Default No. Series.';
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
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

