namespace BeTerna.Fashion.Demo.Sales;

using BeTerna.Fashion.Demo.Tool;

codeunit 5240947 "Create Agent"
{
    Access = Internal;
    Permissions =
                    tabledata "BET FN Agent" = rimd,
                    tabledata "BET FN Agents Assigned" = rimd;

    var
        BETFNAgentsGlobal: Record "BET FN Agent";
        BETFNAgentsAssignedGlobal: Record "BET FN Agents Assigned";
        AgentLbl: Codeunit "Sales Labels";
        CommissionModule: Codeunit "Create Commission";


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateAgentKatarinaCvetkovic();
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

    procedure CreateAgentKatarinaCvetkovic(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent001Tok(), 3, '', AgentLbl.GetKatarinaCvetkovicLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", AgentLbl.GetAccount10001Tok(), AgentLbl.GetAccount8508Tok());
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentOrfanidisVasilios(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent002Tok(), 0, CommissionModule.CreateCommissionFormula(), AgentLbl.GetOrfanidisVasiliosLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", AgentLbl.GetAccount20001Tok(), AgentLbl.GetAccount8508Tok());
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentEsbjergSkind(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent003Tok(), 1, '', AgentLbl.GetEsbjergSkindLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", AgentLbl.GetAccount90000Tok(), AgentLbl.GetAccount8508Tok());
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentNikolaNikolic(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent004Tok(), 0, CommissionModule.CreateCommissionNetTurnover1Pct(), AgentLbl.GetNikolaNikolicLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", AgentLbl.GetAccount10200Tok(), AgentLbl.GetAccount8508Tok());
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentMeyerRoland(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent005Tok(), 3.5, '', AgentLbl.GetMeyerRolandLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", AgentLbl.GetAccount10300Tok(), AgentLbl.GetAccount8508Tok());
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentJeanDrescher(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent006Tok(), 0, CommissionModule.CreateCommissionNetTurnover3Pct(), AgentLbl.GetJeanDrescherLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", AgentLbl.GetAccount10300Tok(), AgentLbl.GetAccount8508Tok());
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentRolandGrafner(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent010Tok(), 0, CommissionModule.CreateCommissionNetTurnover3Pct(), AgentLbl.GetRolandGrafnerLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", AgentLbl.GetAccount10200Tok(), AgentLbl.GetAccount8508Tok());
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentSiegmarJunghans(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent020Tok(), 5, '', AgentLbl.GetSiegmarJunghansLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", AgentLbl.GetAccount90000Tok(), AgentLbl.GetAccount8508Tok());
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentMaxMuster(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent666Tok(), 0, CommissionModule.CreateCommissionAmount(), AgentLbl.GetMaxMusterLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", AgentLbl.GetAccount10001Tok(), AgentLbl.GetAccount8508Tok());
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentZentralbearbeitung(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent999Tok(), 0, '', AgentLbl.GetZentralbearbeitungLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", AgentLbl.GetAccount10001Tok(), AgentLbl.GetAccount8508Tok());
        exit(BETFNAgentsGlobal)
    end;

    procedure AssignAgent(): Record "BET FN Agents Assigned"
    begin
        AssignAgents(BETFNAgentsAssignedGlobal, CreateAgentMeyerRoland().Code, CreateAgentEsbjergSkind().Code);
        exit(BETFNAgentsAssignedGlobal)
    end;

    local procedure CreateAgent(var BETFNAgent: Record "BET FN Agent"; AgentCode: Code[20]; CommissionPctg: Decimal; CommissionCode: Code[20]; Description: Text[50]; AccountingType: Option; AssignedNo: Code[20]; AccountCommission: Code[20])
    begin
        if not BETFNAgent.Get(AgentCode) then begin
            BETFNAgent.Init();
            BETFNAgent.Code := AgentCode;

            if CommissionCode = '' then
                BETFNAgent.Validate("Commission %", CommissionPctg)
            else
                BETFNAgent.Validate("Commission Code", CommissionCode);

            BETFNAgent.Description := Description;
            BETFNAgent."Accounting Type" := AccountingType;
            BETFNAgent."Assigned No." := AssignedNo;
            BETFNAgent."G/L Account Commission" := AccountCommission;
            BETFNAgent.Insert(true);
        end;
    end;

    local procedure AssignAgents(var BETFNAgentsAssigned: Record "BET FN Agents Assigned"; MainAgentCodeCode: Code[20]; SubAgentCodeCode: Code[20])
    begin
        if not BETFNAgentsAssigned.Get(MainAgentCodeCode, SubAgentCodeCode) then begin
            BETFNAgentsAssigned.Init();
            BETFNAgentsAssigned."Main Agent No." := MainAgentCodeCode;
            BETFNAgentsAssigned.Validate("Sub Agent No.", SubAgentCodeCode);
            BETFNAgentsAssigned.Insert(true);
        end;
    end;
}