namespace BeTerna.PDM.ProcessChain.Team;
using Microsoft.CRM.Team;
using System.Security.User;

/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
codeunit 5138700 "Process Chain Team Mgt"
{
    Access = Public;
    Permissions =
        tabledata "Team Salesperson" = r,
        tabledata Team = r,
        tabledata "Salesperson/Purchaser" = r,
        tabledata "User Setup" = r;

    #region Check Functions

    local procedure CheckValidateProcessChainMainTeamOnTeam(Team: Record Team)
    var
        TeamSalesperson: Record "Team Salesperson";
        AssignedSalespersonErr: Label 'Not allowed to set Process Chain Main Team on Team with assigned Salespersons.';
    begin
        TeamSalesperson.Reset();
        TeamSalesperson.SetRange("Team Code", Team."Code");
        if not TeamSalesperson.IsEmpty() then
            Error(AssignedSalespersonErr);
    end;

    #endregion Check Functions


    #region Process Functions

    local procedure GetFieldsFromTeamToTeamSalesperson(var TeamSalesperson: Record "Team Salesperson")
    var
        Team: Record Team;
    begin
        Team.Get(TeamSalesperson."Team Code");
        TeamSalesperson."BET FN Process Chain Team" := Team."BET FN Process Chain Team";
    end;
    /// <summary>
    /// [ProcessChain] Get the Process Chain Main Team for the User.
    /// </summary>
    /// <returns></returns>
    procedure GetProcessChainMainTeamForUser(): Code[10]
    var
        UserSetup: Record "User Setup";
        TeamSalesperson: Record "Team Salesperson";
    begin
        if not UserSetup.Get(UserId()) then
            exit('');

        TeamSalesperson.Reset();
        TeamSalesperson.SetRange("Salesperson Code", UserSetup."BET FN Proc Chain Resp Person");
        TeamSalesperson.SetRange("BET FN Process Chain Team", true);
        if TeamSalesperson.FindFirst() then
            exit(TeamSalesperson."Team Code");
        exit('');
    end;
    #endregion Process Functions

    #region Validate Fkt. 
    local procedure CheckSalesPersonOnTeamSalesPerson(TeamSalesperson: Record "Team Salesperson")
    var
        Team: Record Team;
        Salesperson: Record "Salesperson/Purchaser";
    begin
        if TeamSalesperson."Salesperson Code" = '' then
            exit;

        if not Team.Get(TeamSalesperson."Team Code") then
            exit;
        if Team."BET FN Process Chain Team" and Salesperson.Get(TeamSalesperson."Salesperson Code") then
            Salesperson.TestField("BET FN Process Chain Person", true);
    end;
    #endregion Validate Fkt. 

    #region Eventsubsriber
    [EventSubscriber(ObjectType::Table, Database::Team, OnAfterValidateEvent, "BET FN Process Chain Team", true, true)]
    local procedure OnAfterValidateProcessChainMainTeam(var Rec: Record Team; var xRec: Record Team; CurrFieldNo: Integer)
    begin
        CheckValidateProcessChainMainTeamOnTeam(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Team Salesperson", OnBeforeInsertEvent, '', false, false)]
    local procedure OnBeforeInsertTeamSalesperson(var Rec: Record "Team Salesperson"; RunTrigger: Boolean)
    begin
        GetFieldsFromTeamToTeamSalesperson(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Team Salesperson", OnAfterValidateEvent, "Salesperson Code", false, false)]
    local procedure OnValidateSalesPersonOnTeamSalesPerson(var Rec: Record "Team Salesperson")
    begin
        CheckSalesPersonOnTeamSalesPerson(Rec);
    end;
    #endregion Eventsubsriber
}
