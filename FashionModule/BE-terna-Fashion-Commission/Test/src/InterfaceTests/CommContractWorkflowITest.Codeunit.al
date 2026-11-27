namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission;
using Microsoft.Purchases.Document;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission.RateCalculation;
using BeTerna.Fashion.Commission.Settlement;

codeunit 91059 "Comm Contract Workflow ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    /// <summary>
    /// RU-006: All 31 existing agent rules remain unchanged under configured roles.
    /// </summary>
    [Test]
    procedure AgentProductRulesRespectConfiguredProfile()
    var
        AgentTests: Codeunit "Comm Agent Field Subscr ITest";
        Selection: Codeunit "Commission Contract Selection";
    begin
        BindContract(Selection);
        AgentTests.MainAgentUnknownCodeRejectedThroughTestPage();
        AgentTests.SubAgentUnknownCodeRejectedThroughTestPage();
        AgentTests.MainAgentAcceptsCommissionCodeWhenEmpty();
        AgentTests.MainAgentAcceptsFixedRateWhenEmpty();
        AgentTests.MainAgentCommissionCodeReplacesFixedRate();
        AgentTests.MainAgentFixedRateReplacesCommissionCode();
        AgentTests.MainAgentEmptyCommissionCodeClearsFixedRate();
        AgentTests.MainAgentZeroFixedRateClearsCommissionCode();
        AgentTests.MainAgentCommissionCodeValidatesThroughTestPage();
        AgentTests.MainAgentFixedRateValidatesThroughTestPage();
        AgentTests.MainAgentEmptyCodeClearsThroughTestPage();
        AgentTests.MainAgentZeroRateClearsThroughTestPage();
        AgentTests.SubAgentRateValidatesThroughTestPage();
        AgentTests.SubAgentEmptyCodeClearsThroughTestPage();
        AgentTests.SubAgentZeroRateClearsThroughTestPage();
        AgentTests.SubAgentStoredNumberClearsCommissionCode();
        AgentTests.SubAgentStoredNumberClearsFixedRate();
        AgentTests.SubAgentNumberValidationClearsOnTestPage();
        AgentTests.SubAgentCommissionCodeReplacesFixedRate();
        AgentTests.SubAgentFixedRateReplacesCommissionCode();
        AgentTests.SubAgentEmptyCommissionCodeClearsFixedRate();
        AgentTests.SubAgentZeroFixedRateClearsCommissionCode();
        AgentTests.SubAgentRemovingNumberClearsCommissionCode();
        AgentTests.SubAgentRemovingNumberClearsFixedRate();
        AgentTests.SubAgentCommissionCodeValidatesThroughTestPage();
        AgentTests.ShipmentInvoiceCopyCopiesCommissionAgentNo();
        AgentTests.PurchaseLineDefaultsCopyCommissionAgentNo();
        AgentTests.PurchaseHeaderAgentNoPropagatesToOpenLine();
        AgentTests.PurchaseHeaderAgentNoDoesNotPropagateToReceiptLine();
        AgentTests.ItemJournalLineCopyCopiesCommissionAgentNo();
        AgentTests.CustomerStructureBufferCopiesCommissionAgentNo();
        FinishContract(Selection);
    end;

    /// <summary>
    /// RU-007/RU-009: Sales lifecycle contracts retain their assertions and reach selected roles.
    /// </summary>
    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure SalesLifecycleContractsUseSelectedRoles()
    var
        SalesTests: Codeunit "Commission Sales Doc ITest";
        Selection: Codeunit "Commission Contract Selection";
    begin
        BindContract(Selection);
        SalesTests.SalesOrderCreationWithCommission();
        Selection.AssertCalled('Sales Line Manager', 'CreateLines');
        Selection.AssertCalled('Calculator', 'CalculateRateFromDocLine');
        Selection.ClearCalls();
        SalesTests.SalesOrderCreationWithCommissionAndReopenSO();
        Selection.AssertCalled('Sales Line Manager', 'ResetForHeader');
        SalesTests.SalesOrderCreationWithCommissionAndRecreateSalesLines();
        SalesTests.SalesOrderChangeAgent();
        SalesTests.SalesOrderCreationWithCommissionAndLineUpdates();
        SalesTests.SalesOrderCreationWithCommissionAndUpdateCommissionCode();
        FinishContract(Selection);
    end;

    /// <summary>
    /// RU-007/RU-009: Purchase lifecycle contracts retain their assertions and selected role.
    /// </summary>
    [Test]
    procedure PurchaseLifecycleContractsUseSelectedRoles()
    var
        PurchaseTests: Codeunit "Commission Purch Doc ITest";
        Selection: Codeunit "Commission Contract Selection";
    begin
        BindContract(Selection);
        PurchaseTests.PurchaseOrderCreationWithCommission();
        Selection.AssertCalled('Purchase Line Manager', 'CreateLines');
        Selection.ClearCalls();
        PurchaseTests.PurchaseOrderCreationWithCommissionAndReopenSO();
        Selection.AssertCalled('Purchase Line Manager', 'ResetForHeader');
        PurchaseTests.PurchaseOrderCreationWithCommissionAndRecreatePurchaseLines();
        PurchaseTests.PurchaseOrderCreationWithCommissionAndLineUpdates();
        FinishContract(Selection);
    end;

    /// <summary>
    /// RU-007: Sales archive, open/posted copy and buffer methods reach the selected manager.
    /// </summary>
    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure SalesArchiveCopyBufferUseSelectedRole()
    var
        LineTests: Codeunit "Comm Sales Line Mgr ITest";
        Selection: Codeunit "Commission Contract Selection";
    begin
        BindContract(Selection);
        LineTests.ArchiveSalesCommissionLinesFlowsToArchive();
        Selection.AssertCalled('Sales Line Manager', 'ArchiveForLine');
        Selection.ClearCalls();
        LineTests.CopyFromOpenDocTransfersCommissionLines();
        Selection.AssertCalled('Sales Line Manager', 'CopyFromOpenDoc');
        Selection.ClearCalls();
        LineTests.CopyFromPostedDocTransfersCommissionLines();
        Selection.AssertCalled('Sales Line Manager', 'CopyFromPostedDoc');
        Selection.AssertCalled('Sales Entry Poster', 'PostInvoice');
        Selection.ClearCalls();
        LineTests.SaveAndRewriteBufferOnHeaderModify();
        Selection.AssertCalled('Sales Line Manager', 'SaveBufferForHeaderModify');
        Selection.AssertCalled('Sales Line Manager', 'RewriteBufferForHeaderModify');
        FinishContract(Selection);
    end;

    /// <summary>
    /// RU-007: Purchase archive, copy and isolated modify methods reach the selected manager.
    /// </summary>
    [Test]
    procedure PurchaseArchiveCopyModifyUseSelectedRole()
    var
        LineTests: Codeunit "Comm Purch Line Mgr ITest";
        Selection: Codeunit "Commission Contract Selection";
    begin
        BindContract(Selection);
        LineTests.ArchivePurchCommissionLinesFlowsToArchive();
        Selection.AssertCalled('Purchase Line Manager', 'ArchiveForLine');
        Selection.ClearCalls();
        LineTests.CopyFromOpenDocTransfersCommissionLines();
        Selection.AssertCalled('Purchase Line Manager', 'CopyFromOpenDoc');
        Selection.ClearCalls();
        LineTests.CopyFromPostedDocTransfersCommissionLines();
        Selection.AssertCalled('Purchase Line Manager', 'CopyFromPostedDoc');
        Selection.AssertCalled('Purchase Entry Poster', 'PostInvoice');
        Selection.ClearCalls();
        LineTests.CreateLinesFromModifyForPurchaseOrder();
        Selection.AssertCalled('Purchase Line Manager', 'CreateLinesFromModify');
        FinishContract(Selection);
    end;

    /// <summary>
    /// RU-008/RU-009: All existing sales posting contracts preserve amounts, sources and dispatch.
    /// </summary>
    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure SalesPostingContractsUseSelectedRoles()
    var
        PostingTests: Codeunit "Commission Entry Poster ITest";
        Selection: Codeunit "Commission Contract Selection";
    begin
        BindContract(Selection);
        PostingTests.PostSalesInvoiceCreatesCommissionEntry();
        Selection.AssertCalled('Sales Line Manager', 'CreateLines');
        Selection.AssertCalled('Sales Entry Poster', 'PostInvoice');
        Selection.AssertCalled('Calculator', 'CalculateRateFromEntry');
        PostingTests.SalesShipmentThenInvoiceCreatesCommissionOnlyOnce();
        PostingTests.GetSalesShipmentLinesPreservesCommissionSource();
        PostingTests.PartialSalesInvoicesCommissionOnlyPostedQuantity();
        Selection.ClearCalls();
        PostingTests.PostSalesCrMemoCreatesNegativeCommissionEntry();
        Selection.AssertCalled('Sales Entry Poster', 'PostCreditMemo');
        Selection.AssertCalled('Sales Entry Poster', 'MarkHeaderPosted');
        Selection.AssertCalled('Calculator', 'CalculateRateFromEntry');
        PostingTests.PostSalesCrMemoTransfersCommissionCodeToPostedLine();
        PostingTests.PostSalesCrMemoWithoutCommissionLinesLeavesSuccessorFieldsBlank();
        PostingTests.CombinedSalesShipmentsCommissionEachQuantityOnce();
        PostingTests.CombinedSalesLinesKeepMainAndSubAgentCommission();
        FinishContract(Selection);
    end;

    /// <summary>
    /// RU-008/RU-009: All existing purchase posting contracts preserve amounts, sources and dispatch.
    /// </summary>
    [Test]
    procedure PurchasePostingContractsUseSelectedRoles()
    var
        PostingTests: Codeunit "Commission Entry Poster ITest";
        Selection: Codeunit "Commission Contract Selection";
    begin
        BindContract(Selection);
        PostingTests.PostPurchInvoiceCreatesCommissionEntry();
        Selection.AssertCalled('Purchase Line Manager', 'CreateLines');
        Selection.AssertCalled('Purchase Entry Poster', 'PostInvoice');
        Selection.AssertCalled('Purchase Entry Poster', 'MarkHeaderPosted');
        Selection.AssertCalled('Calculator', 'CalculateRateFromEntry');
        PostingTests.PurchReceiptThenInvoiceCreatesCommissionOnlyOnce();
        PostingTests.GetPurchReceiptLinesPreservesCommissionSource();
        PostingTests.PartialPurchInvoicesCommissionOnlyPostedQuantity();
        Selection.ClearCalls();
        PostingTests.PostPurchCrMemoCreatesNegativeCommissionEntry();
        Selection.AssertCalled('Purchase Entry Poster', 'PostCreditMemo');
        Selection.AssertCalled('Calculator', 'CalculateRateFromEntry');
        PostingTests.CombinedPurchReceiptsCommissionEachQuantityOnce();
        PostingTests.CombinedPurchLinesKeepMainAndSubAgentCommission();
        FinishContract(Selection);
    end;

    /// <summary>
    /// RU-009: Blocking and payment smoke reach Sales Document Manager; report is separate.
    /// </summary>
    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure SalesBlockingPaymentsAndReportUseProfile()
    var
        PostingTests: Codeunit "Commission Entry Poster ITest";
        SettlementTests: Codeunit "Commission Settlement ITest";
        Selection: Codeunit "Commission Contract Selection";
    begin
        BindContract(Selection);
        PostingTests.SetSalesInvoiceBlockedTogglesNoCommission();
        Selection.AssertCalled('Sales Document Manager', 'SetDocumentCommissionBlocked');
        Selection.ClearCalls();
        SettlementTests.TestPaymentsRunsWithoutError();
        Selection.AssertCalled('Sales Document Manager', 'TestPayments');
        SettlementTests.DirectReportRunCreatesCalcHeaderForAgent();
        FinishContract(Selection);
    end;

    /// <summary>
    /// RU-010: Existing warehouse workflows remain product regression, not commission coverage.
    /// </summary>
    [Test]
    [HandlerFunctions('PurchaseInvoicesHandler')]
    procedure WarehouseProductRulesRespectConfiguredProfile()
    var
        PurchaseTests: Codeunit "Commission Purch Doc ITest";
        Selection: Codeunit "Commission Contract Selection";
    begin
        BindContract(Selection);
        PurchaseTests.PurchaseOrderForWhseLocation_FN();
        PurchaseTests.PurchaseOrderForWhseLocationAndCreatePurchaseInvoice_FN();
        PurchaseTests.PurchaseOrderWarehouseReceiveWithFNWhsePosting_FN();
        PurchaseTests.PurchaseOrderWarehouseReceiveWithBins();
        FinishContract(Selection);
    end;

    local procedure BindContract(var Selection: Codeunit "Commission Contract Selection")
    begin
        Selection.Configure(
            Enum::CommissionCalculatorType::"Test Contract",
            Enum::CommissionSalesLineMgrType::"Test Contract",
            Enum::CommissionPurchLineMgrType::"Test Contract",
            Enum::CommSalesEntryPosterType::"Test Contract",
            Enum::CommPurchEntryPosterType::"Test Contract",
            Enum::CommSalesDocumentMgrType::"Test Contract",
            Enum::CommPurchDocumentMgrType::Default);
        BindSubscription(Selection);
    end;

    local procedure FinishContract(var Selection: Codeunit "Commission Contract Selection")
    var
        TestProfile: Codeunit "Commission Test Profile";
    begin
        Selection.AssertApplied();
        UnbindSubscription(Selection);
        TestProfile.ApplyStandard();
    end;

    [ConfirmHandler]
    procedure ConfirmHandlerYes(Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;

    [PageHandler]
    procedure PurchaseInvoicesHandler(var PurchaseInvoices: TestPage "Purchase Invoices")
    begin
        PurchaseInvoices.Close();
    end;
}