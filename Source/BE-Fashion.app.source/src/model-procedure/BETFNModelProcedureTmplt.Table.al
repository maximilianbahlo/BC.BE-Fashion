/// <summary>
/// [model-procedure]
/// Modules: 
/// </summary>
table 5138675 "BET FN Model Procedure Tmplt"
{
    // Fashion PK

    Caption = 'Model Procedur Template';
    DrillDownPageID = "BET FN Model Procedure Tmplt";
    LookupPageID = "BET FN Model Procedure Tmplt";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(4; "Process Chain Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Chain Type';
            Description = 'Process Chain';
            InitValue = Shipment;
            OptionCaption = 'PDM,Shipment';
            OptionMembers = PDM,Shipment;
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
        ModelProcedurTemplateLine_LT: Record "BET FN Model Proc Tmplt Ln";
    begin
        ModelProcedurTemplateLine_LT.SetRange(Code, Code);
        ModelProcedurTemplateLine_LT.DeleteAll();
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

