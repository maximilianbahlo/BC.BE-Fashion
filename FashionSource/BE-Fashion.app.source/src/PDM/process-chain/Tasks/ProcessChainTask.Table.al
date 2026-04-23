namespace BeTerna.PDM.ProcessChain.Task;
using BeTerna.PDM.ProcessChain.TargetDocument;
using BeTerna.PDM.ProcessChain.Template;
using Microsoft.CRM.Team;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
table 5079436 "Process Chain Task"
{

    Caption = 'Process Chain Task';
    DrillDownPageId = "Process Chain Tasks";
    LookupPageId = "Process Chain Tasks";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "Process Chain Templ Ln" = r;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
            NotBlank = true;
        }
        field(5; Description; Text[80])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(6; "Description 2"; Text[80])
        {
            Caption = 'Description 2';
            ToolTip = 'Specifies the Description 2.';
        }

        field(10; Responsibility; Code[20])
        {
            Caption = 'Responsibility';
            TableRelation = "Salesperson/Purchaser" where("BET FN Process Chain Person" = const(true));
            ToolTip = 'Specifies the Responsibility.';
            trigger OnValidate()
            var
                ProcessChainTaskMgt: Codeunit "Process Chain Task Mgt";
            begin
                ProcessChainTaskMgt.ProcessChainTaskOnValidateResponsibility(Rec);
            end;
        }
        field(11; Team; Code[10])
        {
            Caption = 'Responsibility Team';
            TableRelation = if ("Responsibility" = filter(= '')) Team.Code where("BET FN Process Chain Team" = const(true))
            else
            if ("Responsibility" = filter(<> '')) "Team Salesperson"."Team Code" where("Salesperson Code" = field(Responsibility), "BET FN Process Chain Team" = const(true));
            ToolTip = 'Specifies the Responsibility Team.';
            Editable = true;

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
    begin
        CheckDeletProcessChainTask(Rec);
    end;

    local procedure CheckDeletProcessChainTask(ProcessChainTask: Record "Process Chain Task")
    var
        ProcessChainTemplLn: Record "Process Chain Templ Ln";
        DeleteMsgErr: Label 'Process Chain Task is used in Process Chain Template Line';
    begin
        ProcessChainTemplLn.Reset();
        ProcessChainTemplLn.SetCurrentKey("Task Code");
        ProcessChainTemplLn.SetRange("Task Code", ProcessChainTask.Code);
        if not ProcessChainTemplLn.IsEmpty() then
            Error(DeleteMsgErr);

    end;

}

