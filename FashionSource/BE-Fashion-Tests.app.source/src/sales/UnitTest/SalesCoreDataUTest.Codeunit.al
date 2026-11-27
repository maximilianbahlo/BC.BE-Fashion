namespace BeTerna.Fashion.Test.Sales;

using Microsoft.CRM.Contact;
using Microsoft.Sales.Customer;
using Microsoft.Sales.Document;
using BeTerna.Fashion.Test.LazySetup;

codeunit 92110 "Sales Core Data UTest"
{
    Subtype = Test;
    EventSubscriberInstance = Manual;
    TestPermissions = Disabled;
    TestType = UnitTest;
    Access = Internal;

    var
        Assert: Codeunit Assert;
        IsInitialized: Boolean;
        AgentUpdateCallCount: Integer;

    [Test]
    [HandlerFunctions('CustomerCreatedMsgHandler')]
    procedure CreateContactAndCustomer()
    var
        Contact: Record Contact;
        Customer: Record Customer;
        CustomerTempl: Record "Customer Templ.";
        LibraryMarketing: Codeunit "Library - Marketing";
        LibraryTemplates: Codeunit "Library - Templates";
    begin
        // [FEATURE] [Contact] [Customer]
        // [SCENARIO] Create contact and customer and check FN fields

        // [GIVEN] Setup demonstration data.
        Initialize();

        // [GIVEN] Create person contact
        LibraryMarketing.CreatePersonContact(Contact);

        // [GIVEN] Create customer template
        LibraryTemplates.CreateCustomerTemplate(CustomerTempl);

        // [WHEN] Create new customer based on contact and customer template
        Customer.Get(Contact.CreateCustomerFromTemplate(CustomerTempl.Code));

        // [THEN] Contact for Customer No. exists
        Contact.Reset();
        Contact.SetRange("BET FN Customer Number", Customer."No.");
        Assert.RecordIsNotEmpty(Contact);
    end;

    [Test]
    procedure AgentHeaderValuesAreCopiedToSalesLine()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesLineFunctions: Codeunit "BET FN Sales Line Functions";
    begin
        SetAgentNoWithoutValidation(SalesHeader, 'AGENT-NEW');

        SalesLineFunctions.AssignHeaderValues_FN(SalesLine, SalesHeader);

        SalesLine.TestField("BET FN Agent No", SalesHeader."BET FN Agent No");
    end;

    [Test]
    procedure LinkedSalesLinesKeepTheirAgent()
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine."Shipment No." := 'SHIPMENT';
        VerifyLinkedLineAgentIsUnchanged(SalesLine);

        Clear(SalesLine);
        SalesLine."Shipment Line No." := 10000;
        VerifyLinkedLineAgentIsUnchanged(SalesLine);

        Clear(SalesLine);
        SalesLine."Return Receipt No." := 'RETURN';
        VerifyLinkedLineAgentIsUnchanged(SalesLine);

        Clear(SalesLine);
        SalesLine."Return Receipt Line No." := 10000;
        VerifyLinkedLineAgentIsUnchanged(SalesLine);
    end;

    [Test]
    procedure AgentFieldValidationCallsCancellableCoreEvent()
    var
        Agent: Record "BET FN Agent";
        SalesHeader: Record "Sales Header";
        AgentUpdateProbe: Codeunit "Sales Core Data UTest";
        LibraryUtility: Codeunit "Library - Utility";
    begin
        Agent.Code := CopyStr(LibraryUtility.GenerateRandomCode(Agent.FieldNo(Code), Database::"BET FN Agent"), 1, MaxStrLen(Agent.Code));
        Agent.Insert(true);
        BindSubscription(AgentUpdateProbe);

        SalesHeader.Validate("BET FN Agent No", Agent.Code);

        UnbindSubscription(AgentUpdateProbe);
        SalesHeader.TestField("BET FN Agent No", Agent.Code);
        Assert.AreEqual(1, AgentUpdateProbe.GetAgentUpdateCallCount(), 'The Core agent-update event must run once.');
    end;

    [Test]
    procedure AgentUpdateSkipsUnchangedAndEmptyValues()
    var
        SalesHeader: Record "Sales Header";
        xSalesHeader: Record "Sales Header";
        AgentUpdateProbe: Codeunit "Sales Core Data UTest";
        SalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
    begin
        SetAgentNoWithoutValidation(SalesHeader, 'AGENT-OLD');
        xSalesHeader := SalesHeader;
        BindSubscription(AgentUpdateProbe);

        SalesHeaderFunctions.UpdateAgentNo_FN(SalesHeader, xSalesHeader);
        SetAgentNoWithoutValidation(SalesHeader, '');
        SalesHeaderFunctions.UpdateAgentNo_FN(SalesHeader, xSalesHeader);

        UnbindSubscription(AgentUpdateProbe);
        Assert.AreEqual(0, AgentUpdateProbe.GetAgentUpdateCallCount(), 'Unchanged and empty agent numbers must not update sales lines.');
    end;

    [Test]
    procedure ReleasedSalesHeaderRejectsAgentValidation()
    var
        SalesHeader: Record "Sales Header";
    begin
        SalesHeader.Status := SalesHeader.Status::Released;

        asserterror SalesHeader.Validate("BET FN Agent No", '');

        Assert.ExpectedError(SalesHeader.FieldCaption(Status));
    end;

    [Test]
    procedure CustomerAgentIsCopiedToStructureBuffer()
    var
        Customer: Record Customer;
        TempCustomerStructureBuffer: Record "BET FN Customer Structure Buf" temporary;
        CustomerStructureMgt: Codeunit "BET FN Customer Structure Mgt";
        EntryNo: Integer;
    begin
#pragma warning disable PC0037
        Customer."BET FN Agent No" := 'AGENT-CUSTOMER';
#pragma warning restore PC0037

        CustomerStructureMgt.InsertBufferLine(TempCustomerStructureBuffer, EntryNo, 0, 0, Customer);

        TempCustomerStructureBuffer.TestField("Agent No.", Customer."BET FN Agent No");
    end;

    [Test]
    procedure OrderCorrectionPreservesAgentFilterExpression()
    var
        OrderCorrectionHeader: Record "BET FN Order Correction Header";
        OrderCorrectionLine: Record "BET FN Order Correction Line";
        ExpectedSalesLine: Record "Sales Line";
        SalesLine: Record "Sales Line";
        OrderCorrectionMgt: Codeunit "BET FN Order Correction Mgt";
    begin
#pragma warning disable PC0037
        OrderCorrectionHeader."Agent Filter" := 'AGENT-A|AGENT-B';
#pragma warning restore PC0037
        ExpectedSalesLine.SetFilter("BET FN Agent No", OrderCorrectionHeader."Agent Filter");

        OrderCorrectionMgt.FilterSalesLines(OrderCorrectionHeader, OrderCorrectionLine, SalesLine);

        Assert.AreEqual(ExpectedSalesLine.GetFilter("BET FN Agent No"), SalesLine.GetFilter("BET FN Agent No"), 'Order correction must preserve the Core agent filter expression.');
    end;

    internal procedure GetAgentUpdateCallCount(): Integer
    begin
        exit(AgentUpdateCallCount);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Sales Header Functions", OnBeforeUpdateAgentOnSalesLines, '', false, false)]
    local procedure "BET FN Sales Header Functions_OnBeforeUpdateAgentOnSalesLines"(var UpdateSalesLines: Boolean)
    begin
        AgentUpdateCallCount += 1;
        UpdateSalesLines := false;
    end;

    #region Handlers
    [MessageHandler]
    procedure CustomerCreatedMsgHandler(Msg: Text[1024])
    begin
    end;
    #endregion

    #region local
    local procedure SetAgentNoWithoutValidation(var SalesHeader: Record "Sales Header"; AgentNo: Code[20])
    begin
#pragma warning disable PC0037
        SalesHeader."BET FN Agent No" := AgentNo;
#pragma warning restore PC0037
    end;

    local procedure VerifyLinkedLineAgentIsUnchanged(SalesLine: Record "Sales Line")
    var
        SalesHeader: Record "Sales Header";
        SalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
    begin
        SetAgentNoWithoutValidation(SalesHeader, 'AGENT-NEW');

        SalesHeaderFunctions.UpdateSalesLineByChangedFieldName_FN(SalesHeader, SalesLine, SalesHeader.FieldName("BET FN Agent No"));

        SalesLine.TestField("BET FN Agent No", '');
    end;

    local procedure Initialize()
    var
        BETFNLazySetup: Codeunit "LazySetupFixture";
    begin
        if IsInitialized then
            exit;

        BETFNLazySetup.Run();

        IsInitialized := true;
        Commit();
    end;
    #endregion
}
