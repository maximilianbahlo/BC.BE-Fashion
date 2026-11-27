namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using Microsoft.Inventory.Location;
using Microsoft.Sales.Document;
using Microsoft.Sales.History;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission.Settlement;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Ledger;

#pragma warning disable AL0432

// [FEATURE] [Commission] [Tombstone] [Equivalence] [Integration]
codeunit 91034 "Comm Tombstone Equiv ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        CommissionErrorHelper: Codeunit CommissionErrorHelper;
        LibrarySales: Codeunit "Library - Sales";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryUtility: Codeunit "Library - Utility";
        CommissionScenario: Codeunit "Commission Scenario";
        SalesScenario: Codeunit SalesScenario;
        IsInitialized: Boolean;

    // -------------------------------------------------------------------------
    // TB1 — CreateSalesCommissionLines (Tombstone) ≡ CreateLines (New)
    // -------------------------------------------------------------------------
    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure TB1_CreateSalesCommissionLinesProducesSameResultAsCreateLines()
    var
        BETFNAgent: Record "BET FN Agent";
        LegacyAgent: Record "BET FN Agent";
        DocCommissionLineTombstone: Record "BET FN Document Commission Ln";
        DocCommissionLineNew: Record DocumentCommissionLine;
        SalesHeaderA: Record "Sales Header";
        SalesHeaderB: Record "Sales Header";
        SalesLineA: Record "Sales Line";
        SalesLineB: Record "Sales Line";
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRef: RecordRef;
        CountTombstone: Integer;
        CountNew: Integer;
    begin
        // [FEATURE] [Commission] [Tombstone]
        // [SCENARIO] TB1: Legacy CreateSalesCommissionLines produces the same document commission lines as the new CreateLines interface

        Initialize();
        CreateAgentPair(BETFNAgent, LegacyAgent);

        // ------ Tombstone path (legacy agent field and tables) ------
        SalesScenario.CreateSingleLineSalesOrder(SalesHeaderA, GetDefaultLocationCode(), false, '');
        SalesLineA.SetRange("Document Type", SalesHeaderA."Document Type");
        SalesLineA.SetRange("Document No.", SalesHeaderA."No.");
        if not SalesLineA.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(SalesLineA.TableCaption(), SalesLineA.GetFilters());
#pragma warning disable PC0037 // Legacy field; its OnValidate must not run, the tombstone call below is under test.
        SalesLineA."BET FN Agent No" := LegacyAgent.Code;
#pragma warning restore PC0037
        SalesLineA.Modify(false);

        CallTombstoneCreateSalesCommissionLines(SalesLineA);

        DocCommissionLineTombstone.SetRange(Type, DocCommissionLineTombstone.Type::Sale);
        DocCommissionLineTombstone.SetRange("Document Type", SalesLineA."Document Type");
        DocCommissionLineTombstone.SetRange("Document No.", SalesLineA."Document No.");
        DocCommissionLineTombstone.SetRange("Document Line No.", SalesLineA."Line No.");
        Assert.RecordIsNotEmpty(DocCommissionLineTombstone);
        if not DocCommissionLineTombstone.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(DocCommissionLineTombstone.TableCaption(), DocCommissionLineTombstone.GetFilters());
        CountTombstone := DocCommissionLineTombstone.Count();

        // ------ New interface path (successor agent field and tables) ------
        SalesScenario.CreateSingleLineSalesOrder(SalesHeaderB, GetDefaultLocationCode(), false, '');
        SalesHeaderB.Validate("BET FN Agent No", BETFNAgent.Code);
        SalesHeaderB.Modify(false);

        SalesLineB.SetRange("Document Type", SalesHeaderB."Document Type");
        SalesLineB.SetRange("Document No.", SalesHeaderB."No.");
        if not SalesLineB.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(SalesLineB.TableCaption(), SalesLineB.GetFilters());

        DocCommissionLineNew.SetRange(Type, DocCommissionLineNew.Type::Sale);
        DocCommissionLineNew.SetRange("Source Document Type", SalesLineB."Document Type");
        DocCommissionLineNew.SetRange("Source Document No.", SalesLineB."Document No.");
        DocCommissionLineNew.SetRange("Source Document Line No.", SalesLineB."Line No.");
        DocCommissionLineNew.DeleteAll(false);

        RecRef.GetTable(SalesLineB);
        CommissionLineMgrResolver.GetSalesLineMgr().CreateLines(RecRef);

        Assert.RecordIsNotEmpty(DocCommissionLineNew);
        if not DocCommissionLineNew.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(DocCommissionLineNew.TableCaption(), DocCommissionLineNew.GetFilters());
        CountNew := DocCommissionLineNew.Count();

        // ------ Compare ------
        Assert.AreEqual(CountTombstone, CountNew, 'Tombstone and new interface must produce the same number of commission lines');
        Assert.AreEqual(DocCommissionLineTombstone."Agent No.", DocCommissionLineNew."Agent No.", 'Agent No. must match between tombstone and new interface');
        Assert.AreEqual(DocCommissionLineTombstone."Commission %", DocCommissionLineNew."Commission Rate", 'Commission rate must match');
        Assert.AreEqual(DocCommissionLineTombstone."Main Agent", DocCommissionLineNew."Main Agent", 'Main Agent flag must match');
    end;

    // -------------------------------------------------------------------------
    // TB2 — CreateCommissionEntrySalesInv (Tombstone) ≡ PostFromSalesInvoice (New)
    // -------------------------------------------------------------------------
    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure TB2_CreateCommissionEntrySalesInvProducesSameResultAsPostFromSalesInvoice()
    var
        BETFNAgent: Record "BET FN Agent";
        LegacyAgent: Record "BET FN Agent";
        CommissionEntryTombstone: Record "BET FN Commission Entry";
        CommissionEntryNew: Record CommissionEntry;
        DocCommissionLine: Record DocumentCommissionLine;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        FakeSalesInvHeader: Record "Sales Invoice Header";
        FakeSalesInvLine: Record "Sales Invoice Line";
        CommEntryPosterResolver: Codeunit CommEntryPosterResolver;
        FakePostedDocNo: Code[20];
    begin
        // [FEATURE] [Commission] [Tombstone]
        // [SCENARIO] TB2: Legacy CreateCommissionEntrySalesInv produces the same commission entries as the new PostInvoice interface

        Initialize();
        CreateAgentPair(BETFNAgent, LegacyAgent);

        // [GIVEN] Sales order line with legacy and successor commission lines for the same agent
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, GetDefaultLocationCode(), false, '');
        SalesHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        SalesHeader.Modify(false);

        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if not SalesLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(SalesLine.TableCaption(), SalesLine.GetFilters());
#pragma warning disable PC0037 // Legacy field; its OnValidate must not run, the tombstone call below creates the legacy lines.
        SalesLine."BET FN Agent No" := LegacyAgent.Code;
#pragma warning restore PC0037
        SalesLine.Modify(false);
        CallTombstoneCreateSalesCommissionLines(SalesLine);

        DocCommissionLine.SetRange(Type, DocCommissionLine.Type::Sale);
        DocCommissionLine.SetRange("Source Document No.", SalesHeader."No.");
        Assert.RecordIsNotEmpty(DocCommissionLine);

        // [GIVEN] Fake posted invoice records — minimal fields needed by both poster implementations
        FakePostedDocNo := LibraryUtility.GenerateGUID();
        FakeSalesInvHeader.Init();
#pragma warning disable PC0037 // Fake posted invoice built in memory only; posted tables are not meant to be validated.
        FakeSalesInvHeader."No." := FakePostedDocNo;
        FakeSalesInvHeader."Sell-to Customer No." := SalesHeader."Sell-to Customer No.";
        FakeSalesInvHeader."Bill-to Customer No." := SalesHeader."Bill-to Customer No.";
        // Not inserted — passed by value only; poster reads field values, does not lookup DB record

        FakeSalesInvLine.Init();
        FakeSalesInvLine."Document No." := FakePostedDocNo;
        FakeSalesInvLine."Line No." := SalesLine."Line No.";
        FakeSalesInvLine."Sell-to Customer No." := SalesHeader."Sell-to Customer No.";
        FakeSalesInvLine."Bill-to Customer No." := SalesHeader."Bill-to Customer No.";
        FakeSalesInvLine."Posting Date" := WorkDate();
        FakeSalesInvLine.Amount := 100;
        FakeSalesInvLine."Amount Including VAT" := 100;
#pragma warning restore PC0037
        // Not inserted — passed by value only

        // ------ Tombstone path ------
        CallTombstoneCreateCommissionEntrySalesInv(FakeSalesInvLine, FakeSalesInvHeader, SalesLine);

        CommissionEntryTombstone.SetRange("Document No.", FakePostedDocNo);
        Assert.RecordIsNotEmpty(CommissionEntryTombstone);
        if not CommissionEntryTombstone.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionEntryTombstone.TableCaption(), CommissionEntryTombstone.GetFilters());

        // ------ New interface path ------
        CommEntryPosterResolver.GetSalesEntryPoster().PostInvoice(FakeSalesInvLine, FakeSalesInvHeader, SalesLine);

        CommissionEntryNew.SetRange("Document Type", CommissionEntryNew."Document Type"::"Sales Invoice");
        CommissionEntryNew.SetRange("Document No.", FakePostedDocNo);
        Assert.RecordIsNotEmpty(CommissionEntryNew);
        if not CommissionEntryNew.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionEntryNew.TableCaption(), CommissionEntryNew.GetFilters());

        // ------ Compare ------
        Assert.AreEqual(CommissionEntryTombstone.Count(), CommissionEntryNew.Count(), 'Tombstone and new interface must produce the same number of commission entries');
        Assert.AreEqual(CommissionEntryTombstone."Agent No.", CommissionEntryNew."Agent No.", 'Agent No. must match between tombstone and new interface');
        CommissionEntryTombstone.TestField("Document Type", CommissionEntryTombstone."Document Type"::"Sales Invoice");
        CommissionEntryNew.TestField("Document Type", CommissionEntryNew."Document Type"::"Sales Invoice");
        Assert.AreEqual(CommissionEntryTombstone."Document No.", CommissionEntryNew."Document No.", 'Document No. must match');
        Assert.AreEqual(CommissionEntryTombstone."Commission %", CommissionEntryNew."Commission Rate", 'Commission rate must match');
    end;

    // -------------------------------------------------------------------------
    // TB3 — CreatePurchInvFromComDoc (Tombstone) ≡ CreatePurchInvoice (New)
    //        Both must reject a commission header that is still open
    //        (same validation path through CheckCommissionHeader / ValidateHeader).
    // -------------------------------------------------------------------------
    [Test]
    procedure TB3_BothPathsRejectOpenStatusCommissionHeader()
    var
        BETFNAgent: Record "BET FN Agent";
        LegacyAgent: Record "BET FN Agent";
        LegacyCommissionHeader: Record "BET FN Commission Calcu Hdr";
        CommissionHeader: Record CommissionCalculationHeader;
        CommDocumentMgrResolver: Codeunit CommDocumentMgrResolver;
        CommCalculationHeaderRef: RecordRef;
        TombstoneError: Text;
        NewInterfaceError: Text;
    begin
        // [FEATURE] [Commission] [Tombstone]
        // [SCENARIO] TB3: Both tombstone CreatePurchInvFromComDoc and new CreateDocument
        //            reject an open commission header whose agent has no accounting setup.

        Initialize();

        // [GIVEN] Open commission headers (default after Init+Insert) for the legacy and the successor agent
        CreateAgentPair(BETFNAgent, LegacyAgent);

        LegacyCommissionHeader.Init();
        LegacyCommissionHeader.Insert(true);
        LegacyCommissionHeader.Validate("Agent No.", LegacyAgent.Code);
        LegacyCommissionHeader.Modify(false);

        CommissionHeader.Init();
        CommissionHeader.Insert(true);
        CommissionHeader.Validate("Agent No.", BETFNAgent.Code);
        CommissionHeader.Modify(false);

        // ------ Tombstone path ------
        asserterror CallTombstoneCreatePurchInvFromComDoc(LegacyCommissionHeader);
        TombstoneError := GetLastErrorText();
        ClearLastError();

        // ------ New interface path ------
        CommCalculationHeaderRef.GetTable(CommissionHeader);
        asserterror CommDocumentMgrResolver.GetDocumentMgrForCalculationHeader(CommissionHeader).CreateDocument(CommCalculationHeaderRef);
        NewInterfaceError := GetLastErrorText();

        // ------ Both must have raised an error (same validation chain) ------
        Assert.IsTrue(TombstoneError <> '', 'Tombstone CreatePurchInvFromComDoc must raise an error for a header with missing agent fields');
        Assert.IsTrue(NewInterfaceError <> '', 'New interface CreateDocument must raise an error for a header with missing agent fields');
    end;

    #region Private helpers — tombstone dispatch
    local procedure CallTombstoneCreateSalesCommissionLines(var SalesLine: Record "Sales Line")
    var
        CommissionMgt: Codeunit "BET FN Commission Mgt";
    begin
        CommissionMgt.CreateSalesCommissionLines(SalesLine);
    end;

    local procedure CallTombstoneCreateCommissionEntrySalesInv(
        SalesInvLine: Record "Sales Invoice Line";
        SalesInvHeader: Record "Sales Invoice Header";
        SalesLine: Record "Sales Line")
    var
        CommissionMgt: Codeunit "BET FN Commission Mgt";
    begin
        CommissionMgt.CreateCommissionEntrySalesInv(SalesInvLine, SalesInvHeader, SalesLine);
    end;

    local procedure CallTombstoneCreatePurchInvFromComDoc(var CommCalcHeader: Record "BET FN Commission Calcu Hdr")
    var
        CommissionMgt: Codeunit "BET FN Commission Mgt";
    begin
        CommissionMgt.CreatePurchInvFromComDoc(CommCalcHeader);
    end;
    #endregion

    #region Helpers
    local procedure CreateAgentPair(var Agent: Record "BET FN Agent"; var LegacyAgent: Record "BET FN Agent")
    begin
        CommissionScenario.CreateAgent(Agent);
        Agent.Validate("BETFN Commission Rate", 10);
        Agent.Modify(false);

        LegacyAgent := Agent;
#pragma warning disable PC0037 // Legacy commission values must not invoke validation.
        LegacyAgent."Commission %" := Agent."BETFN Commission Rate";
#pragma warning restore PC0037
        LegacyAgent.Modify(false);
    end;

    local procedure GetDefaultLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        exit(Location.Code);
    end;
    #endregion

    [ConfirmHandler]
    procedure ConfirmHandlerYes(_Question: Text; var Reply: Boolean)
    begin
        Reply := true;
    end;

    #region local
    local procedure Initialize()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNCommissionSetup: Record "BET FN Commission Setup";
        CommissionSetup: Record CommissionSetup;
        BETFNLazySetup: Codeunit "LazySetupFixture";
        LibraryERM: Codeunit "Library - ERM";
    begin
        if IsInitialized then
            exit;

        BETFNLazySetup.Run();
        LibrarySales.SetStockoutWarning(false);

        if not BETFNFashionSetup.Get() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(BETFNFashionSetup.TableCaption(), '');
        BETFNFashionSetup.Validate("Skip Stock Value Entries", true);
        BETFNFashionSetup.Modify(false);

        if not BETFNCommissionSetup.Get() then begin
            BETFNCommissionSetup.Init();
            BETFNCommissionSetup.Validate("Key", '');
            BETFNCommissionSetup.Insert(false);
        end;
        if BETFNCommissionSetup."Commission Nos." = '' then begin
            BETFNCommissionSetup.Validate("Commission Nos.", LibraryERM.CreateNoSeriesCode());
            BETFNCommissionSetup.Modify(false);
        end;

        if not CommissionSetup.Get() then begin
            CommissionSetup.Init();
            CommissionSetup.Insert(false);
        end;
        if CommissionSetup."Commission Nos." = '' then begin
            CommissionSetup.Validate("Commission Nos.", LibraryERM.CreateNoSeriesCode());
            CommissionSetup.Modify(false);
        end;

        IsInitialized := true;
        Commit(); // Preserve the one-time setup across test transaction rollbacks.
    end;
    #endregion
}
