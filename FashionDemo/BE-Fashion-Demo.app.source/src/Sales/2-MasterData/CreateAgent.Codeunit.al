namespace BeTerna.Fashion.Demo.Sales;

using BeTerna.Fashion.Demo.Tool;

codeunit 5240947 "Create Agent"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Agent" = ri,
        tabledata "BET FN Agents Assigned" = ri;

    var
        BETFNAgentsGlobal: Record "BET FN Agent";
        BETFNAgentsAssignedGlobal: Record "BET FN Agents Assigned";
        AgentLbl: Codeunit "Sales Labels";
        CommissionModule: Codeunit "Create Commission";
        CustomerModule: Codeunit "Create Fashion Customer";
        CommisionModule: Codeunit "Create Commission";


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateAgentMaximilianBahlo();
        CreateAgentOrfanidisVasilios();
        CreateAgentEsbjergSkind();
        CreateAgentNikolaNikolic();
        CreateAgentMeyerRoland();
        CreateAgentJeanDrescher();
        CreateAgentZentralbearbeitung();
        AssignAgent();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateAgentRolandGrafner();
        CreateAgentSiegmarJunghans();
        CreateAgentMaxMuster();
    end;

    procedure CreateAgentMaximilianBahlo(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent001Tok(), 3, '', AgentLbl.GetMaximilianBahloLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", CustomerModule.CreateCustomerFashionExpress(), CommisionModule.CreateCommissionLineN3()."Commission Code");
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentOrfanidisVasilios(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent002Tok(), 0, CommissionModule.CreateCommissionLineF1()."Commission Code", AgentLbl.GetOrfanidisVasiliosLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", CustomerModule.CreateCustomerChicTrendsLtd(), CommisionModule.CreateCommissionLineN3()."Commission Code");
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentEsbjergSkind(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent003Tok(), 1, '', AgentLbl.GetEsbjergSkindLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", CustomerModule.CreateCustomerEtherealEleganceKG90000(), CommisionModule.CreateCommissionLineN3()."Commission Code");
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentNikolaNikolic(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent004Tok(), 0, CommissionModule.CreateCommissionLineN1()."Commission Code", AgentLbl.GetNikolaNikolicLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", CustomerModule.CreateCustomerTrendyWaysGmbH(), CommisionModule.CreateCommissionLineN3()."Commission Code");
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentMeyerRoland(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent005Tok(), 3.5, '', AgentLbl.GetMeyerRolandLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", CustomerModule.CreateCustomerActiveChicKG(), CommisionModule.CreateCommissionLineN3()."Commission Code");
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentJeanDrescher(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent006Tok(), 0, CommissionModule.CreateCommissionLineF1()."Commission Code", AgentLbl.GetJeanDrescherLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", CustomerModule.CreateCustomerActiveChicKG(), CommisionModule.CreateCommissionLineN3()."Commission Code");
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentRolandGrafner(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent010Tok(), 0, CommissionModule.CreateCommissionLineF1()."Commission Code", AgentLbl.GetRolandGrafnerLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", CustomerModule.CreateCustomerTrendyWaysGmbH(), CommisionModule.CreateCommissionLineN3()."Commission Code");
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentSiegmarJunghans(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent020Tok(), 5, '', AgentLbl.GetSiegmarJunghansLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", CustomerModule.CreateCustomerEtherealEleganceKG90000(), CommisionModule.CreateCommissionLineN3()."Commission Code");
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentMaxMuster(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent666Tok(), 0, CommissionModule.CreateCommissionLineE1()."Commission Code", AgentLbl.GetMaxMusterLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", CustomerModule.CreateCustomerFashionExpress(), CommisionModule.CreateCommissionLineN3()."Commission Code");
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentZentralbearbeitung(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent999Tok(), 0, '', AgentLbl.GetZentralbearbeitungLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", CustomerModule.CreateCustomerFashionExpress(), CommisionModule.CreateCommissionLineN3()."Commission Code");
        exit(BETFNAgentsGlobal)
    end;

    procedure AssignAgent(): Record "BET FN Agents Assigned"
    begin
        AssignAgents(BETFNAgentsAssignedGlobal, CreateAgentMeyerRoland().Code, CreateAgentEsbjergSkind().Code);
        exit(BETFNAgentsAssignedGlobal)
    end;

    // TODO: Replace Option with Enum once "BET FN Agent"."Accounting Type" is migrated to Enum in the main app (LC0088)
#pragma warning disable LC0088
    local procedure CreateAgent(var BETFNAgent: Record "BET FN Agent"; AgentCode: Code[20]; CommissionPctg: Decimal; CommissionCode: Code[20]; Description: Text[50]; AccountingType: Option; AssignedNo: Code[20]; AccountCommission: Code[20])
#pragma warning restore LC0088
    begin
        if not BETFNAgent.Get(AgentCode) then begin
            BETFNAgent.Init();
            BETFNAgent.Validate(Code, AgentCode);

            if CommissionCode = '' then
                BETFNAgent.Validate("Commission %", CommissionPctg)
            else
                BETFNAgent.Validate("Commission Code", CommissionCode);

            BETFNAgent.Validate(Description, Description);
            BETFNAgent.Validate("Accounting Type", AccountingType);
            BETFNAgent.Validate("Assigned No.", AssignedNo);
            BETFNAgent.Validate("G/L Account Commission", AccountCommission);
            BETFNAgent.Insert(true);
        end;
    end;

    local procedure AssignAgents(var BETFNAgentsAssigned: Record "BET FN Agents Assigned"; MainAgentCode: Code[20]; SubAgentCode: Code[20])
    begin
        if not BETFNAgentsAssigned.Get(MainAgentCode, SubAgentCode) then begin
            BETFNAgentsAssigned.Init();
            BETFNAgentsAssigned.Validate("Main Agent No.", MainAgentCode);
            BETFNAgentsAssigned.Validate("Sub Agent No.", SubAgentCode);
            BETFNAgentsAssigned.Insert(true);
        end;
    end;
}