namespace BeTerna.PDM.ProcessChain.Template;
using BeTerna.PDM.ProcessChain.Task;
using Microsoft.CRM.Team;
using BeTerna.PDM.ProcessChain.TargetDocument;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
table 5079438 "Process Chain Templ Ln"
{
    Caption = ' Process Chain Template Line';
    DataClassification = CustomerContent;
    LookupPageId = "Process Chain Templ Ln";
    DrillDownPageId = "Process Chain Templ Ln";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            TableRelation = "Process Chain Templ Hdr";
            ToolTip = 'Specifies the Code.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the Line No.';
        }
        field(4; "Task Code"; Code[10])
        {
            Caption = 'Task Code';
            TableRelation = "Process Chain Task";

            ToolTip = 'Specifies the Task Code.';
            trigger OnValidate()
            var
                ProcessChainTmplMgt: Codeunit "Process Chain Tmpl Mgt";
            begin
                ProcessChainTmplMgt.GetTaskValuesForProcessChainTmplLine(Rec);
            end;
        }
        field(5; "Task Description"; Text[80])
        {
            Caption = 'Task Description';
            ToolTip = 'Specifies the Task Description.';
        }
        field(6; "Task Description 2"; Text[80])
        {
            Caption = 'Description 2';
            ToolTip = 'Specifies the Task Description 2.';
        }
        field(10; Responsibility; Code[20])
        {
            Caption = 'Responsibility';
            TableRelation = "Salesperson/Purchaser" where("BET FN Process Chain Person" = const(true));
            ToolTip = 'Specifies the Responsibility.';
            trigger OnValidate()
            var
                ProcessChainTemplMgt: codeunit "Process Chain Tmpl Mgt";
            begin
                ProcessChainTemplMgt.ProcessChainTemplLnOnValidateResponsibility(Rec);
            end;
        }
        field(11; Team; Code[10])
        {
            Caption = 'Responsibility Team';
            TableRelation = if ("Responsibility" = filter(= '')) Team.Code where("BET FN Process Chain Team" = const(true))
            else
            if ("Responsibility" = filter(<> '')) "Team Salesperson"."Team Code" where("Salesperson Code" = field(Responsibility), "BET FN Process Chain Team" = const(true));

            ToolTip = 'Specifies the Responsibility Team.';
            Editable = false;
        }
        field(12; "Duration"; DateFormula)
        {
            Caption = 'Duration';
            ToolTip = 'Specifies the Duration.';
        }
        field(13; "Update Due Date Direction"; Enum "Update Due Date Direct")
        {
            Caption = 'Update Due Date Direction';
            ToolTip = 'Specifies how to update the Due Date by Confirmed Date.';
        }
        field(14; "Receiver Type"; Enum "Proc Chain Handle Trg Doc")
        {
            Caption = 'Receiver Type';
            ToolTip = 'Specifies the typ of Receiver.';
        }
        field(50; "Next Task Code"; Code[10])
        {
            Caption = 'Next Task Code';
            TableRelation = "Process Chain Task";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the next Task Code.';
            trigger OnValidate()
            var
                ProcessChainTmplMgt: Codeunit "Process Chain Tmpl Mgt";
            begin
                ProcessChainTmplMgt.CheckProcessChaingTemplateLn(Rec, CurrFieldNo);
            end;

        }
        field(100; "Hdr. Description"; Text[30])
        {
            Caption = 'Header Description';
            ToolTip = 'Specifies the Header Description.';
            FieldClass = FlowField;
            CalcFormula = lookup("Process Chain Templ Hdr".Description where("Code" = field("Code")));
            Editable = false;
        }
    }
    keys
    {
        key(Key1; "Code", "Line No.")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
    }
}