namespace BeTerna.Fashion.Demo.Sales;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.DemoData.Finance;
using Microsoft.Finance.GeneralLedger.Account;

codeunit 5241247 "Create Agent"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Agent" = ri,
        tabledata "BET FN Agents Assigned" = ri,
        tabledata "G/L Account" = r;

    var
        BETFNAgentsGlobal: Record "BET FN Agent";
        BETFNAgentsAssignedGlobal: Record "BET FN Agents Assigned";
        AgentLbl: Codeunit "Sales Labels";
        CustomerModule: Codeunit "Create Fashion Customer";
        GLAccountModule: Codeunit "Create G/L Account";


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
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent001Tok(), AgentLbl.GetMaximilianBahloLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", CustomerModule.CreateCustomerFashionExpress(), GLAccountModule.Miscellaneous());
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentOrfanidisVasilios(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent002Tok(), AgentLbl.GetOrfanidisVasiliosLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", CustomerModule.CreateCustomerChicTrendsLtd(), GLAccountModule.Miscellaneous());
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentEsbjergSkind(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent003Tok(), AgentLbl.GetEsbjergSkindLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", CustomerModule.CreateCustomerEtherealEleganceKG90000(), GLAccountModule.Miscellaneous());
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentNikolaNikolic(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent004Tok(), AgentLbl.GetNikolaNikolicLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", CustomerModule.CreateCustomerTrendyWaysGmbH(), GLAccountModule.Miscellaneous());
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentMeyerRoland(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent005Tok(), AgentLbl.GetMeyerRolandLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", CustomerModule.CreateCustomerActiveChicKG(), GLAccountModule.Miscellaneous());
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentJeanDrescher(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent006Tok(), AgentLbl.GetJeanDrescherLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", CustomerModule.CreateCustomerActiveChicKG(), GLAccountModule.Miscellaneous());
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentRolandGrafner(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent010Tok(), AgentLbl.GetRolandGrafnerLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", CustomerModule.CreateCustomerTrendyWaysGmbH(), GLAccountModule.Miscellaneous());
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentSiegmarJunghans(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent020Tok(), AgentLbl.GetSiegmarJunghansLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", CustomerModule.CreateCustomerEtherealEleganceKG90000(), GLAccountModule.Miscellaneous());
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentMaxMuster(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent666Tok(), AgentLbl.GetMaxMusterLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", CustomerModule.CreateCustomerFashionExpress(), GLAccountModule.Miscellaneous());
        exit(BETFNAgentsGlobal)
    end;

    procedure CreateAgentZentralbearbeitung(): Record "BET FN Agent"
    begin
        Clear(BETFNAgentsGlobal);
        CreateAgent(BETFNAgentsGlobal, AgentLbl.GetAgent999Tok(), AgentLbl.GetZentralbearbeitungLbl(), BETFNAgentsGlobal."Accounting Type"::"Sales Credit Memo", CustomerModule.CreateCustomerFashionExpress(), GLAccountModule.Miscellaneous());
        exit(BETFNAgentsGlobal)
    end;

    procedure AssignAgent(): Record "BET FN Agents Assigned"
    begin
        AssignAgents(BETFNAgentsAssignedGlobal, CreateAgentMeyerRoland().Code, CreateAgentEsbjergSkind().Code);
        exit(BETFNAgentsAssignedGlobal)
    end;

#pragma warning disable LC0088
    local procedure CreateAgent(var BETFNAgent: Record "BET FN Agent"; AgentCode: Code[20]; Description: Text[50]; AccountingType: Option; AssignedNo: Code[20]; AccountCommission: Code[20])
#pragma warning restore LC0088
    var
        GLAccount: Record "G/L Account";
    begin
        if not BETFNAgent.Get(AgentCode) then begin
            BETFNAgent.Init();
            BETFNAgent.Validate(Code, AgentCode);
            BETFNAgent.Validate(Description, Description);
            BETFNAgent.Validate("Accounting Type", AccountingType);
            BETFNAgent.Validate("Assigned No.", AssignedNo);
            BETFNAgent.Validate("G/L Account Commission", AccountCommission);
            GLAccount.SetLoadFields("Account Type", "Direct Posting", Blocked);
            if not GLAccount.Get(AccountCommission) then
                BETFNAgent.FieldError("G/L Account Commission");
            GLAccount.TestField("Account Type", GLAccount."Account Type"::Posting);
            GLAccount.TestField("Direct Posting", true);
            GLAccount.TestField(Blocked, false);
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