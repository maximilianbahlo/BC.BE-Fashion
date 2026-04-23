namespace BeTerna.PDM.ProcessChain.Activitie;
using BeTerna.PDM.ProcessChain.Team;
using System.Security.User;
codeunit 5232625 "Process Chain Cue Mgt"
{
    Access = Public;
    Permissions = tabledata "User Setup" = r;

    /// <summary>
    /// [ProcessChain] Set the filter on the process chain cue.
    /// </summary>
    /// <param name="ProcessChainCue"></param>
    procedure SetProcessChainFilterOnPDMCue(var ProcessChainCue: Record "Process Chain Cue")
    var
        UserSetup: Record "User Setup";
        ProcessChainTeamMgt: Codeunit "Process Chain Team Mgt";
    begin
        ProcessChainCue.SetFilter("PC Overdue Date Filter", '..%1', WorkDate());
        if not UserSetup.Get(UserId()) then
            Clear(UserSetup);
        ProcessChainCue.SetFilter("PC Responsibility Filter", UserSetup."BET FN Proc Chain Resp Person");
        ProcessChainCue.SetFilter("PC Responsibility Team Filter", ProcessChainTeamMgt.GetProcessChainMainTeamForUser());
    end;


}
