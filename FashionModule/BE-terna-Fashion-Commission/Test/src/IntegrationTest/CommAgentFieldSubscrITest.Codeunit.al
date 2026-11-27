namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Journal;
using Microsoft.Purchases.Document;
using Microsoft.Sales.Customer;
using Microsoft.Sales.Document;
using Microsoft.Sales.History;
using BeTerna.Fashion.Commission.Setup;

#pragma warning disable PC0037 // Fixtures seed initial values; the actions under test validate explicitly.
codeunit 91043 "Comm Agent Field Subscr ITest"
{
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;
    Access = Public;

    var
        Assert: Codeunit Assert;
        CommissionScenario: Codeunit "Commission Scenario";
        CommissionErrorHelper: Codeunit CommissionErrorHelper;
        IsInitialized: Boolean;

    [Test]
    procedure MainAgentUnknownCodeRejectedThroughTestPage()
    var
        Agent: Record "BET FN Agent";
        AgentBeforeValidation: Record "BET FN Agent";
        AgentsAssigned: Record "BET FN Agents Assigned";
        Commission: Record Commission;
        AgentPage: TestPage "BET FN Agent List";
    begin
        // [FEATURE] Commission / AGT-02 / Main-agent validation
        // [SCENARIO] An unknown module code is rejected without changing the agent.
        // [GIVEN] A persisted agent with rate 7 and a code absent from Commission.
        CreateMainAgentForValidation(Agent, AgentsAssigned, Commission);
        Agent."BETFN Commission Rate" := 7;
        Agent.Modify(false);
        AgentBeforeValidation := Agent;
        Commission.Delete(true);
        Commit(); // Preserve the fixture for database assertions after the expected error.
        AgentPage.OpenEdit();
        AgentPage.GoToRecord(Agent);

        // [WHEN] The unknown commission code is entered on the Core agent page.
        asserterror AgentPage."BETFN Commission Code".SetValue(Commission.Code);

        // [THEN] The relation error identifies the field, unknown code and target table.
        Assert.ExpectedError(Agent.FieldCaption("BETFN Commission Code"));
        Assert.ExpectedError(Commission.Code);
        Assert.ExpectedError(Commission.TableCaption());
        AgentPage.Close();
        VerifyMainAgentCommission(AgentBeforeValidation, AgentsAssigned, '', 7);
    end;

    [Test]
    procedure SubAgentUnknownCodeRejectedThroughTestPage()
    var
        AgentsAssigned: Record "BET FN Agents Assigned";
        AssignmentBeforeValidation: Record "BET FN Agents Assigned";
        Commission: Record Commission;
        AgentsAssignedPage: TestPage "BET FN Agents Assigned List";
    begin
        // [FEATURE] Commission / AGT-01 / Sub-agent validation
        // [SCENARIO] An unknown module code leaves the existing assignment unchanged.
        // [GIVEN] A persisted assignment with rate 7 and an absent commission code.
        CreateSubAgentAssignment(AgentsAssigned, Commission);
        AgentsAssigned."BETFN Comm Rate (Sub Agent)" := 7;
        AgentsAssigned.Insert(true);
        AssignmentBeforeValidation := AgentsAssigned;
        Commission.Delete(true);
        Commit(); // Preserve the fixture for database assertions after the expected error.
        AgentsAssignedPage.OpenEdit();
        AgentsAssignedPage.GoToRecord(AgentsAssigned);

        // [WHEN] The unknown commission code is entered on the Core assignment page.
        asserterror AgentsAssignedPage."BETFN Comm. Code (Sub Agent)".SetValue(Commission.Code);

        // [THEN] The relation error is specific and no commission state is persisted.
        Assert.ExpectedError(AgentsAssigned.FieldCaption("BETFN Comm Code (Sub Agent)"));
        Assert.ExpectedError(Commission.Code);
        Assert.ExpectedError(Commission.TableCaption());
        AgentsAssignedPage.Close();
        if not AgentsAssigned.Get(AssignmentBeforeValidation."Main Agent No.", AssignmentBeforeValidation."Sub Agent No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(AgentsAssigned.TableCaption(), AssignmentBeforeValidation."Main Agent No.", AssignmentBeforeValidation."Sub Agent No.");
        AgentsAssigned.TestField(SystemId, AssignmentBeforeValidation.SystemId);
        AgentsAssigned.TestField("BETFN Comm Code (Sub Agent)", '');
        AgentsAssigned.TestField("BETFN Comm Rate (Sub Agent)", 7);
    end;

    [Test]
    procedure MainAgentAcceptsCommissionCodeWhenEmpty()
    var
        Agent: Record "BET FN Agent";
        AgentBeforeValidation: Record "BET FN Agent";
        AgentsAssigned: Record "BET FN Agents Assigned";
        Commission: Record Commission;
    begin
        // [FEATURE] Commission / AGT-02 / Main-agent validation
        // [SCENARIO] An empty agent accepts a valid module commission code.
        // [GIVEN] A persisted Core agent with no commission and one assignment.
        CreateMainAgentForValidation(Agent, AgentsAssigned, Commission);
        AgentBeforeValidation := Agent;

        // [WHEN] A valid module commission code is validated and saved.
        Agent.Validate("BETFN Commission Code", Commission.Code);
        Agent.Modify(true);

        // [THEN] The exact code is stored without changing general agent data.
        VerifyMainAgentCommission(AgentBeforeValidation, AgentsAssigned, Commission.Code, 0);
    end;

    [Test]
    procedure MainAgentAcceptsFixedRateWhenEmpty()
    var
        Agent: Record "BET FN Agent";
        AgentBeforeValidation: Record "BET FN Agent";
        AgentsAssigned: Record "BET FN Agents Assigned";
        Commission: Record Commission;
    begin
        // [FEATURE] Commission / AGT-02 / Main-agent validation
        // [SCENARIO] An empty agent accepts a fixed commission rate.
        // [GIVEN] A persisted Core agent with no commission and one assignment.
        CreateMainAgentForValidation(Agent, AgentsAssigned, Commission);
        AgentBeforeValidation := Agent;

        // [WHEN] A fixed commission rate of 7 is validated and saved.
        Agent.Validate("BETFN Commission Rate", 7);
        Agent.Modify(true);

        // [THEN] The exact rate is stored without changing general agent data.
        VerifyMainAgentCommission(AgentBeforeValidation, AgentsAssigned, '', 7);
    end;

    [Test]
    procedure MainAgentCommissionCodeReplacesFixedRate()
    var
        Agent: Record "BET FN Agent";
        AgentBeforeValidation: Record "BET FN Agent";
        AgentsAssigned: Record "BET FN Agents Assigned";
        Commission: Record Commission;
    begin
        // [FEATURE] Commission / AGT-02 / Main-agent validation
        // [SCENARIO] A valid commission code replaces the existing fixed rate.
        // [GIVEN] A persisted Core agent with a fixed rate of 7.
        CreateMainAgentForValidation(Agent, AgentsAssigned, Commission);
        Agent."BETFN Commission Rate" := 7;
        Agent.Modify(false);
        AgentBeforeValidation := Agent;

        // [WHEN] The new commission code is validated and saved.
        Agent.Validate("BETFN Commission Code", Commission.Code);
        Agent.Modify(true);

        // [THEN] The entered code survives clearing the opposite rate.
        VerifyMainAgentCommission(AgentBeforeValidation, AgentsAssigned, Commission.Code, 0);
    end;

    [Test]
    procedure MainAgentFixedRateReplacesCommissionCode()
    var
        Agent: Record "BET FN Agent";
        AgentBeforeValidation: Record "BET FN Agent";
        AgentsAssigned: Record "BET FN Agents Assigned";
        Commission: Record Commission;
    begin
        // [FEATURE] Commission / AGT-02 / Main-agent validation
        // [SCENARIO] A fixed commission rate replaces the existing code.
        // [GIVEN] A persisted Core agent with a valid module commission code.
        CreateMainAgentForValidation(Agent, AgentsAssigned, Commission);
        Agent."BETFN Commission Code" := Commission.Code;
        Agent.Modify(false);
        AgentBeforeValidation := Agent;

        // [WHEN] A fixed commission rate of 7 is validated and saved.
        Agent.Validate("BETFN Commission Rate", 7);
        Agent.Modify(true);

        // [THEN] The entered rate survives clearing the opposite code.
        VerifyMainAgentCommission(AgentBeforeValidation, AgentsAssigned, '', 7);
    end;

    [Test]
    procedure MainAgentEmptyCommissionCodeClearsFixedRate()
    var
        Agent: Record "BET FN Agent";
        AgentBeforeValidation: Record "BET FN Agent";
        AgentsAssigned: Record "BET FN Agents Assigned";
        Commission: Record Commission;
    begin
        // [FEATURE] Commission / AGT-02 / Main-agent validation
        // [SCENARIO] Validating an empty code clears the existing fixed rate.
        // [GIVEN] A persisted Core agent with a fixed rate of 7.
        CreateMainAgentForValidation(Agent, AgentsAssigned, Commission);
        Agent."BETFN Commission Rate" := 7;
        Agent.Modify(false);
        AgentBeforeValidation := Agent;

        // [WHEN] An empty commission code is validated and saved.
        Agent.Validate("BETFN Commission Code", '');
        Agent.Modify(true);

        // [THEN] Both module commission fields are empty.
        VerifyMainAgentCommission(AgentBeforeValidation, AgentsAssigned, '', 0);
    end;

    [Test]
    procedure MainAgentZeroFixedRateClearsCommissionCode()
    var
        Agent: Record "BET FN Agent";
        AgentBeforeValidation: Record "BET FN Agent";
        AgentsAssigned: Record "BET FN Agents Assigned";
        Commission: Record Commission;
    begin
        // [FEATURE] Commission / AGT-02 / Main-agent validation
        // [SCENARIO] Validating a zero rate clears the existing commission code.
        // [GIVEN] A persisted Core agent with a valid module commission code.
        CreateMainAgentForValidation(Agent, AgentsAssigned, Commission);
        Agent."BETFN Commission Code" := Commission.Code;
        Agent.Modify(false);
        AgentBeforeValidation := Agent;

        // [WHEN] A zero commission rate is validated and saved.
        Agent.Validate("BETFN Commission Rate", 0);
        Agent.Modify(true);

        // [THEN] Both module commission fields are empty.
        VerifyMainAgentCommission(AgentBeforeValidation, AgentsAssigned, '', 0);
    end;

    [Test]
    procedure MainAgentCommissionCodeValidatesThroughTestPage()
    var
        Agent: Record "BET FN Agent";
        AgentBeforeValidation: Record "BET FN Agent";
        AgentsAssigned: Record "BET FN Agents Assigned";
        Commission: Record Commission;
        AgentPage: TestPage "BET FN Agent List";
    begin
        // [FEATURE] Commission / AGT-02 / Main-agent validation
        // [SCENARIO] The existing Core agent page switches a fixed rate to a code.
        // [GIVEN] A persisted Core agent with a fixed rate of 7.
        CreateMainAgentForValidation(Agent, AgentsAssigned, Commission);
        Agent."BETFN Commission Rate" := 7;
        Agent.Modify(false);
        AgentBeforeValidation := Agent;
        AgentPage.OpenEdit();
        AgentPage.GoToRecord(Agent);

        // [WHEN] The module commission code is entered on the page.
        AgentPage."BETFN Commission Code".SetValue(Commission.Code);
        AgentPage.Close();

        // [THEN] The exact entered code and all unrelated data are preserved.
        VerifyMainAgentCommission(AgentBeforeValidation, AgentsAssigned, Commission.Code, 0);
    end;

    [Test]
    procedure MainAgentFixedRateValidatesThroughTestPage()
    var
        Agent: Record "BET FN Agent";
        AgentBeforeValidation: Record "BET FN Agent";
        AgentsAssigned: Record "BET FN Agents Assigned";
        Commission: Record Commission;
        AgentPage: TestPage "BET FN Agent List";
    begin
        // [FEATURE] Commission / AGT-02 / Main-agent validation
        // [SCENARIO] The existing Core agent page switches a code to a fixed rate.
        // [GIVEN] A persisted Core agent with a valid module commission code.
        CreateMainAgentForValidation(Agent, AgentsAssigned, Commission);
        Agent."BETFN Commission Code" := Commission.Code;
        Agent.Modify(false);
        AgentBeforeValidation := Agent;
        AgentPage.OpenEdit();
        AgentPage.GoToRecord(Agent);

        // [WHEN] A fixed commission rate of 7 is entered on the page.
        AgentPage."BETFN Commission %".SetValue(7);
        AgentPage.Close();

        // [THEN] The exact entered rate and all unrelated data are preserved.
        VerifyMainAgentCommission(AgentBeforeValidation, AgentsAssigned, '', 7);
    end;

    [Test]
    procedure MainAgentEmptyCodeClearsThroughTestPage()
    var
        Agent: Record "BET FN Agent";
        AgentBeforeValidation: Record "BET FN Agent";
        AgentsAssigned: Record "BET FN Agents Assigned";
        Commission: Record Commission;
        AgentPage: TestPage "BET FN Agent List";
    begin
        // [FEATURE] Commission / AGT-02 / Main-agent validation
        // [SCENARIO] Clearing a commission code on the page removes commission.
        // [GIVEN] A persisted Core agent with a valid module commission code.
        CreateMainAgentForValidation(Agent, AgentsAssigned, Commission);
        Agent."BETFN Commission Code" := Commission.Code;
        Agent.Modify(false);
        AgentBeforeValidation := Agent;
        AgentPage.OpenEdit();
        AgentPage.GoToRecord(Agent);

        // [WHEN] The existing commission code is cleared on the page.
        AgentPage."BETFN Commission Code".SetValue('');
        AgentPage.Close();

        // [THEN] Both module fields are empty and general agent data is unchanged.
        VerifyMainAgentCommission(AgentBeforeValidation, AgentsAssigned, '', 0);
    end;

    [Test]
    procedure MainAgentZeroRateClearsThroughTestPage()
    var
        Agent: Record "BET FN Agent";
        AgentBeforeValidation: Record "BET FN Agent";
        AgentsAssigned: Record "BET FN Agents Assigned";
        Commission: Record Commission;
        AgentPage: TestPage "BET FN Agent List";
    begin
        // [FEATURE] Commission / AGT-02 / Main-agent validation
        // [SCENARIO] Setting the fixed rate to zero on the page removes commission.
        // [GIVEN] A persisted Core agent with a fixed commission rate of 7.
        CreateMainAgentForValidation(Agent, AgentsAssigned, Commission);
        Agent."BETFN Commission Rate" := 7;
        Agent.Modify(false);
        AgentBeforeValidation := Agent;
        AgentPage.OpenEdit();
        AgentPage.GoToRecord(Agent);

        // [WHEN] The fixed commission rate is changed to zero on the page.
        AgentPage."BETFN Commission %".SetValue(0);
        AgentPage.Close();

        // [THEN] Both module fields are empty and general agent data is unchanged.
        VerifyMainAgentCommission(AgentBeforeValidation, AgentsAssigned, '', 0);
    end;

    [Test]
    procedure SubAgentRateValidatesThroughTestPage()
    var
        AgentsAssigned: Record "BET FN Agents Assigned";
        AssignmentBeforeValidation: Record "BET FN Agents Assigned";
        Commission: Record Commission;
        AgentsAssignedPage: TestPage "BET FN Agents Assigned List";
    begin
        // [FEATURE] Commission / AGT-01 / Sub-agent validation
        // [SCENARIO] The assignment page switches an existing code to a fixed rate.
        // [GIVEN] A persisted sub-agent assignment with a valid commission code.
        CreateSubAgentAssignment(AgentsAssigned, Commission);
        AgentsAssigned."BETFN Comm Code (Sub Agent)" := Commission.Code;
        AgentsAssigned.Insert(true);
        AssignmentBeforeValidation := AgentsAssigned;
        AgentsAssignedPage.OpenEdit();
        AgentsAssignedPage.GoToRecord(AgentsAssigned);

        // [WHEN] A fixed commission rate of 7 is entered on the page.
        AgentsAssignedPage."BETFN Commission % (Sub Agent)".SetValue(7);
        AgentsAssignedPage.Close();

        // [THEN] The rate survives clearing the code on the same assignment.
        VerifyStoredSubAgentCommission(AssignmentBeforeValidation, '', 7);
    end;

    [Test]
    procedure SubAgentEmptyCodeClearsThroughTestPage()
    var
        AgentsAssigned: Record "BET FN Agents Assigned";
        AssignmentBeforeValidation: Record "BET FN Agents Assigned";
        Commission: Record Commission;
        AgentsAssignedPage: TestPage "BET FN Agents Assigned List";
    begin
        // [FEATURE] Commission / AGT-01 / Sub-agent validation
        // [SCENARIO] Clearing the assignment code on the page removes commission.
        // [GIVEN] A persisted assignment with a valid commission code.
        CreateSubAgentAssignment(AgentsAssigned, Commission);
        AgentsAssigned."BETFN Comm Code (Sub Agent)" := Commission.Code;
        AgentsAssigned.Insert(true);
        AssignmentBeforeValidation := AgentsAssigned;
        AgentsAssignedPage.OpenEdit();
        AgentsAssignedPage.GoToRecord(AgentsAssigned);

        // [WHEN] The existing commission code is cleared on the page.
        AgentsAssignedPage."BETFN Comm. Code (Sub Agent)".SetValue('');
        AgentsAssignedPage.Close();

        // [THEN] Both commission fields are empty on the same assignment.
        VerifyStoredSubAgentCommission(AssignmentBeforeValidation, '', 0);
    end;

    [Test]
    procedure SubAgentZeroRateClearsThroughTestPage()
    var
        AgentsAssigned: Record "BET FN Agents Assigned";
        AssignmentBeforeValidation: Record "BET FN Agents Assigned";
        Commission: Record Commission;
        AgentsAssignedPage: TestPage "BET FN Agents Assigned List";
    begin
        // [FEATURE] Commission / AGT-01 / Sub-agent validation
        // [SCENARIO] A zero fixed rate on the assignment page removes commission.
        // [GIVEN] A persisted assignment with a fixed commission rate of 7.
        CreateSubAgentAssignment(AgentsAssigned, Commission);
        AgentsAssigned."BETFN Comm Rate (Sub Agent)" := 7;
        AgentsAssigned.Insert(true);
        AssignmentBeforeValidation := AgentsAssigned;
        AgentsAssignedPage.OpenEdit();
        AgentsAssignedPage.GoToRecord(AgentsAssigned);

        // [WHEN] The fixed commission rate is changed to zero on the page.
        AgentsAssignedPage."BETFN Commission % (Sub Agent)".SetValue(0);
        AgentsAssignedPage.Close();

        // [THEN] Both commission fields are empty on the same assignment.
        VerifyStoredSubAgentCommission(AssignmentBeforeValidation, '', 0);
    end;

    [Test]
    procedure SubAgentStoredNumberClearsCommissionCode()
    var
        AgentsAssigned: Record "BET FN Agents Assigned";
        AssignmentBeforeValidation: Record "BET FN Agents Assigned";
        ForeignAssignment: Record "BET FN Agents Assigned";
        Commission: Record Commission;
        MainAgentBeforeValidation: Record "BET FN Agent";
        SubAgentBeforeValidation: Record "BET FN Agent";
    begin
        // [FEATURE] Commission / AGT-01 / Sub-agent validation
        // [SCENARIO] Clearing a stored assignment preserves agents and foreign data.
        // [GIVEN] A persisted assignment with a code and an unrelated sentinel.
        CreateStoredSubAgentAssignment(AgentsAssigned, ForeignAssignment, Commission, MainAgentBeforeValidation, SubAgentBeforeValidation);
        AgentsAssigned."BETFN Comm Code (Sub Agent)" := Commission.Code;
        AgentsAssigned.Modify(false);
        AssignmentBeforeValidation := AgentsAssigned;

        // [WHEN] The sub-agent number is cleared and the changed key is persisted.
        AgentsAssigned.Rename(AgentsAssigned."Main Agent No.", '');
        if not AgentsAssigned.Get(AgentsAssigned."Main Agent No.", '') then
            CommissionErrorHelper.ThrowErrorRecordNotFound(AgentsAssigned.TableCaption(), AgentsAssigned."Main Agent No.", '');
        AgentsAssigned.Validate("Sub Agent No.", '');
        AgentsAssigned.Modify(true);

        // [THEN] The same assignment has no commission; all other data is preserved.
        VerifyClearedStoredAssignment(AssignmentBeforeValidation, ForeignAssignment, MainAgentBeforeValidation, SubAgentBeforeValidation);
    end;

    [Test]
    procedure SubAgentStoredNumberClearsFixedRate()
    var
        AgentsAssigned: Record "BET FN Agents Assigned";
        AssignmentBeforeValidation: Record "BET FN Agents Assigned";
        ForeignAssignment: Record "BET FN Agents Assigned";
        Commission: Record Commission;
        MainAgentBeforeValidation: Record "BET FN Agent";
        SubAgentBeforeValidation: Record "BET FN Agent";
    begin
        // [FEATURE] Commission / AGT-01 / Sub-agent validation
        // [SCENARIO] Clearing a stored assignment clears its fixed rate only.
        // [GIVEN] A persisted assignment with rate 7 and an unrelated sentinel.
        CreateStoredSubAgentAssignment(AgentsAssigned, ForeignAssignment, Commission, MainAgentBeforeValidation, SubAgentBeforeValidation);
        AgentsAssigned."BETFN Comm Rate (Sub Agent)" := 7;
        AgentsAssigned.Modify(false);
        AssignmentBeforeValidation := AgentsAssigned;

        // [WHEN] The sub-agent number is cleared and the changed key is persisted.
        AgentsAssigned.Rename(AgentsAssigned."Main Agent No.", '');
        if not AgentsAssigned.Get(AgentsAssigned."Main Agent No.", '') then
            CommissionErrorHelper.ThrowErrorRecordNotFound(AgentsAssigned.TableCaption(), AgentsAssigned."Main Agent No.", '');
        AgentsAssigned.Validate("Sub Agent No.", '');
        AgentsAssigned.Modify(true);

        // [THEN] The same assignment has no commission; all other data is preserved.
        VerifyClearedStoredAssignment(AssignmentBeforeValidation, ForeignAssignment, MainAgentBeforeValidation, SubAgentBeforeValidation);
    end;

    [Test]
    procedure SubAgentNumberValidationClearsOnTestPage()
    var
        AgentsAssigned: Record "BET FN Agents Assigned";
        AssignmentBeforeValidation: Record "BET FN Agents Assigned";
        ForeignAssignment: Record "BET FN Agents Assigned";
        Commission: Record Commission;
        MainAgentBeforeValidation: Record "BET FN Agent";
        SubAgentBeforeValidation: Record "BET FN Agent";
        AgentsAssignedPage: TestPage "BET FN Agents Assigned List";
    begin
        // [FEATURE] Commission / AGT-01 / Sub-agent validation
        // [SCENARIO] Clearing the number resets commission fields in the page buffer.
        // [GIVEN] A persisted assignment with a code and an unrelated sentinel.
        CreateStoredSubAgentAssignment(AgentsAssigned, ForeignAssignment, Commission, MainAgentBeforeValidation, SubAgentBeforeValidation);
        AgentsAssigned."BETFN Comm Code (Sub Agent)" := Commission.Code;
        AgentsAssigned.Modify(false);
        AssignmentBeforeValidation := AgentsAssigned;
        AgentsAssignedPage.OpenEdit();
        AgentsAssignedPage.GoToRecord(AgentsAssigned);

        // [WHEN] The sub-agent number is cleared through the existing page.
        AgentsAssignedPage."Sub Agent No.".SetValue('');

        // [THEN] Validation clears both fields; the incomplete key is not persisted.
        AgentsAssignedPage."Sub Agent No.".AssertEquals('');
        AgentsAssignedPage."BETFN Comm. Code (Sub Agent)".AssertEquals('');
        AgentsAssignedPage."BETFN Commission % (Sub Agent)".AssertEquals(0);
        AgentsAssignedPage.Close();
        VerifyStoredSubAgentCommission(AssignmentBeforeValidation, AssignmentBeforeValidation."BETFN Comm Code (Sub Agent)", AssignmentBeforeValidation."BETFN Comm Rate (Sub Agent)");
        VerifyStoredSubAgentCommission(ForeignAssignment, ForeignAssignment."BETFN Comm Code (Sub Agent)", ForeignAssignment."BETFN Comm Rate (Sub Agent)");
        VerifyUnchangedCoreAgent(MainAgentBeforeValidation);
        VerifyUnchangedCoreAgent(SubAgentBeforeValidation);
    end;

    [Test]
    procedure SubAgentCommissionCodeReplacesFixedRate()
    var
        AgentsAssigned: Record "BET FN Agents Assigned";
        Commission: Record Commission;
    begin
        // [FEATURE] Commission / AGT-01 / Sub-agent validation
        // [SCENARIO] A valid commission code replaces the existing fixed rate.
        // [GIVEN] A sub-agent assignment with a fixed rate of 7.
        CreateSubAgentAssignment(AgentsAssigned, Commission);
        AgentsAssigned."BETFN Comm Rate (Sub Agent)" := 7;

        // [WHEN] The new commission code is validated.
        AgentsAssigned.Validate("BETFN Comm Code (Sub Agent)", Commission.Code);

        // [THEN] Validation returns and persists the new code with no fixed rate.
        InsertAndVerifySubAgentCommission(AgentsAssigned, Commission.Code, 0);
    end;

    [Test]
    procedure SubAgentFixedRateReplacesCommissionCode()
    var
        AgentsAssigned: Record "BET FN Agents Assigned";
        Commission: Record Commission;
    begin
        // [FEATURE] Commission / AGT-01 / Sub-agent validation
        // [SCENARIO] A fixed commission rate replaces the existing code.
        // [GIVEN] A sub-agent assignment with a valid commission code.
        CreateSubAgentAssignment(AgentsAssigned, Commission);
        AgentsAssigned."BETFN Comm Code (Sub Agent)" := Commission.Code;

        // [WHEN] A fixed rate of 7 is validated.
        AgentsAssigned.Validate("BETFN Comm Rate (Sub Agent)", 7);

        // [THEN] Validation returns and persists the new rate with no code.
        InsertAndVerifySubAgentCommission(AgentsAssigned, '', 7);
    end;

    [Test]
    procedure SubAgentEmptyCommissionCodeClearsFixedRate()
    var
        AgentsAssigned: Record "BET FN Agents Assigned";
        Commission: Record Commission;
    begin
        // [FEATURE] Commission / AGT-01 / Sub-agent validation
        // [SCENARIO] Validating an empty code also clears the opposite rate.
        // [GIVEN] A sub-agent assignment with a fixed rate of 7.
        CreateSubAgentAssignment(AgentsAssigned, Commission);
        AgentsAssigned."BETFN Comm Rate (Sub Agent)" := 7;

        // [WHEN] An empty commission code is validated.
        AgentsAssigned.Validate("BETFN Comm Code (Sub Agent)", '');

        // [THEN] Validation returns and both commission fields are empty.
        InsertAndVerifySubAgentCommission(AgentsAssigned, '', 0);
    end;

    [Test]
    procedure SubAgentZeroFixedRateClearsCommissionCode()
    var
        AgentsAssigned: Record "BET FN Agents Assigned";
        Commission: Record Commission;
    begin
        // [FEATURE] Commission / AGT-01 / Sub-agent validation
        // [SCENARIO] Validating a zero rate also clears the opposite code.
        // [GIVEN] A sub-agent assignment with a valid commission code.
        CreateSubAgentAssignment(AgentsAssigned, Commission);
        AgentsAssigned."BETFN Comm Code (Sub Agent)" := Commission.Code;

        // [WHEN] A zero commission rate is validated.
        AgentsAssigned.Validate("BETFN Comm Rate (Sub Agent)", 0);

        // [THEN] Validation returns and both commission fields are empty.
        InsertAndVerifySubAgentCommission(AgentsAssigned, '', 0);
    end;

    [Test]
    procedure SubAgentRemovingNumberClearsCommissionCode()
    var
        AgentsAssigned: Record "BET FN Agents Assigned";
        Commission: Record Commission;
    begin
        // [FEATURE] Commission / AGT-01 / Sub-agent validation
        // [SCENARIO] Removing the sub-agent clears its commission code.
        // [GIVEN] A sub-agent assignment with a valid commission code.
        CreateSubAgentAssignment(AgentsAssigned, Commission);
        AgentsAssigned."BETFN Comm Code (Sub Agent)" := Commission.Code;

        // [WHEN] The sub-agent number is cleared through validation.
        AgentsAssigned.Validate("Sub Agent No.", '');

        // [THEN] Validation returns and the cleared assignment has no commission.
        AgentsAssigned.TestField("Sub Agent No.", '');
        InsertAndVerifySubAgentCommission(AgentsAssigned, '', 0);
    end;

    [Test]
    procedure SubAgentRemovingNumberClearsFixedRate()
    var
        AgentsAssigned: Record "BET FN Agents Assigned";
        Commission: Record Commission;
    begin
        // [FEATURE] Commission / AGT-01 / Sub-agent validation
        // [SCENARIO] Removing the sub-agent clears its fixed commission rate.
        // [GIVEN] A sub-agent assignment with a fixed rate of 7.
        CreateSubAgentAssignment(AgentsAssigned, Commission);
        AgentsAssigned."BETFN Comm Rate (Sub Agent)" := 7;

        // [WHEN] The sub-agent number is cleared through validation.
        AgentsAssigned.Validate("Sub Agent No.", '');

        // [THEN] Validation returns and the cleared assignment has no commission.
        AgentsAssigned.TestField("Sub Agent No.", '');
        InsertAndVerifySubAgentCommission(AgentsAssigned, '', 0);
    end;

    [Test]
    procedure SubAgentCommissionCodeValidatesThroughTestPage()
    var
        AgentsAssigned: Record "BET FN Agents Assigned";
        Commission: Record Commission;
        AgentsAssignedPage: TestPage "BET FN Agents Assigned List";
    begin
        // [FEATURE] Commission / AGT-01 / Sub-agent validation
        // [SCENARIO] The existing Core assignment page validates the module field.
        // [GIVEN] A persisted sub-agent assignment with a fixed rate of 7.
        CreateSubAgentAssignment(AgentsAssigned, Commission);
        AgentsAssigned."BETFN Comm Rate (Sub Agent)" := 7;
        AgentsAssigned.Insert(true);
        AgentsAssignedPage.OpenEdit();
        AgentsAssignedPage.GoToRecord(AgentsAssigned);

        // [WHEN] The module commission code is entered on the page.
        AgentsAssignedPage."BETFN Comm. Code (Sub Agent)".SetValue(Commission.Code);
        AgentsAssignedPage.Close();

        // [THEN] The selected code is persisted and the previous rate is cleared.
        if not AgentsAssigned.Get(AgentsAssigned."Main Agent No.", AgentsAssigned."Sub Agent No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(AgentsAssigned.TableCaption(), AgentsAssigned."Main Agent No.", AgentsAssigned."Sub Agent No.");
        AgentsAssigned.TestField("BETFN Comm Code (Sub Agent)", Commission.Code);
        AgentsAssigned.TestField("BETFN Comm Rate (Sub Agent)", 0);
    end;

    [Test]
    procedure ShipmentInvoiceCopyCopiesCommissionAgentNo()
    var
        Agent: Record "BET FN Agent";
        Customer: Record Customer;
        SalesHeader: Record "Sales Header";
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesGetShptFuncs: Codeunit "BET FN Sales Get Shpt Funcs";
        LibrarySales: Codeunit "Library - Sales";
    begin
        Initialize();
        CommissionScenario.CreateAgent(Agent);
        LibrarySales.CreateCustomer(Customer);
        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::Invoice, Customer."No.");
        SalesShipmentHeader."Payment Terms Code" := SalesHeader."Payment Terms Code";
        SalesShipmentHeader."Payment Method Code" := SalesHeader."Payment Method Code";
        SalesShipmentHeader."Shipping Agent Code" := SalesHeader."Shipping Agent Code";
        SalesShipmentHeader."Shipping Agent Service Code" := SalesHeader."Shipping Agent Service Code";
        SalesShipmentHeader."Gen. Bus. Posting Group" := SalesHeader."Gen. Bus. Posting Group";
        SalesShipmentHeader."VAT Bus. Posting Group" := SalesHeader."VAT Bus. Posting Group";
        SalesShipmentHeader."Customer Posting Group" := SalesHeader."Customer Posting Group";
        SalesShipmentHeader."BET FN Agent No" := Agent.Code;

        SalesGetShptFuncs.FillSalesHeaderInvFieldsFromSaleShpHeader_FN(SalesHeader, SalesShipmentHeader);

        SalesHeader.TestField("BET FN Agent No", SalesShipmentHeader."BET FN Agent No");
    end;

    [Test]
    procedure PurchaseLineDefaultsCopyCommissionAgentNo()
    var
        Agent: Record "BET FN Agent";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
    begin
        Initialize();
        CommissionScenario.CreateAgent(Agent);
        PurchaseHeader."BET FN Agent No" := Agent.Code;

        PurchaseLineFunctions.InitHeaderDefaults_FN(PurchaseLine, PurchaseHeader);

        PurchaseLine.TestField("BET FN Agent No", PurchaseHeader."BET FN Agent No");
    end;

    [Test]
    procedure PurchaseHeaderAgentNoPropagatesToOpenLine()
    var
        Agent: Record "BET FN Agent";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchaseHeaderFunctions: Codeunit "BET FN Purchase Header Funcs";
    begin
        Initialize();
        CommissionScenario.CreateAgent(Agent);
        PurchaseHeader."BET FN Agent No" := Agent.Code;

        PurchaseHeaderFunctions.OnUpdatePurchLinesByChangedFieldName_FN(
            PurchaseHeader, PurchaseLine, 'BET FN Agent No', PurchaseHeader.FieldNo("BET FN Agent No"));

        PurchaseLine.TestField("BET FN Agent No", PurchaseHeader."BET FN Agent No");
    end;

    [Test]
    procedure PurchaseHeaderAgentNoDoesNotPropagateToReceiptLine()
    var
        Agent: Record "BET FN Agent";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchaseHeaderFunctions: Codeunit "BET FN Purchase Header Funcs";
    begin
        Initialize();
        CommissionScenario.CreateAgent(Agent);
        PurchaseHeader."BET FN Agent No" := Agent.Code;
        PurchaseLine."Receipt No." := 'RECEIPT-1';
        PurchaseLine."Receipt Line No." := 10000;

        PurchaseHeaderFunctions.OnUpdatePurchLinesByChangedFieldName_FN(
            PurchaseHeader, PurchaseLine, 'BET FN Agent No', PurchaseHeader.FieldNo("BET FN Agent No"));

        PurchaseLine.TestField("BET FN Agent No", '');
    end;

    [Test]
    procedure ItemJournalLineCopyCopiesCommissionAgentNo()
    var
        Agent: Record "BET FN Agent";
        Item: Record Item;
        ItemJournalLine: Record "Item Journal Line";
        SalesLine: Record "Sales Line";
        LibraryInventory: Codeunit "Library - Inventory";
    begin
        Initialize();
        CommissionScenario.CreateAgent(Agent);
        LibraryInventory.CreateItem(Item);
        SalesLine.Type := SalesLine.Type::Item;
        SalesLine."No." := Item."No.";
        SalesLine."BET FN Agent No" := Agent.Code;

        ItemJournalLine.CopyFromSalesLine(SalesLine);

        ItemJournalLine.TestField("BET FN Agent No", SalesLine."BET FN Agent No");
    end;

    [Test]
    procedure CustomerStructureBufferCopiesCommissionAgentNo()
    var
        Customer: Record Customer;
        TempCustomerStructureBuffer: Record "BET FN Customer Structure Buf" temporary;
        CustomerStructureMgt: Codeunit "BET FN Customer Structure Mgt";
        EntryNo: Integer;
    begin
        Customer."BET FN Agent No" := 'AGENT-CUSTOMER';

        CustomerStructureMgt.InsertBufferLine(TempCustomerStructureBuffer, EntryNo, 0, 0, Customer);

        TempCustomerStructureBuffer.TestField("Agent No.", Customer."BET FN Agent No");
    end;

    local procedure CreateMainAgentForValidation(var Agent: Record "BET FN Agent"; var AgentsAssigned: Record "BET FN Agents Assigned"; var Commission: Record Commission)
    var
        SubAgent: Record "BET FN Agent";
    begin
        CommissionScenario.CreateCommission(Commission, 'AGT-02 validation commission');
        CommissionScenario.CreateAgentWithoutCommission(Agent);
        Agent.Validate("Regard Cash Discount", true);
        Agent.Validate("Only Paid Documents", true);
        Agent.Modify(true);
        CommissionScenario.CreateAgentWithoutCommission(SubAgent);
        AgentsAssigned.Init();
        AgentsAssigned.Validate("Main Agent No.", Agent.Code);
        AgentsAssigned.Validate("Sub Agent No.", SubAgent.Code);
        AgentsAssigned.Insert(true);
    end;

    local procedure VerifyMainAgentCommission(AgentBeforeValidation: Record "BET FN Agent"; AssignmentBeforeValidation: Record "BET FN Agents Assigned"; ExpectedCode: Code[20]; ExpectedRate: Decimal)
    var
        ActualAgent: Record "BET FN Agent";
        ActualAssignment: Record "BET FN Agents Assigned";
    begin
        ActualAgent.SetLoadFields("Accounting Type", "Assigned No.", "BETFN Commission Code", "BETFN Commission Rate", Description, "G/L Account Commission", "No Commission", "Only Paid Documents", "Personal Accounting", "Regard Cash Discount", SystemId);
        if not ActualAgent.Get(AgentBeforeValidation.Code) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(ActualAgent.TableCaption(), AgentBeforeValidation.Code);
        ActualAgent.TestField("BETFN Commission Code", ExpectedCode);
        ActualAgent.TestField("BETFN Commission Rate", ExpectedRate);
        ActualAgent.TestField(SystemId, AgentBeforeValidation.SystemId);
        ActualAgent.TestField(Description, AgentBeforeValidation.Description);
        ActualAgent.TestField("Accounting Type", AgentBeforeValidation."Accounting Type");
        ActualAgent.TestField("Assigned No.", AgentBeforeValidation."Assigned No.");
        ActualAgent.TestField("G/L Account Commission", AgentBeforeValidation."G/L Account Commission");
        ActualAgent.TestField("Personal Accounting", AgentBeforeValidation."Personal Accounting");
        ActualAgent.TestField("Regard Cash Discount", AgentBeforeValidation."Regard Cash Discount");
        ActualAgent.TestField("No Commission", AgentBeforeValidation."No Commission");
        ActualAgent.TestField("Only Paid Documents", AgentBeforeValidation."Only Paid Documents");
        ActualAgent.CalcFields("No. of Sub Agents");
        ActualAgent.TestField("No. of Sub Agents", 1);
        ActualAssignment.SetLoadFields("BETFN Comm Code (Sub Agent)", "BETFN Comm Rate (Sub Agent)", SystemId);
        if not ActualAssignment.Get(AssignmentBeforeValidation."Main Agent No.", AssignmentBeforeValidation."Sub Agent No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(ActualAssignment.TableCaption(), AssignmentBeforeValidation."Main Agent No.", AssignmentBeforeValidation."Sub Agent No.");
        ActualAssignment.TestField(SystemId, AssignmentBeforeValidation.SystemId);
        ActualAssignment.TestField("BETFN Comm Code (Sub Agent)", AssignmentBeforeValidation."BETFN Comm Code (Sub Agent)");
        ActualAssignment.TestField("BETFN Comm Rate (Sub Agent)", AssignmentBeforeValidation."BETFN Comm Rate (Sub Agent)");
    end;

    local procedure CreateSubAgentAssignment(var AgentsAssigned: Record "BET FN Agents Assigned"; var Commission: Record Commission)
    var
        MainAgent: Record "BET FN Agent";
        SubAgent: Record "BET FN Agent";
    begin
        CommissionScenario.CreateCommission(Commission, 'AGT-01 validation commission');
        CommissionScenario.CreateAgentWithoutCommission(MainAgent);
        CommissionScenario.CreateAgentWithoutCommission(SubAgent);
        AgentsAssigned.Init();
        AgentsAssigned.Validate("Main Agent No.", MainAgent.Code);
        AgentsAssigned.Validate("Sub Agent No.", SubAgent.Code);
    end;

    local procedure InsertAndVerifySubAgentCommission(var AgentsAssigned: Record "BET FN Agents Assigned"; ExpectedCode: Code[20]; ExpectedRate: Decimal)
    begin
        AgentsAssigned.Insert(true);
        if not AgentsAssigned.Get(AgentsAssigned."Main Agent No.", AgentsAssigned."Sub Agent No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(AgentsAssigned.TableCaption(), AgentsAssigned."Main Agent No.", AgentsAssigned."Sub Agent No.");
        AgentsAssigned.TestField("BETFN Comm Code (Sub Agent)", ExpectedCode);
        AgentsAssigned.TestField("BETFN Comm Rate (Sub Agent)", ExpectedRate);
    end;

    local procedure VerifyStoredSubAgentCommission(AssignmentBeforeValidation: Record "BET FN Agents Assigned"; ExpectedCode: Code[20]; ExpectedRate: Decimal)
    var
        ActualAssignment: Record "BET FN Agents Assigned";
    begin
        ActualAssignment.SetLoadFields("BETFN Comm Code (Sub Agent)", "BETFN Comm Rate (Sub Agent)", SystemId);
        if not ActualAssignment.Get(AssignmentBeforeValidation."Main Agent No.", AssignmentBeforeValidation."Sub Agent No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(ActualAssignment.TableCaption(), AssignmentBeforeValidation."Main Agent No.", AssignmentBeforeValidation."Sub Agent No.");
        ActualAssignment.TestField(SystemId, AssignmentBeforeValidation.SystemId);
        ActualAssignment.TestField("BETFN Comm Code (Sub Agent)", ExpectedCode);
        ActualAssignment.TestField("BETFN Comm Rate (Sub Agent)", ExpectedRate);
    end;

    local procedure CreateStoredSubAgentAssignment(var AgentsAssigned: Record "BET FN Agents Assigned"; var ForeignAssignment: Record "BET FN Agents Assigned"; var Commission: Record Commission; var MainAgent: Record "BET FN Agent"; var SubAgent: Record "BET FN Agent")
    var
        ForeignCommission: Record Commission;
    begin
        CreateSubAgentAssignment(AgentsAssigned, Commission);
        AgentsAssigned.Insert(true);
        if not MainAgent.Get(AgentsAssigned."Main Agent No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(MainAgent.TableCaption(), AgentsAssigned."Main Agent No.");
        if not SubAgent.Get(AgentsAssigned."Sub Agent No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(SubAgent.TableCaption(), AgentsAssigned."Sub Agent No.");
        CreateSubAgentAssignment(ForeignAssignment, ForeignCommission);
        ForeignAssignment."BETFN Comm Rate (Sub Agent)" := 11;
        ForeignAssignment.Insert(true);
    end;

    local procedure VerifyClearedStoredAssignment(AssignmentBeforeValidation: Record "BET FN Agents Assigned"; ForeignAssignmentBeforeValidation: Record "BET FN Agents Assigned"; MainAgentBeforeValidation: Record "BET FN Agent"; SubAgentBeforeValidation: Record "BET FN Agent")
    var
        ActualAssignment: Record "BET FN Agents Assigned";
    begin
        ActualAssignment.SetLoadFields("BETFN Comm Code (Sub Agent)", "BETFN Comm Rate (Sub Agent)", SystemId);
        Assert.IsFalse(ActualAssignment.Get(AssignmentBeforeValidation."Main Agent No.", AssignmentBeforeValidation."Sub Agent No."), 'The previous assignment key must not remain.');
        ActualAssignment.SetLoadFields("BETFN Comm Code (Sub Agent)", "BETFN Comm Rate (Sub Agent)", SystemId);
        if not ActualAssignment.Get(AssignmentBeforeValidation."Main Agent No.", '') then
            CommissionErrorHelper.ThrowErrorRecordNotFound(ActualAssignment.TableCaption(), AssignmentBeforeValidation."Main Agent No.", '');
        ActualAssignment.TestField(SystemId, AssignmentBeforeValidation.SystemId);
        ActualAssignment.TestField("BETFN Comm Code (Sub Agent)", '');
        ActualAssignment.TestField("BETFN Comm Rate (Sub Agent)", 0);
        ActualAssignment.SetRange("Main Agent No.", AssignmentBeforeValidation."Main Agent No.");
        Assert.AreEqual(1, ActualAssignment.Count(), 'Clearing the number must not duplicate the assignment.');
        ActualAssignment.Reset();
        ActualAssignment.SetLoadFields("BETFN Comm Code (Sub Agent)", "BETFN Comm Rate (Sub Agent)", SystemId);
        if not ActualAssignment.Get(ForeignAssignmentBeforeValidation."Main Agent No.", ForeignAssignmentBeforeValidation."Sub Agent No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(ActualAssignment.TableCaption(), ForeignAssignmentBeforeValidation."Main Agent No.", ForeignAssignmentBeforeValidation."Sub Agent No.");
        ActualAssignment.TestField(SystemId, ForeignAssignmentBeforeValidation.SystemId);
        ActualAssignment.TestField("BETFN Comm Code (Sub Agent)", ForeignAssignmentBeforeValidation."BETFN Comm Code (Sub Agent)");
        ActualAssignment.TestField("BETFN Comm Rate (Sub Agent)", ForeignAssignmentBeforeValidation."BETFN Comm Rate (Sub Agent)");
        VerifyUnchangedCoreAgent(MainAgentBeforeValidation);
        VerifyUnchangedCoreAgent(SubAgentBeforeValidation);
    end;

    local procedure VerifyUnchangedCoreAgent(AgentBeforeValidation: Record "BET FN Agent")
    var
        ActualAgent: Record "BET FN Agent";
    begin
        ActualAgent.SetLoadFields("Accounting Type", "Assigned No.", "BETFN Commission Code", "BETFN Commission Rate", Description, "G/L Account Commission", "No Commission", "Only Paid Documents", "Personal Accounting", "Regard Cash Discount", SystemId);
        if not ActualAgent.Get(AgentBeforeValidation.Code) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(ActualAgent.TableCaption(), AgentBeforeValidation.Code);
        ActualAgent.TestField(SystemId, AgentBeforeValidation.SystemId);
        ActualAgent.TestField(Description, AgentBeforeValidation.Description);
        ActualAgent.TestField("Accounting Type", AgentBeforeValidation."Accounting Type");
        ActualAgent.TestField("Assigned No.", AgentBeforeValidation."Assigned No.");
        ActualAgent.TestField("G/L Account Commission", AgentBeforeValidation."G/L Account Commission");
        ActualAgent.TestField("Personal Accounting", AgentBeforeValidation."Personal Accounting");
        ActualAgent.TestField("Regard Cash Discount", AgentBeforeValidation."Regard Cash Discount");
        ActualAgent.TestField("No Commission", AgentBeforeValidation."No Commission");
        ActualAgent.TestField("Only Paid Documents", AgentBeforeValidation."Only Paid Documents");
        ActualAgent.TestField("BETFN Commission Code", AgentBeforeValidation."BETFN Commission Code");
        ActualAgent.TestField("BETFN Commission Rate", AgentBeforeValidation."BETFN Commission Rate");
    end;

    local procedure Initialize()
    var
        LazySetup: Codeunit LazySetupFixture;
        TestProfile: Codeunit "Commission Test Profile";
    begin
        if not IsInitialized then begin
            LazySetup.Run();
            IsInitialized := true;
            Commit(); // Ensure that the initialization changes are committed to the database.
        end;
        TestProfile.Apply();
    end;
}