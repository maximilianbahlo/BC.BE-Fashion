namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using Microsoft.Inventory.Location;
using Microsoft.Sales.Customer;
using Microsoft.Sales.Document;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Ledger;

codeunit 91045 "Commission Sales Doc ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        CommissionScenario: Codeunit "Commission Scenario";
        CommissionErrorHelper: Codeunit CommissionErrorHelper;
        LibrarySales: Codeunit "Library - Sales";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        SalesScenario: Codeunit "SalesScenario";
        IsInitialized: Boolean;

    [Test]
    [HandlerFunctions('ConfirmHandlerTrue')]
    procedure SalesOrderCreationWithCommission()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        BETFNAgent: Record "BET FN Agent";
        BETFNDocumentCommissionLn: Record DocumentCommissionLine;
        NoOfDocComLines: Decimal;
        NoOfSalesLines: Decimal;
    begin
        // [FEATURE] [Sales] [commission]
        // [SCENARIO] Create fashion sales order with agent and commission lines

        // [GIVEN] Setup FN demonstration data..
        Initialize();

        // [GIVEN] Create sales order with agent.
        // Create location.
        Location.SetLoadFields(Code);
        if not Location.Get(GetDefaultSimpleLocationCode()) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(Location.TableCaption(), GetDefaultSimpleLocationCode());
        // Create agent
        CommissionScenario.CreateAgent(BETFNAgent);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');
        SalesHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        SalesHeader.Modify(false);

        // [WHEN] Release sales order
        LibrarySales.ReleaseSalesDocument(SalesHeader);

        // [THEN] commission lines created and calculated.
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetLoadFields(Amount, "Amount Including VAT", "BET FN Agent No", "Line Discount %", "Line No.");
        SalesLine.FindSet();
        repeat
            SalesLine.TestField("BET FN Agent No", SalesHeader."BET FN Agent No");

            // check existence (on sales line insert)
            BETFNDocumentCommissionLn.Reset();
            BETFNDocumentCommissionLn.SetRange("Source Document Type", SalesHeader."Document Type");
            BETFNDocumentCommissionLn.SetRange("Source Document No.", SalesHeader."No.");
            BETFNDocumentCommissionLn.SetRange("Source Document Line No.", SalesLine."Line No.");
            BETFNDocumentCommissionLn.SetLoadFields("Agent No.", Amount, "Amount Including VAT", "Commission Code 20", "Commission Rate", "Discount Rate", "Main Agent", "Original Commission Code 20", "Original Commission Rate");
            if not BETFNDocumentCommissionLn.FindFirst() then
                CommissionErrorHelper.ThrowErrorRecordNotFound(BETFNDocumentCommissionLn.TableCaption(), BETFNDocumentCommissionLn.GetFilters());
            VerifyAgentAssignment(BETFNDocumentCommissionLn, SalesLine, BETFNAgent);

            // check calculation (on release)
            BETFNDocumentCommissionLn.TestField(Amount, SalesLine.Amount);
            BETFNDocumentCommissionLn.TestField("Amount Including VAT", SalesLine."Amount Including VAT");
            BETFNDocumentCommissionLn.TestField("Discount Rate", SalesLine."Line Discount %");

        until SalesLine.Next() = 0;

        BETFNDocumentCommissionLn.Reset();
        BETFNDocumentCommissionLn.SetRange("Source Document Type", SalesHeader."Document Type");
        BETFNDocumentCommissionLn.SetRange("Source Document No.", SalesHeader."No.");
        NoOfDocComLines := BETFNDocumentCommissionLn.Count();
        NoOfSalesLines := SalesLine.Count();
        Assert.AreEqual(NoOfSalesLines, NoOfDocComLines, 'no. of commission lines not identical');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(true);
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerTrue')]
    procedure SalesOrderCreationWithCommissionAndReopenSO()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        BETFNAgent: Record "BET FN Agent";
        BETFNDocumentCommissionLn: Record DocumentCommissionLine;
    begin
        // [FEATURE] [Sales] [commission]
        // [SCENARIO] Create fashion sales order with agent and commission lines. Reopen sales order to delete commission lines.

        // [GIVEN] Setup FN demonstration data..
        Initialize();

        // [GIVEN] Create sales order with agent.
        // Create location.
        Location.SetLoadFields(Code);
        if not Location.Get(GetDefaultSimpleLocationCode()) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(Location.TableCaption(), GetDefaultSimpleLocationCode());
        // Create agent
        CommissionScenario.CreateAgent(BETFNAgent);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');
        SalesHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        SalesHeader.Modify(false);

        // [GIVEN] Release sales order
        LibrarySales.ReleaseSalesDocument(SalesHeader);

        // [WHEN] Reopen sales order
        LibrarySales.ReopenSalesDocument(SalesHeader);

        // [THEN] Comm. lines values must be resetted
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetLoadFields("Line No.");
        SalesLine.FindSet();
        repeat
            BETFNDocumentCommissionLn.Reset();
            BETFNDocumentCommissionLn.SetRange("Source Document Type", SalesHeader."Document Type");
            BETFNDocumentCommissionLn.SetRange("Source Document No.", SalesHeader."No.");
            BETFNDocumentCommissionLn.SetRange("Source Document Line No.", SalesLine."Line No.");
            BETFNDocumentCommissionLn.SetLoadFields(Amount, "Amount Including VAT", "Base Amount", "Calculated Commission Rate", "Commission Amount", "Currency Code", "Discount Amount", "Posting Date", Status);
            BETFNDocumentCommissionLn.FindSet();
            repeat
                BETFNDocumentCommissionLn.TestField(Amount, 0);
                BETFNDocumentCommissionLn.TestField("Amount Including VAT", 0);
                BETFNDocumentCommissionLn.TestField("Discount Amount", 0);
                BETFNDocumentCommissionLn.TestField("Currency Code", '');
                BETFNDocumentCommissionLn.TestField("Posting Date", 0D);
                BETFNDocumentCommissionLn.TestField("Calculated Commission Rate", 0);
                BETFNDocumentCommissionLn.TestField("Commission Amount", 0);
                BETFNDocumentCommissionLn.TestField("Base Amount", 0);
                BETFNDocumentCommissionLn.TestField(Status, BETFNDocumentCommissionLn.Status::Open);
            until BETFNDocumentCommissionLn.Next() = 0;
        until SalesLine.Next() = 0;

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(true);
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerTrue')]
    procedure SalesOrderCreationWithCommissionAndRecreateSalesLines()
    var
        Customer: Record Customer;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesLine2: Record "Sales Line";
        Location: Record Location;
        BETFNAgent: Record "BET FN Agent";
        BETFNDocumentCommissionLn: Record DocumentCommissionLine;
        NoOfSalesLines: Decimal;
        NoOfDocComLines: Decimal;
    begin
        // [FEATURE] [Sales] [commission]
        // [SCENARIO] Create fashion sales order with commission lines. Trigger RecreateSalesLines() an check newly created commission lines.

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Create sales order with agent.
        // Create location
        Location.SetLoadFields(Code);
        if not Location.Get(GetDefaultSimpleLocationCode()) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(Location.TableCaption(), GetDefaultSimpleLocationCode());
        // Create agent
        CommissionScenario.CreateAgent(BETFNAgent);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

        // [GIVEN] Renumber sales line line nos (simulate AutoSplitKey).
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        repeat
            SalesLine2 := SalesLine;
            SalesLine2.Validate("Line No.", SalesLine."Line No." / 2);
            SalesLine2.Insert(true);
            SalesLine.Delete(false);
        until SalesLine.Next() = 0;

        NoOfSalesLines := SalesLine.Count();

        // validate agent no. to trigger commission line creation
        SalesHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        SalesHeader.Modify(false);

        // [WHEN] Trigger RecreateSalesLines() by validating new customer no.
        SalesHeader.SetHideValidationDialog(true);
        if not Customer.Get(SalesScenario.CreateCustomerNo()) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(Customer.TableCaption(), SalesScenario.CreateCustomerNo());
        Customer.Validate("BET FN Agent No", BETFNAgent.Code);
        Customer.Modify(false);
        SalesHeader.Validate("Sell-to Customer No.", Customer."No.");
        SalesHeader.Modify(false);

        // [THEN] Commission lines must be created for new sales line line nos.
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetLoadFields("Line No.");
        SalesLine.FindSet();
        repeat
            BETFNDocumentCommissionLn.Reset();
            BETFNDocumentCommissionLn.SetRange("Source Document Type", SalesHeader."Document Type");
            BETFNDocumentCommissionLn.SetRange("Source Document No.", SalesHeader."No.");
            BETFNDocumentCommissionLn.SetRange("Source Document Line No.", SalesLine."Line No.");
            BETFNDocumentCommissionLn.SetLoadFields(Type, "Source Document Type", "Source Document No.", "Source Document Line No.", "Agent No.");
            if not BETFNDocumentCommissionLn.FindFirst() then
                CommissionErrorHelper.ThrowErrorRecordNotFound(BETFNDocumentCommissionLn.TableCaption(), BETFNDocumentCommissionLn.GetFilters());
        until SalesLine.Next() = 0;

        BETFNDocumentCommissionLn.Reset();
        BETFNDocumentCommissionLn.SetRange("Source Document Type", SalesHeader."Document Type");
        BETFNDocumentCommissionLn.SetRange("Source Document No.", SalesHeader."No.");
        NoOfDocComLines := BETFNDocumentCommissionLn.Count();
        Assert.AreEqual(NoOfSalesLines, NoOfDocComLines, 'no. of commission lines not identical');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(true);
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerTrue')]
    procedure SalesOrderChangeAgent()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        BETFNAgent: Record "BET FN Agent";
        BETFNAgent2: Record "BET FN Agent";
        BETFNDocumentCommissionLn: Record DocumentCommissionLine;
        NoOfSalesLines: Decimal;
        NoOfDocComLines: Decimal;
    begin
        // [FEATURE] [Sales] [commission]
        // [SCENARIO] Create fashion sales order with commission lines. Change agent and check if prov lines for new agent have been created.

        Initialize();

        // [GIVEN] Create sales order with agent.
        Location.SetLoadFields(Code);
        if not Location.Get(GetDefaultSimpleLocationCode()) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(Location.TableCaption(), GetDefaultSimpleLocationCode());
        CommissionScenario.CreateAgent(BETFNAgent);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');
        SalesHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        SalesHeader.Modify(false);

        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibrarySales.ReopenSalesDocument(SalesHeader);

        // [WHEN] Change agent
        CommissionScenario.CreateAgent(BETFNAgent2);
        SalesHeader.Validate("BET FN Agent No", BETFNAgent2.Code);
        SalesHeader.Modify(false);

        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetLoadFields("BET FN Agent No", "Line No.");
        SalesLine.FindSet();
        NoOfSalesLines := SalesLine.Count();
        repeat
            BETFNDocumentCommissionLn.Reset();
            BETFNDocumentCommissionLn.SetRange("Source Document Type", SalesHeader."Document Type");
            BETFNDocumentCommissionLn.SetRange("Source Document No.", SalesHeader."No.");
            BETFNDocumentCommissionLn.SetRange("Source Document Line No.", SalesLine."Line No.");
            BETFNDocumentCommissionLn.SetLoadFields("Agent No.", "Commission Code 20", "Commission Rate", "Main Agent", "Original Commission Code 20", "Original Commission Rate");
            if not BETFNDocumentCommissionLn.FindFirst() then
                CommissionErrorHelper.ThrowErrorRecordNotFound(BETFNDocumentCommissionLn.TableCaption(), BETFNDocumentCommissionLn.GetFilters());
            VerifyAgentAssignment(BETFNDocumentCommissionLn, SalesLine, BETFNAgent2);
        until SalesLine.Next() = 0;

        BETFNDocumentCommissionLn.Reset();
        BETFNDocumentCommissionLn.SetRange("Source Document Type", SalesHeader."Document Type");
        BETFNDocumentCommissionLn.SetRange("Source Document No.", SalesHeader."No.");
        NoOfDocComLines := BETFNDocumentCommissionLn.Count();
        Assert.AreEqual(NoOfSalesLines, NoOfDocComLines, 'no. of commission lines not identical');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(true);
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerTrue')]
    procedure SalesOrderCreationWithCommissionAndLineUpdates()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        BETFNAgent: Record "BET FN Agent";
        BETFNDocumentCommissionLn: Record DocumentCommissionLine;
    begin
        // [FEATURE] [Sales] [commission]
        // [SCENARIO] Create fashion sales order with agent and commission lines. Change sales line data to see if com. lines get updated.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales order with agent.
        // Create location.
        Location.SetLoadFields(Code);
        if not Location.Get(GetDefaultSimpleLocationCode()) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(Location.TableCaption(), GetDefaultSimpleLocationCode());
        // Create agent
        CommissionScenario.CreateAgent(BETFNAgent);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');
        SalesHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        SalesHeader.Modify(false);

        // [WHEN] Change agent on first sales line.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        if not SalesLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(SalesLine.TableCaption(), SalesLine.GetFilters());
        Clear(BETFNAgent);
        CommissionScenario.CreateAgent(BETFNAgent);
        SalesLine.Validate("BET FN Agent No", BETFNAgent.Code);
        SalesLine.Modify(false);

        // [THEN] commission line must be updated with new agent.
        BETFNDocumentCommissionLn.Reset();
        BETFNDocumentCommissionLn.SetRange("Source Document Type", SalesHeader."Document Type");
        BETFNDocumentCommissionLn.SetRange("Source Document No.", SalesHeader."No.");
        BETFNDocumentCommissionLn.SetRange("Source Document Line No.", SalesLine."Line No.");
        BETFNDocumentCommissionLn.SetLoadFields("Agent No.", "Commission Code 20", "Commission Rate", "Main Agent", "Original Commission Code 20", "Original Commission Rate");
        if not BETFNDocumentCommissionLn.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(BETFNDocumentCommissionLn.TableCaption(), BETFNDocumentCommissionLn.GetFilters());
        VerifyAgentAssignment(BETFNDocumentCommissionLn, SalesLine, BETFNAgent);
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerTrue')]
    procedure SalesOrderCreationWithCommissionAndUpdateCommissionCode()
    var
        BETFNAgent: Record "BET FN Agent";
        BETFNCommission: Record "Commission";
        BETFNDocumentCommissionLn: Record DocumentCommissionLine;
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        NoOfDocComLines: Decimal;
        NoOfSalesLines: Decimal;
    begin
        // [FEATURE] [Sales] [commission]
        // [SCENARIO] Create fashion sales order with agent and commission lines. Update commission code and check if prov lines have been updated.

        Initialize();

        // [GIVEN] Create sales order with commission lines.
        Location.SetLoadFields(Code);
        if not Location.Get(GetDefaultSimpleLocationCode()) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(Location.TableCaption(), GetDefaultSimpleLocationCode());
        CommissionScenario.CreateAgent(BETFNAgent);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');
        SalesHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        SalesHeader.Modify(false);

        // [WHEN] Release sales order
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibrarySales.ReopenSalesDocument(SalesHeader);

        // [WHEN] change commission code.
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        repeat
            Clear(BETFNCommission);
            CommissionScenario.CreateCommission(BETFNCommission);
            SalesLine.Validate("BETFN Commission Code", BETFNCommission.Code);
            SalesLine.Modify(true);
        until SalesLine.Next() = 0;

        // [THEN] commission line must be updated with new commission code.
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetLoadFields("BET FN Agent No", "BETFN Commission Code", "Line No.");
        SalesLine.FindSet();
        repeat
            SalesLine.TestField("BET FN Agent No", SalesHeader."BET FN Agent No");

            // check existence (on sales line insert)
            BETFNDocumentCommissionLn.Reset();
            BETFNDocumentCommissionLn.SetRange("Source Document Type", SalesHeader."Document Type");
            BETFNDocumentCommissionLn.SetRange("Source Document No.", SalesHeader."No.");
            BETFNDocumentCommissionLn.SetRange("Source Document Line No.", SalesLine."Line No.");
            BETFNDocumentCommissionLn.SetLoadFields("Agent No.", "Commission Code 20", "Commission Rate", "Manual Commission");
            if not BETFNDocumentCommissionLn.FindFirst() then
                CommissionErrorHelper.ThrowErrorRecordNotFound(BETFNDocumentCommissionLn.TableCaption(), BETFNDocumentCommissionLn.GetFilters());
            VerifyCodeAssignment(BETFNDocumentCommissionLn, SalesLine);
        until SalesLine.Next() = 0;

        BETFNDocumentCommissionLn.Reset();
        BETFNDocumentCommissionLn.SetRange("Source Document Type", SalesHeader."Document Type");
        BETFNDocumentCommissionLn.SetRange("Source Document No.", SalesHeader."No.");
        NoOfDocComLines := BETFNDocumentCommissionLn.Count();
        NoOfSalesLines := SalesLine.Count();
        Assert.AreEqual(NoOfSalesLines, NoOfDocComLines, 'no. of commission lines not identical');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(true);
    end;

    internal procedure VerifyAgentAssignment(CommissionLine: Record DocumentCommissionLine; SalesLine: Record "Sales Line"; Agent: Record "BET FN Agent")
    begin
        CommissionLine.TestField("Agent No.", SalesLine."BET FN Agent No");
        CommissionLine.TestField("Commission Code 20", Agent."BETFN Commission Code");
        CommissionLine.TestField("Commission Rate", Agent."BETFN Commission Rate");
        CommissionLine.TestField("Original Commission Code 20", CommissionLine."Commission Code 20");
        CommissionLine.TestField("Original Commission Rate", CommissionLine."Commission Rate");
        CommissionLine.TestField("Main Agent", true);
    end;

    internal procedure VerifyCodeAssignment(CommissionLine: Record DocumentCommissionLine; SalesLine: Record "Sales Line")
    begin
        CommissionLine.TestField("Agent No.", SalesLine."BET FN Agent No");
        CommissionLine.TestField("Commission Code 20", SalesLine."BETFN Commission Code");
        CommissionLine.TestField("Commission Rate", 0);
        CommissionLine.TestField("Manual Commission", true);
    end;

    local procedure GetDefaultSimpleLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        exit(Location.Code);
    end;

    [ConfirmHandler]
    procedure ConfirmHandlerTrue(_Question: Text; var Reply: Boolean)
    begin
        Reply := true;
    end;

    local procedure Initialize()
    var
        LazySetup: Codeunit "LazySetupFixture";
        TestProfile: Codeunit "Commission Test Profile";
    begin
        if not IsInitialized then begin
            LazySetup.Run();
            IsInitialized := true;
            Commit(); // Preserve the one-time setup across test transaction rollbacks.
        end;
        TestProfile.Apply();
    end;
}