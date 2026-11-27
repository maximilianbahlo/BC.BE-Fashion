namespace BeTerna.Fashion.Commission.Demo;

using BeTerna.Fashion.Commission.Agent;
using BeTerna.Fashion.Demo.Sales;
using BeTerna.Fashion.Demo.Tool;

codeunit 5595267 AssignAgentCommission
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Agent" = rm;

    trigger OnRun()
    var
        CreateDemoCommission: Codeunit CreateDemoCommission;
        DemoToolHelper: Codeunit "Demo Tool Helper";
        SalesLabels: Codeunit "Sales Labels";
    begin
        TryAssign(SalesLabels.GetAgent001Tok(), '', 3);
        TryAssign(SalesLabels.GetAgent002Tok(), CreateDemoCommission.CreateCommissionLineF1()."Commission Code", 0);
        TryAssign(SalesLabels.GetAgent003Tok(), '', 1);
        TryAssign(SalesLabels.GetAgent004Tok(), CreateDemoCommission.CreateCommissionLineN1()."Commission Code", 0);
        TryAssign(SalesLabels.GetAgent005Tok(), '', 3.5);
        TryAssign(SalesLabels.GetAgent006Tok(), CreateDemoCommission.CreateCommissionLineF1()."Commission Code", 0);

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        TryAssign(SalesLabels.GetAgent010Tok(), CreateDemoCommission.CreateCommissionLineF1()."Commission Code", 0);
        TryAssign(SalesLabels.GetAgent020Tok(), '', 5);
        TryAssign(SalesLabels.GetAgent666Tok(), CreateDemoCommission.CreateCommissionLineE1()."Commission Code", 0);
    end;

    local procedure TryAssign(AgentCode: Code[20]; CommissionCode: Code[20]; CommissionRate: Decimal)
    var
        BETFNAgent: Record "BET FN Agent";
    begin
        // Agents are created by the Fashion Sales demo module; values set by a previous run or by the user are kept.
        if not BETFNAgent.Get(AgentCode) then
            exit;
        if (BETFNAgent."BETFN Commission Code" <> '') or (BETFNAgent."BETFN Commission Rate" <> 0) then
            exit;

        if CommissionCode <> '' then
            BETFNAgent.Validate("BETFN Commission Code", CommissionCode)
        else
            BETFNAgent.Validate("BETFN Commission Rate", CommissionRate);
        BETFNAgent.Modify(true);
    end;
}
