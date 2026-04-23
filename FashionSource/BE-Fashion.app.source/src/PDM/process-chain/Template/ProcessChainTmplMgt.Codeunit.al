namespace BeTerna.PDM.ProcessChain.Template;
using BeTerna.PDM.ProcessChain.Document;
using BeTerna.PDM.ProcessChain.Task;
using Microsoft.CRM.Team;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
codeunit 5138645 "Process Chain Tmpl Mgt"
{
    Access = Public;
    Permissions =
        tabledata "Team Salesperson" = r,
        tabledata "Process Chain Task" = r,
        tabledata "Process Chain Hdr Tp As" = r;

    /// <summary>
    /// [ProcessChain] Validate Responsibility field in Process Chain Template Line.
    /// </summary>
    /// <param name="ProcessChainTemplLn"></param>
    procedure ProcessChainTemplLnOnValidateResponsibility(var ProcessChainTemplLn: Record "Process Chain Templ Ln")
    var
        TeamSalesperson: Record "Team Salesperson";
    begin
        if ProcessChainTemplLn.Responsibility = '' then
            ProcessChainTemplLn.Team := ''
        else begin
            TeamSalesperson.Reset();
            TeamSalesperson.SetCurrentKey("Salesperson Code");
            TeamSalesperson.SetRange("Salesperson Code", ProcessChainTemplLn.Responsibility);
            TeamSalesperson.SetRange("BET FN Process Chain Team", true);
            if TeamSalesperson.Find('-') and (TeamSalesperson.Next() = 0) then
                ProcessChainTemplLn.Team := TeamSalesperson."Team Code"
            else
                ProcessChainTemplLn.Team := '';
        end;
    end;


    //Process Chain Task ------------------------------------------------------------------------------------
    /// <summary>
    /// [ProcessChain] Get Task values for Process Chain Template Line.
    /// </summary>
    /// <param name="ProcessChainTemplLn"></param>
    procedure GetTaskValuesForProcessChainTmplLine(var ProcessChainTemplLn: Record "Process Chain Templ Ln")
    var
        ProcessChainTask: Record "Process Chain Task";
        xProcessChainTemplLn: Record "Process Chain Templ Ln";
        IsHandled: Boolean;
    begin
        xProcessChainTemplLn := ProcessChainTemplLn;
        ProcessChainTemplLn.Init();
        ProcessChainTemplLn.Code := xProcessChainTemplLn.Code;
        ProcessChainTemplLn."Line No." := xProcessChainTemplLn."Line No.";
        if ProcessChainTask.Get(xProcessChainTemplLn."Task Code") then begin
            ProcessChainTemplLn."Task Code" := ProcessChainTask.Code;
            ProcessChainTemplLn.Validate("Task Description", ProcessChainTask.Description);
            ProcessChainTemplLn.Validate("Task Description 2", ProcessChainTask."Description 2");
            ProcessChainTemplLn.Validate(Responsibility, ProcessChainTask.Responsibility);
            ProcessChainTemplLn.Validate(Team, ProcessChainTask.Team);
            ProcessChainTemplLn.Validate("Duration", ProcessChainTask."Duration");
            ProcessChainTemplLn.Validate("Update Due Date Direction", ProcessChainTask."Update Due Date Direction");
            ProcessChainTemplLn.Validate("Receiver Type", ProcessChainTask."Receiver Type");

            OnAfterGetTaskValuesForProcessChainTmplLine(ProcessChainTemplLn, ProcessChainTask, IsHandled);
        end;
    end;

    /// <summary>
    /// [ProcessChain] Check if Task Code and Next Task Code are the same.
    /// </summary>
    /// <param name="ProcessChainTemplLn"></param>
    /// <param name="CurrFieldNo"></param>
    procedure CheckProcessChaingTemplateLn(ProcessChainTemplLn: Record "Process Chain Templ Ln"; CurrFieldNo: Integer)
    var
        SameTaskErr: Label '%1 and %2 could not be the same.', Comment = '%1 = Task Code; %2 = Next Task Code';
    begin
        case CurrFieldNo of
            ProcessChainTemplLn.FieldNo("Next Task Code"):
                begin
                    ProcessChainTemplLn.TestField("Task Code");
                    if ProcessChainTemplLn."Task Code" = ProcessChainTemplLn."Next Task Code" then
                        Error(SameTaskErr, ProcessChainTemplLn.FieldCaption("Task Code"), ProcessChainTemplLn.FieldCaption("Next Task Code"));
                end;
        end;
    end;

    /// <summary>
    /// [ProcessChain] Check if Process Chain Template Header is used in Process Chain.
    /// </summary>
    /// <param name="ProcessChainTemplHdr"></param>
    procedure CheckProcessChainTemplHdrIsUsedInProcessChain(var ProcessChainTemplHdr: Record "Process Chain Templ Hdr")
    var
        ProcessChainHdrTpAs: Record "Process Chain Hdr Tp As";
        DeleteMsgErr: Label 'Process Chain Template Header is used in Process Chain';
    begin
        ProcessChainHdrTpAs.Reset();
        ProcessChainHdrTpAs.SetCurrentKey("Template Code");
        ProcessChainHdrTpAs.SetRange("Template Code", ProcessChainTemplHdr.Code);
        if not ProcessChainHdrTpAs.IsEmpty() then
            Error(DeleteMsgErr);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetTaskValuesForProcessChainTmplLine(var ProcessChainTemplLn: Record "Process Chain Templ Ln"; ProcessChainTask: Record "Process Chain Task"; var IsHandled: Boolean)
    begin
    end;
}
