#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable LC0048
#pragma warning disable AA0247

codeunit 5594440 "BET FD Create Agent"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';

    trigger OnRun()
    begin
        CreateAgents();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo agents
    /// </summary>
    /// <param name="BETFNAgent"></param>
    /// <param name="AgentCode"></param>
    /// <param name="CommissionPctg"></param>
    /// <param name="CommissionCode"></param>
    /// <param name="Description"></param>
    /// <param name="AccountingType"></param>
    /// <param name="AssignedNo"></param>
    /// <param name="AccountCommission"></param>
    local procedure CreateAgent(var BETFNAgent: Record "BET FN Agent"; AgentCode: Code[20]; CommissionPctg: Decimal; CommissionCode: Code[20]; Description: Text[50]; AccountingType: Option; AssignedNo: Code[20]; AccountCommission: Code[20])
    begin
        // if not BETFNAgent.Get(AgentCode) then begin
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
        // BETFNAgent.Insert(true);
    end;
    // end;

    /// <summary>
    /// Assigns BE-terna Fashion Demo agents
    /// </summary>
    /// <param name="BETFNAgentsAssigned"></param>
    /// <param name="MainAgentCodeCode"></param>
    /// <param name="SubAgentCodeCode"></param>
    local procedure AssignAgents(var BETFNAgentsAssigned: Record "BET FN Agents Assigned"; MainAgentCodeCode: Code[20]; SubAgentCodeCode: Code[20])
    begin
        if not BETFNAgentsAssigned.Get(MainAgentCodeCode, SubAgentCodeCode) then begin
            BETFNAgentsAssigned.Init();
            BETFNAgentsAssigned."Main Agent No." := MainAgentCodeCode;
            BETFNAgentsAssigned.Validate("Sub Agent No.", SubAgentCodeCode);
            // BETFNAgentsAssigned.Insert(true);
        end;
    end;

    /// <summary>
    /// Creates and assigns fashion agents
    /// </summary>
    local procedure CreateAgents()
    var
        BETFNAgents: Record "BET FN Agent";
        BETFNAgentsAssigned: Record "BET FN Agents Assigned";
    begin
        Clear(BETFNAgents);
        CreateAgent(BETFNAgents, '001', 3, '', 'Katarina Cvetkovic', BETFNAgents."Accounting Type"::"Sales Credit Memo", '10001', '8508');
        Clear(BETFNAgents);
        CreateAgent(BETFNAgents, '002', 0, 'F1', 'Orfanidis Vasilios', BETFNAgents."Accounting Type"::"Sales Credit Memo", '20001', '8508');
        Clear(BETFNAgents);
        CreateAgent(BETFNAgents, '003', 1, '', 'Esbjerg Skind', BETFNAgents."Accounting Type"::"Sales Credit Memo", '90000', '8508');
        Clear(BETFNAgents);
        CreateAgent(BETFNAgents, '004', 0, 'N1', 'Nikola Nikolic', BETFNAgents."Accounting Type"::"Sales Credit Memo", '10200', '8508');
        Clear(BETFNAgents);
        CreateAgent(BETFNAgents, '005', 3.5, '', 'Meyer Roland', BETFNAgents."Accounting Type"::"Sales Credit Memo", '10300', '8508');
        Clear(BETFNAgents);
        CreateAgent(BETFNAgents, '006', 0, 'N3', 'Jean Drescher', BETFNAgents."Accounting Type"::"Sales Credit Memo", '10300', '8508');
        Clear(BETFNAgents);
        CreateAgent(BETFNAgents, '010', 0, 'N3', 'Roland Grafner', BETFNAgents."Accounting Type"::"Sales Credit Memo", '10200', '8508');
        Clear(BETFNAgents);
        CreateAgent(BETFNAgents, '020', 5, '', 'Siegmar Junghans', BETFNAgents."Accounting Type"::"Sales Credit Memo", '90000', '8508');
        Clear(BETFNAgents);
        CreateAgent(BETFNAgents, '666', 0, 'E1', 'Max Muster', BETFNAgents."Accounting Type"::"Sales Credit Memo", '10001', '8508');
        Clear(BETFNAgents);
        CreateAgent(BETFNAgents, '999', 0, '', 'Zentralbearbeitung', BETFNAgents."Accounting Type"::"Sales Credit Memo", '10001', '8508');

        AssignAgents(BETFNAgentsAssigned, '005', '003');
    end;
}