namespace BeTerna.PDM.ProcessChain.Task;
using Microsoft.CRM.Team;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
codeunit 5232533 "Process Chain Task Mgt"
{
    Access = Public;
    Permissions = tabledata "Team Salesperson" = r;

    /// <summary>
    /// [ProcessChain] Process Chain Task OnValidate Responsibility
    /// </summary>
    /// <param name="ProcessChainTask"></param>
    procedure ProcessChainTaskOnValidateResponsibility(var ProcessChainTask: Record "Process Chain Task")
    var
        TeamSalesperson: Record "Team Salesperson";
    begin
        if ProcessChainTask.Responsibility = '' then
            ProcessChainTask.Team := ''
        else begin
            TeamSalesperson.Reset();
            TeamSalesperson.SetCurrentKey("Salesperson Code");
            TeamSalesperson.SetRange("Salesperson Code", ProcessChainTask.Responsibility);
            TeamSalesperson.SetRange("BET FN Process Chain Team", true);
            if TeamSalesperson.Find('-') and (TeamSalesperson.Next() = 0) then
                ProcessChainTask.Team := TeamSalesperson."Team Code"
            else
                ProcessChainTask.Team := '';
        end;
    end;
}
