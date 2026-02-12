/// <summary>
/// [model-procedure]
/// Modules: 
/// </summary>
table 5138675 "BET FN Model Procedure Tmplt"
{
    // Fashion PK

    Caption = 'Model Procedur Template';
    DrillDownPageId = "BET FN Model Procedure Tmplt";
    LookupPageId = "BET FN Model Procedure Tmplt";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Model Proc Tmplt Ln" = rd;
    ObsoleteState = Pending;
    ObsoleteReason = '#37157 Removed due to Process Chain Otimization';
    ObsoleteTag = '26.0';

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(4; "Process Chain Type"; Option)
        {
            Caption = 'Process Chain Type';
            InitValue = Shipment;
            OptionCaption = 'PDM,Shipment';
            OptionMembers = PDM,Shipment;
            ToolTip = 'Specifies the Process Chain Type.';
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

