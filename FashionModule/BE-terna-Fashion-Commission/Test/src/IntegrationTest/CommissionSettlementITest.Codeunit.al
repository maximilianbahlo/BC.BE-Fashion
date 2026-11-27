namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using Microsoft.Finance.GeneralLedger.Journal;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Foundation.NoSeries;
using Microsoft.Inventory.Ledger;
using Microsoft.Inventory.Location;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.History;
using Microsoft.Sales.Document;
using Microsoft.Sales.History;
using Microsoft.Sales.Receivables;
using System.IO;
using System.Privacy;
using BeTerna.Fashion.Commission.Settlement;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Ledger;

// [FEATURE] [Commission] [Settlement] [Integration]
codeunit 91032 "Commission Settlement ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        CommissionErrorHelper: Codeunit CommissionErrorHelper;
        LibraryERM: Codeunit "Library - ERM";
        LibraryPurchase: Codeunit "Library - Purchase";
        LibrarySales: Codeunit "Library - Sales";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        SalesScenario: Codeunit "SalesScenario";
        CommissionScenario: Codeunit "Commission Scenario";
        IsInitialized: Boolean;
        ExpectedNoDocumentAgent: Code[20];
        ExpectedCommissionNoSeriesCode: Code[20];
        CommissionEmailNoticeIdTok: Label 'BE-TERNA-COMMISSION-EMAIL', Locked = true;
        CommissionEmailConsentRequiredErr: Label 'You must approve the commission email privacy notice before preparing an email.';

    /// <summary>
    /// An empty agent selection finishes without an error or creating a commission calculation header.
    /// </summary>
    [Test]
    [HandlerFunctions('ConfirmHandlerYes,EmptyAgentSelectionFilterPageHandler')]
    procedure CreatePerAgentWithEmptySelectionCreatesNoHeaders()
    var
        Agent: Record "BET FN Agent";
        CommissionHeader: Record CommissionCalculationHeader;
        CommissionSettlementMgt: Codeunit CommissionSettlementMgt;
        HeaderCountBefore: Integer;
    begin
        Agent.SetRange(SystemId, CreateGuid());
        Assert.RecordIsEmpty(Agent);
        HeaderCountBefore := CommissionHeader.Count();

        CommissionSettlementMgt.CreatePerAgent(Agent);

        Assert.AreEqual(HeaderCountBefore, CommissionHeader.Count(), 'An empty agent selection must not create commission calculation headers.');
    end;

    /// <summary>
    /// R01: Resetting a sales credit memo closes its commission header and preserves a same-number sales invoice link.
    /// </summary>
    [Test]
    procedure SalesCreditMemoResetClearsOnlyMatchingCommissionHeader()
    var
        CommissionHeader: Record CommissionCalculationHeader;
        OtherDocumentTypeHeader: Record CommissionCalculationHeader;
        SalesHeader: Record "Sales Header";
        SalesDocumentMgr: Codeunit SalesCommDocumentMgrDef;
        DocumentHeader: RecordRef;
    begin
        SalesHeader."Document Type" := SalesHeader."Document Type"::"Credit Memo";
        SalesHeader."No." := LibraryUtility.GenerateRandomCode(SalesHeader.FieldNo("No."), Database::"Sales Header");
        CreateAppliedCommissionHeader(CommissionHeader, "Item Ledger Document Type"::"Sales Credit Memo", SalesHeader."No.");
        CreateAppliedCommissionHeader(OtherDocumentTypeHeader, "Item Ledger Document Type"::"Sales Invoice", SalesHeader."No.");

        DocumentHeader.GetTable(SalesHeader);
        SalesDocumentMgr.ReopenAfterDocumentReset(DocumentHeader);

        if not CommissionHeader.Get(CommissionHeader."No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionHeader.TableCaption(), CommissionHeader."No.");
        CommissionHeader.TestField(Status, CommissionHeader.Status::closed);
        CommissionHeader.TestField("Applies to Document Type", "Item Ledger Document Type"::" ");
        CommissionHeader.TestField("Applies to Document No.", '');

        if not OtherDocumentTypeHeader.Get(OtherDocumentTypeHeader."No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(OtherDocumentTypeHeader.TableCaption(), OtherDocumentTypeHeader."No.");
        OtherDocumentTypeHeader.TestField(Status, OtherDocumentTypeHeader.Status::"in Invoice/Credit Memo");
        OtherDocumentTypeHeader.TestField("Applies to Document Type", "Item Ledger Document Type"::"Sales Invoice");
        OtherDocumentTypeHeader.TestField("Applies to Document No.", SalesHeader."No.");
    end;

    /// <summary>
    /// R01: Resetting a purchase invoice closes its commission header and preserves a same-number sales shipment link.
    /// </summary>
    [Test]
    procedure PurchaseInvoiceResetClearsOnlyMatchingCommissionHeader()
    var
        CommissionHeader: Record CommissionCalculationHeader;
        OtherDocumentTypeHeader: Record CommissionCalculationHeader;
        PurchaseHeader: Record "Purchase Header";
        PurchDocumentMgr: Codeunit PurchCommDocumentMgrDef;
        DocumentHeader: RecordRef;
    begin
        PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::Invoice;
        PurchaseHeader."No." := LibraryUtility.GenerateRandomCode(PurchaseHeader.FieldNo("No."), Database::"Purchase Header");
        CreateAppliedCommissionHeader(CommissionHeader, "Item Ledger Document Type"::"Purchase Invoice", PurchaseHeader."No.");
        CreateAppliedCommissionHeader(OtherDocumentTypeHeader, "Item Ledger Document Type"::"Sales Shipment", PurchaseHeader."No.");

        DocumentHeader.GetTable(PurchaseHeader);
        PurchDocumentMgr.ReopenAfterDocumentReset(DocumentHeader);

        if not CommissionHeader.Get(CommissionHeader."No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionHeader.TableCaption(), CommissionHeader."No.");
        CommissionHeader.TestField(Status, CommissionHeader.Status::closed);
        CommissionHeader.TestField("Applies to Document Type", "Item Ledger Document Type"::" ");
        CommissionHeader.TestField("Applies to Document No.", '');

        if not OtherDocumentTypeHeader.Get(OtherDocumentTypeHeader."No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(OtherDocumentTypeHeader.TableCaption(), OtherDocumentTypeHeader."No.");
        OtherDocumentTypeHeader.TestField(Status, OtherDocumentTypeHeader.Status::"in Invoice/Credit Memo");
        OtherDocumentTypeHeader.TestField("Applies to Document Type", "Item Ledger Document Type"::"Sales Shipment");
        OtherDocumentTypeHeader.TestField("Applies to Document No.", PurchaseHeader."No.");
    end;

    /// <summary>
    /// R02: Posting a sales invoice completes its negative settlement without changing a same-number credit memo settlement.
    /// </summary>
    [Test]
    procedure SalesInvoicePostingCompletesNegativeSettlement()
    begin
        VerifySalesSettlementPosting("Sales Document Type"::Invoice, "Item Ledger Document Type"::"Sales Invoice",
            "Item Ledger Document Type"::"Sales Credit Memo", -10, true);
    end;

    /// <summary>
    /// R02: Posting a sales credit memo still completes its positive settlement without changing a same-number invoice settlement.
    /// </summary>
    [Test]
    procedure SalesCreditMemoPostingCompletesPositiveSettlement()
    begin
        VerifySalesSettlementPosting("Sales Document Type"::"Credit Memo", "Item Ledger Document Type"::"Sales Credit Memo",
            "Item Ledger Document Type"::"Sales Invoice", 10, true);
    end;

    /// <summary>
    /// R02: Posting a purchase credit memo completes its negative settlement without changing a same-number invoice settlement.
    /// </summary>
    [Test]
    procedure PurchaseCreditMemoPostingCompletesNegativeSettlement()
    begin
        VerifyPurchaseSettlementPosting("Purchase Document Type"::"Credit Memo", "Item Ledger Document Type"::"Purchase Credit Memo",
            "Item Ledger Document Type"::"Purchase Invoice", -10, true);
    end;

    /// <summary>
    /// R02: Posting a purchase invoice still completes its positive settlement without changing a same-number credit memo settlement.
    /// </summary>
    [Test]
    procedure PurchaseInvoicePostingCompletesPositiveSettlement()
    begin
        VerifyPurchaseSettlementPosting("Purchase Document Type"::Invoice, "Item Ledger Document Type"::"Purchase Invoice",
            "Item Ledger Document Type"::"Purchase Credit Memo", 10, true);
    end;

    /// <summary>
    /// R02: An ordinary sales invoice must not complete a settlement linked to the same unposted document number.
    /// </summary>
    [Test]
    procedure OrdinarySalesInvoiceLeavesSettlementUnposted()
    begin
        VerifySalesSettlementPosting("Sales Document Type"::Invoice, "Item Ledger Document Type"::"Sales Invoice",
            "Item Ledger Document Type"::"Sales Credit Memo", -10, false);
    end;

    /// <summary>
    /// R02: An ordinary purchase credit memo must not complete a settlement linked to the same unposted document number.
    /// </summary>
    [Test]
    procedure OrdinaryPurchaseCreditMemoLeavesSettlementUnposted()
    begin
        VerifyPurchaseSettlementPosting("Purchase Document Type"::"Credit Memo", "Item Ledger Document Type"::"Purchase Credit Memo",
            "Item Ledger Document Type"::"Purchase Invoice", -10, false);
    end;

    /// <summary>
    /// R03: A second open header cannot recapture entries or duplicate amounts already captured by the first report.
    /// </summary>
    [Test]
    [HandlerFunctions('NoCommissionDocumentsMessage')]
    procedure SecondHeaderCannotRecaptureCommissionEntries()
    var
        Headers: array[2] of Record CommissionCalculationHeader;
        Entries: array[2] of Record CommissionEntry;
        Agent: Record "BET FN Agent";
        CommissionEntry: Record CommissionEntry;
        EntryIndex: Integer;
    begin
        CreateCaptureFixture(Headers, Entries, Agent);
        ExpectedNoDocumentAgent := Agent.Code;

        RunPreparedReport(Headers[1]);
        RunPreparedReport(Headers[2]);

        VerifyCapturedEntries(Headers, Entries);
        CommissionEntry.SetLoadFields("Commission Calculation No.");
        for EntryIndex := 1 to ArrayLen(Entries) do begin
            Assert.IsTrue(CommissionEntry.Get(Entries[EntryIndex]."Entry No."), 'The original commission entry must remain.');
            CommissionEntry.TestField("Commission Calculation No.", Headers[1]."No.");
        end;
    end;

    /// <summary>
    /// R04: Persistent commission email entries without stored consent fail before source resolution or any consent dialog.
    /// </summary>
    [Test]
    procedure PersistentCommissionEmailRequiresPrivacyConsent()
    begin
        VerifyPersistentCommissionEmailConsent("Privacy Notice Approval State"::"Not set", "Privacy Notice Approval State"::"Not set", false);
    end;

    /// <summary>
    /// R04: A rejected user approval must not permit persistent commission email preparation.
    /// </summary>
    [Test]
    procedure PersistentCommissionEmailRejectsUserConsentRejection()
    begin
        VerifyPersistentCommissionEmailConsent("Privacy Notice Approval State"::Disagreed, "Privacy Notice Approval State"::"Not set", false);
    end;

    /// <summary>
    /// R04: Organization rejection overrides a user's agreement when processing persistent commission emails.
    /// </summary>
    [Test]
    procedure OrganizationRejectionOverridesCommissionUserConsent()
    begin
        VerifyPersistentCommissionEmailConsent("Privacy Notice Approval State"::Agreed, "Privacy Notice Approval State"::Disagreed, false);
    end;

    /// <summary>
    /// R04: Stored user consent permits persistent processing to reach source resolution without sending email.
    /// </summary>
    [Test]
    procedure PersistentCommissionEmailAcceptsUserConsent()
    begin
        VerifyPersistentCommissionEmailConsent("Privacy Notice Approval State"::Agreed, "Privacy Notice Approval State"::"Not set", true);
    end;

    /// <summary>
    /// R04: Organization approval permits persistent processing without an individual approval.
    /// </summary>
    [Test]
    procedure PersistentCommissionEmailAcceptsOrganizationConsent()
    begin
        VerifyPersistentCommissionEmailConsent("Privacy Notice Approval State"::"Not set", "Privacy Notice Approval State"::Agreed, true);
    end;

    /// <summary>
    /// R04: Organization approval retains its standard priority over an individual rejection.
    /// </summary>
    [Test]
    procedure OrganizationApprovalOverridesCommissionUserRejection()
    begin
        VerifyPersistentCommissionEmailConsent("Privacy Notice Approval State"::Disagreed, "Privacy Notice Approval State"::Agreed, true);
    end;

    /// <summary>
    /// R04: An already approved manual email still reaches the existing temporary-source preparation path.
    /// </summary>
    [Test]
    procedure ApprovedManualCommissionEmailRetainsPreparationFlow()
    var
        CommissionHeader: Record CommissionCalculationHeader;
        CommissionEmailMgt: Codeunit CommissionEmailMgt;
    begin
        PrepareCommissionEmailConsent("Privacy Notice Approval State"::"Not set", "Privacy Notice Approval State"::Agreed);
        CommissionHeader.Init();
        CommissionHeader.Validate("No.", LibraryUtility.GenerateRandomCode(CommissionHeader.FieldNo("No."), Database::CommissionCalculationHeader));
        CommissionHeader.Insert(false);

        asserterror CommissionEmailMgt.SendCommissionCalculationByEmail(CommissionHeader);

        Assert.ExpectedError(CommissionHeader.FieldCaption("Agent No."));
        Assert.ExpectedErrorCode('TestField');
    end;

    // -------------------------------------------------------------------------
    // T2 — Recalculate updates CalcLines
    // -------------------------------------------------------------------------
    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure RecalculateUpdatesCalcuLines()
    var
        BETFNAgent: Record "BET FN Agent";
        CommissionHeader: Record CommissionCalculationHeader;
        CommissionLine: Record CommissionCalculationLine;
        SalesHeader: Record "Sales Header";
        CommDocumentMgrResolver: Codeunit CommDocumentMgrResolver;
    begin
        // [FEATURE] [Commission] [Settlement]
        // [SCENARIO] T2: Recalculate refreshes commission amounts on calculation lines

        Initialize();

        // [GIVEN] A posted sales invoice with commission entries + a CalcHeader built from it
        RunSettlementCycle(BETFNAgent, SalesHeader, CommissionHeader);

        CommissionLine.SetRange("Document No.", CommissionHeader."No.");
        CommissionLine.SetRange(Indentation, 1);
        Assert.RecordIsNotEmpty(CommissionLine);

        // [WHEN] Recalculate is called
        CommDocumentMgrResolver.GetDocumentMgrForCalculationHeader(CommissionHeader).Recalculate(CommissionHeader);

        // [THEN] Lines still exist; the call must not error
        CommissionLine.Reset();
        CommissionLine.SetRange("Document No.", CommissionHeader."No.");
        Assert.RecordIsNotEmpty(CommissionLine);
    end;

    // -------------------------------------------------------------------------
    // T3 — ValidateHeader errors on open status
    // -------------------------------------------------------------------------
    /// <summary>
    /// R07: A fully configured non-personal calculation in open status must fail specifically on the required closed status.
    /// </summary>
    [Test]
    procedure ValidateHeaderErrorsWhenStatusIsOpen()
    var
        BETFNAgent: Record "BET FN Agent";
        CommissionHeader: Record CommissionCalculationHeader;
        CommissionSettlementMgt: Codeunit CommissionSettlementMgt;
    begin
        Initialize();
        CommissionScenario.CreateAgentWithoutCommission(BETFNAgent);
        BETFNAgent.Validate("Accounting Type", BETFNAgent."Accounting Type"::"Sales Credit Memo");
        BETFNAgent.Validate("Assigned No.", SalesScenario.CreateCustomerNo());
        BETFNAgent.Validate("G/L Account Commission", LibraryERM.CreateGLAccountWithSalesSetup());
        BETFNAgent.Modify(false);
        CommissionHeader.Init();
        CommissionHeader.Validate("No.", LibraryUtility.GenerateRandomCode(CommissionHeader.FieldNo("No."), Database::CommissionCalculationHeader));
        CommissionHeader.Insert(false);
        CommissionHeader.Validate("Agent No.", BETFNAgent.Code);
        CommissionHeader.Modify(false);
        CommissionHeader.TestField("Personal Accounting", false);
        CommissionHeader.TestField("Only Paid Documents", false);
        CommissionHeader.TestField(Status, CommissionHeader.Status::open);

        asserterror CommissionSettlementMgt.ValidateHeader(CommissionHeader);

        Assert.ExpectedError(CommissionHeader.FieldCaption(Status));
        Assert.ExpectedError(Format(CommissionHeader.Status::closed));
        Assert.ExpectedError(CommissionHeader.TableCaption());
        Assert.ExpectedErrorCode('TestField');
    end;

    // -------------------------------------------------------------------------
    // T4 — TestPayments marks paid entries
    // -------------------------------------------------------------------------
    /// <summary>
    /// R07: A real applied payment marks only its invoice paid, records the fixed payment date, and leaves a same-customer control invoice unpaid.
    /// </summary>
    [Test]
    procedure TestPaymentsRunsWithoutError()
    var
        BETFNAgent: Record "BET FN Agent";
        CommissionHeader: Record CommissionCalculationHeader;
        PaidCommissionLine: Record CommissionCalculationLine;
        UnpaidCommissionLine: Record CommissionCalculationLine;
        PaidCustLedgerEntry: Record "Cust. Ledger Entry";
        UnpaidCustLedgerEntry: Record "Cust. Ledger Entry";
        GenJournalTemplate: Record "Gen. Journal Template";
        GenJournalBatch: Record "Gen. Journal Batch";
        GenJournalLine: Record "Gen. Journal Line";
        CustomerNo: Code[20];
        PaidInvoiceNo: Code[20];
        UnpaidInvoiceNo: Code[20];
        PaidCustLedgerEntryNo: Integer;
        UnpaidCustLedgerEntryNo: Integer;
        ExpectedPaymentDate: Date;
    begin
        InitializeContract();
        CustomerNo := SalesScenario.CreateCustomerNo();
        PaidInvoiceNo := CreatePaymentTestInvoice(CustomerNo);
        UnpaidInvoiceNo := CreatePaymentTestInvoice(CustomerNo);
        CommissionScenario.CreateAgentWithoutCommission(BETFNAgent);
        BETFNAgent.Validate("Personal Accounting", true);
        BETFNAgent.Modify(false);
        BETFNAgent.TestField("Regard Cash Discount", false);
        CommissionHeader.Init();
        CommissionHeader.Insert(true);
        CommissionHeader.Validate("Agent No.", BETFNAgent.Code);
        CommissionHeader.Modify(false);
        CreatePaymentTestCalculationLine(PaidCommissionLine, CommissionHeader."No.", 10000, PaidInvoiceNo, CustomerNo, BETFNAgent.Code);
        CreatePaymentTestCalculationLine(UnpaidCommissionLine, CommissionHeader."No.", 20000, UnpaidInvoiceNo, CustomerNo, BETFNAgent.Code);
        LibraryERM.FindCustomerLedgerEntry(PaidCustLedgerEntry, PaidCustLedgerEntry."Document Type"::Invoice, PaidInvoiceNo);
        LibraryERM.FindCustomerLedgerEntry(UnpaidCustLedgerEntry, UnpaidCustLedgerEntry."Document Type"::Invoice, UnpaidInvoiceNo);
        PaidCustLedgerEntry.TestField(Open, true);
        UnpaidCustLedgerEntry.TestField(Open, true);
        PaidCustLedgerEntryNo := PaidCustLedgerEntry."Entry No.";
        UnpaidCustLedgerEntryNo := UnpaidCustLedgerEntry."Entry No.";
        PaidCustLedgerEntry.CalcFields("Remaining Amount");
        Assert.IsTrue(PaidCustLedgerEntry."Remaining Amount" > 0, 'The invoice to be paid must have a real positive outstanding amount.');
        ExpectedPaymentDate := 20260131D;
        LibraryERM.CreateGenJournalTemplate(GenJournalTemplate);
        LibraryERM.CreateGenJournalBatch(GenJournalBatch, GenJournalTemplate.Name);
        LibraryERM.CreateGeneralJnlLine(GenJournalLine, GenJournalTemplate.Name, GenJournalBatch.Name,
            GenJournalLine."Document Type"::Payment, GenJournalLine."Account Type"::Customer, CustomerNo, -PaidCustLedgerEntry."Remaining Amount");
        GenJournalLine.Validate("Posting Date", ExpectedPaymentDate);
        GenJournalLine.Validate("Bal. Account Type", GenJournalLine."Bal. Account Type"::"G/L Account");
        GenJournalLine.Validate("Bal. Account No.", LibraryERM.CreateGLAccountNo());
        GenJournalLine.Validate("Applies-to Doc. Type", GenJournalLine."Applies-to Doc. Type"::Invoice);
        GenJournalLine.Validate("Applies-to Doc. No.", PaidInvoiceNo);
        GenJournalLine.Modify(true);
        LibraryERM.PostGeneralJnlLine(GenJournalLine);
        PaidCustLedgerEntry.SetLoadFields(Open, "Closed at Date");
        UnpaidCustLedgerEntry.SetLoadFields(Open, "Closed at Date");
        Assert.IsTrue(PaidCustLedgerEntry.Get(PaidCustLedgerEntryNo), 'The paid invoice ledger entry must remain after application.');
        PaidCustLedgerEntry.TestField(Open, false);
        PaidCustLedgerEntry.TestField("Closed at Date", ExpectedPaymentDate);
        Assert.IsTrue(UnpaidCustLedgerEntry.Get(UnpaidCustLedgerEntryNo), 'The unpaid control invoice must remain.');
        UnpaidCustLedgerEntry.TestField(Open, true);
        UnpaidCustLedgerEntry.TestField("Closed at Date", 0D);
        PaidCommissionLine.TestField(Paid, false);
        PaidCommissionLine.TestField("Paid on", 0D);
        UnpaidCommissionLine.TestField(Paid, false);
        UnpaidCommissionLine.TestField("Paid on", 0D);

        RunPreparedTestPayments(CommissionHeader);

        PaidCommissionLine.SetLoadFields(Paid, "Paid on", "Source Document No.");
        UnpaidCommissionLine.SetLoadFields(Paid, "Paid on", "Source Document No.");
        Assert.IsTrue(PaidCommissionLine.Get(CommissionHeader."No.", 10000), 'The paid calculation line must remain.');
        PaidCommissionLine.TestField("Source Document No.", PaidInvoiceNo);
        PaidCommissionLine.TestField(Paid, true);
        PaidCommissionLine.TestField("Paid on", ExpectedPaymentDate);
        Assert.IsTrue(UnpaidCommissionLine.Get(CommissionHeader."No.", 20000), 'The unpaid calculation line must remain.');
        UnpaidCommissionLine.TestField("Source Document No.", UnpaidInvoiceNo);
        UnpaidCommissionLine.TestField(Paid, false);
        UnpaidCommissionLine.TestField("Paid on", 0D);
        CommissionHeader.SetLoadFields("Payment Status");
        if not CommissionHeader.Get(CommissionHeader."No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionHeader.TableCaption(), CommissionHeader."No.");
        CommissionHeader.TestField("Payment Status", CommissionHeader."Payment Status"::"partially paid");
    end;

    // // -------------------------------------------------------------------------
    // // T7 — DeleteUnpaidLines removes open lines
    // // -------------------------------------------------------------------------
    // [Test]
    // procedure DeleteUnpaidLinesRemovesOpenLines()
    // var
    //     BETFNAgent: Record "Agent";
    //     CommissionHeader: Record CommissionCalculationHeader;
    //     CommissionLine: Record CommissionCalculationLine;
    //     SalesHeader: Record "Sales Header";
    //     CommDocumentMgrResolver: Codeunit CommDocumentMgrResolver;
    // begin
    //     // [FEATURE] [Commission] [Settlement]
    //     // [SCENARIO] T7: DeleteUnpaidLines removes all lines that are not paid

    //     Initialize();

    //     RunSettlementCycle(BETFNAgent, SalesHeader, CommissionHeader);

    //     CommissionLine.SetRange("Document No.", CommissionHeader."No.");
    //     CommissionLine.SetRange(Indentation, 0);
    //     CommissionLine.SetRange(Paid, false);
    //     Assert.RecordIsNotEmpty(CommissionLine);

    //     // [WHEN] DeleteUnpaidLines
    //     CommDocumentMgrResolver.GetSettlement().DeleteUnpaidLines(CommissionHeader);

    //     // [THEN] No more unpaid lines remain
    //     CommissionLine.Reset();
    //     CommissionLine.SetRange("Document No.", CommissionHeader."No.");
    //     CommissionLine.SetRange(Indentation, 0);
    //     CommissionLine.SetRange(Paid, false);
    //     Assert.RecordIsEmpty(CommissionLine);
    // end;

    // -------------------------------------------------------------------------
    // T1-equivalent — CreatePerAgent (via report, no FilterPage)
    //   Instead of the full CreatePerAgent (which needs FilterPage.RunModal()),
    //   we verify that the underlying report creates CalcHeader+Lines when
    //   invoked directly, matching what CreatePerAgent does internally.
    // -------------------------------------------------------------------------
    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure DirectReportRunCreatesCalcHeaderForAgent()
    var
        BETFNAgent: Record "BET FN Agent";
        CommissionHeader: Record CommissionCalculationHeader;
        SalesHeader: Record "Sales Header";
    begin
        // [FEATURE] [Commission] [Settlement]
        // [SCENARIO] T1-alt: Running "BET FN Create Commission Calcu" report creates a CalcHeader with Lines

        InitializeContract();

        RunSettlementCycle(BETFNAgent, SalesHeader, CommissionHeader);

        // [THEN] CalcHeader exists for the agent
        VerifyPreparedReportStructure(CommissionHeader, BETFNAgent.Code);
    end;

    /// <summary>
    /// A completely missing commission setup reports the module setup error instead of an unsupported setup type.
    /// </summary>
    [Test]
    procedure MissingCommissionSetupReportsModuleError()
    var
        CommissionSetup: Record CommissionSetup;
        CommissionHeader: Record CommissionCalculationHeader;
        TranslationHelper: Codeunit "Translation Helper";
        ActualErrorText: Text;
        ActualErrorCode: Text;
    begin
        Initialize();
        CommissionSetup.DeleteAll(false);
        Assert.RecordIsEmpty(CommissionSetup);
        TranslationHelper.SetGlobalLanguageById(1033);

        asserterror CommissionHeader.Insert(true);
        ActualErrorText := GetLastErrorText();
        ActualErrorCode := GetLastErrorCode();
        TranslationHelper.RestoreGlobalLanguage();

        Assert.AreEqual('No setup found for Commision. Please open Page "Commision Setup" to configure Commision.', ActualErrorText, 'A missing setup record must retain the module setup error.');
        Assert.AreEqual('Dialog', ActualErrorCode, 'A missing setup record must remain a client business error.');
    end;

    /// <summary>
    /// The module error-action callback opens its setup page and creates the missing setup record.
    /// </summary>
    [Test]
    [HandlerFunctions('ModuleCommissionSetupPageHandler')]
    procedure CommissionSetupErrorCallbackCreatesMissingModuleSetup()
    var
        CommissionSetup: Record CommissionSetup;
        SetupSubscriber: Codeunit CommHelpersSetupSubscriber;
        ReceivedError: ErrorInfo;
    begin
        Initialize();
        CommissionSetup.DeleteAll(false);
        Assert.RecordIsEmpty(CommissionSetup);
        ReceivedError := ErrorInfo.Create();

        SetupSubscriber.OpenCommissionSetup(ReceivedError);

        Assert.IsTrue(CommissionSetup.Get(), 'The module setup page must create its missing setup record.');
        Assert.AreEqual(1, CommissionSetup.Count(), 'The recovery callback must create exactly one module setup record.');
    end;

    /// <summary>
    /// R05: Creating a calculation without its number series reports the module setup field instead of an unsupported setup type.
    /// </summary>
    [Test]
    procedure MissingCommissionNoSeriesReportsModuleFieldError()
    var
        CommissionSetup: Record CommissionSetup;
        CommissionHeader: Record CommissionCalculationHeader;
    begin
        Initialize();
        CommissionSetup.SetLoadFields("Commission Nos.");
        Assert.IsTrue(CommissionSetup.Get(), 'The module setup must exist before testing its missing number series.');
        CommissionSetup.Validate("Commission Nos.", '');
        CommissionSetup.Modify(false);
        CommissionHeader.Init();

        asserterror CommissionHeader.Insert(true);

        Assert.ExpectedError(CommissionSetup.FieldCaption("Commission Nos."));
        Assert.ExpectedError(CommissionSetup.TableCaption());
        Assert.ExpectedErrorCode('TestField');
    end;

    [Test]
    procedure AssistEditWithoutCommissionNoSeriesReportsFieldError()
    var
        CommissionSetup: Record CommissionSetup;
        CommissionHeader: Record CommissionCalculationHeader;
        CommissionHelper: Codeunit CommissionHelper;
    begin
        Initialize();
        Assert.IsTrue(CommissionSetup.Get(), 'The module setup must exist before testing its missing number series.');
        CommissionSetup.Validate("Commission Nos.", '');
        CommissionSetup.Modify(false);

        asserterror CommissionHelper.AssistEdit(CommissionHeader);

        Assert.ExpectedError(CommissionSetup.FieldCaption("Commission Nos."));
        Assert.ExpectedError(CommissionSetup.TableCaption());
        Assert.ExpectedErrorCode('TestField');
    end;

    /// <summary>
    /// R05: The shared setup helper resolves the module's missing account-document number series to its field error.
    /// </summary>
    [Test]
    procedure MissingAccountDocumentNoSeriesReportsModuleFieldError()
    var
        CommissionSetup: Record CommissionSetup;
        HelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        Initialize();
        CommissionSetup.SetLoadFields("Account Document Nos.");
        Assert.IsTrue(CommissionSetup.Get(), 'The module setup must exist before testing its missing account-document number series.');
        CommissionSetup.Validate("Account Document Nos.", '');
        CommissionSetup.Modify(false);

#pragma warning disable AL0432 // Verify compatibility with the obsolete setup helper.
        asserterror HelpersSetup.TestSetupFields(Database::CommissionSetup, CommissionSetup.FieldNo("Account Document Nos."));
#pragma warning restore AL0432

        Assert.ExpectedError(CommissionSetup.FieldCaption("Account Document Nos."));
        Assert.ExpectedError(CommissionSetup.TableCaption());
        Assert.ExpectedErrorCode('Dialog');
    end;

    /// <summary>
    /// R05: The module error-action callback opens the module setup page, not the retained Core page.
    /// </summary>
    [Test]
    [HandlerFunctions('ModuleCommissionSetupPageHandler')]
    procedure CommissionSetupErrorCallbackOpensModulePage()
    var
        SetupSubscriber: Codeunit CommHelpersSetupSubscriber;
        ReceivedError: ErrorInfo;
    begin
        Initialize();
        ReceivedError := ErrorInfo.Create();

        SetupSubscriber.OpenCommissionSetup(ReceivedError);
    end;

    /// <summary>
    /// R05: The existing obsolete Core callback remains callable and still opens the legacy setup page.
    /// </summary>
    [Test]
    [HandlerFunctions('LegacyCommissionSetupPageHandler')]
    procedure LegacyCommissionSetupErrorCallbackStillOpensCorePage()
    var
        HelpersSetup: Codeunit "BET FN Helpers - Setup";
        ReceivedError: ErrorInfo;
    begin
        Initialize();
        ReceivedError := ErrorInfo.Create();

#pragma warning disable AL0432
        HelpersSetup.OpenCommissionSetup(ReceivedError);
#pragma warning restore AL0432
    end;

    /// <summary>
    /// R05: Setup types without an owning handler report a readable business error instead of a technical RecordRef failure.
    /// </summary>
    [Test]
    procedure UnsupportedSetupTypeStillReportsExistingError()
    var
        HelpersSetup: Codeunit "BET FN Helpers - Setup";
        TranslationHelper: Codeunit "Translation Helper";
        ActualErrorText: Text;
        ActualErrorCode: Text;
    begin
        Initialize();
        TranslationHelper.SetGlobalLanguageById(1033);

#pragma warning disable AL0432 // Verify compatibility with the obsolete setup helper.
        asserterror HelpersSetup.TestSetupFields(0, 0);
#pragma warning restore AL0432
        ActualErrorText := GetLastErrorText();
        ActualErrorCode := GetLastErrorCode();
        TranslationHelper.RestoreGlobalLanguage();

        Assert.AreEqual('This setup type is not supported. Contact your administrator.', ActualErrorText, 'An unhandled setup type must report a readable error without technical IDs.');
        Assert.AreEqual('Dialog', ActualErrorCode, 'The unsupported setup type must remain a business error.');
    end;

    [PageHandler]
    procedure ModuleCommissionSetupPageHandler(var SetupPage: TestPage CommissionSetup)
    begin
        SetupPage.Close();
    end;

#pragma warning disable AL0432
    [PageHandler]
    procedure LegacyCommissionSetupPageHandler(var SetupPage: TestPage "BET FN Commission Setup")
    begin
        SetupPage.Close();
    end;
#pragma warning restore AL0432

    /// <summary>
    /// R08: A manually validated calculation number is rejected when the configured series forbids manual numbers.
    /// </summary>
    [Test]
    procedure ManualCommissionNumberRequiresManualSeries()
    var
        CommissionHeader: Record CommissionCalculationHeader;
        NoSeriesRecord: Record "No. Series";
        SeriesCode: Code[20];
    begin
        SeriesCode := ConfigureCommissionNumberSeries(false, 'R1');
        NoSeriesRecord.SetLoadFields("Manual Nos.");
        Assert.IsTrue(NoSeriesRecord.Get(SeriesCode), 'The configured test series must exist.');
        NoSeriesRecord.TestField("Manual Nos.", false);

        asserterror CommissionHeader.Validate("No.", 'R08-MANUAL');

        Assert.ExpectedError(NoSeriesRecord.FieldCaption("Manual Nos."));
        Assert.ExpectedError(SeriesCode);
        Assert.ExpectedErrorCode('Dialog');
    end;

    /// <summary>
    /// R08: An allowed manual number clears the prior series and is preserved on insert without consuming an automatic number.
    /// </summary>
    [Test]
    procedure ManualCommissionNumberClearsSeries()
    var
        CommissionHeader: Record CommissionCalculationHeader;
        StoredHeader: Record CommissionCalculationHeader;
        NoSeriesMgt: Codeunit "No. Series";
        SeriesCode: Code[20];
        ManualNo: Code[20];
        ExpectedNextNo: Code[20];
    begin
        SeriesCode := ConfigureCommissionNumberSeries(true, 'R2');
        ManualNo := LibraryUtility.GenerateRandomCode(CommissionHeader.FieldNo("No."), Database::CommissionCalculationHeader);
        ExpectedNextNo := NoSeriesMgt.PeekNextNo(SeriesCode);
        CommissionHeader.Validate("No. Series", SeriesCode);

        CommissionHeader.Validate("No.", ManualNo);
        CommissionHeader.Insert(true);

        StoredHeader.SetLoadFields("No. Series");
        Assert.IsTrue(StoredHeader.Get(ManualNo), 'The calculation must retain the manually entered number.');
        StoredHeader.TestField("No. Series", '');
        Assert.AreEqual(ExpectedNextNo, NoSeriesMgt.PeekNextNo(SeriesCode), 'Manual numbering must not consume an automatic number.');
    end;

    /// <summary>
    /// R08: Revalidating an unchanged generated number does not invoke manual-number validation or clear its series.
    /// </summary>
    [Test]
    procedure UnchangedCommissionNumberKeepsSeries()
    var
        CommissionHeader: Record CommissionCalculationHeader;
        SeriesCode: Code[20];
        GeneratedNo: Code[20];
    begin
        SeriesCode := ConfigureCommissionNumberSeries(false, 'R3');
        CommissionHeader.Insert(true);
        GeneratedNo := CommissionHeader."No.";
        CommissionHeader.SetLoadFields("No. Series");
        Assert.IsTrue(CommissionHeader.Get(GeneratedNo), 'The generated calculation must exist.');

        CommissionHeader.Validate("No.", GeneratedNo);

        CommissionHeader.TestField("No.", GeneratedNo);
        CommissionHeader.TestField("No. Series", SeriesCode);
    end;

    /// <summary>
    /// R08: Inserting a blank calculation number still uses automatic numbering when manual numbers are disabled.
    /// </summary>
    [Test]
    procedure AutomaticCommissionNumberWorksWithManualBlocked()
    var
        CommissionHeader: Record CommissionCalculationHeader;
        NoSeriesMgt: Codeunit "No. Series";
        SeriesCode: Code[20];
        ExpectedNo: Code[20];
    begin
        SeriesCode := ConfigureCommissionNumberSeries(false, 'R4');
        ExpectedNo := NoSeriesMgt.PeekNextNo(SeriesCode);

        CommissionHeader.Insert(true);

        CommissionHeader.TestField("No.", ExpectedNo);
        CommissionHeader.TestField("No. Series", SeriesCode);
        Assert.AreEqual(ExpectedNo, NoSeriesMgt.GetLastNoUsed(SeriesCode), 'Automatic insertion must consume exactly the assigned series number.');
    end;

    /// <summary>
    /// R08: AssistEdit-generated numbers bypass manual validation and retain the selected automatic series on insert.
    /// </summary>
    [Test]
    [HandlerFunctions('SelectCommissionNoSeries')]
    procedure AssistEditCommissionNumberWorksWithManualBlocked()
    var
        CommissionHeader: Record CommissionCalculationHeader;
        StoredHeader: Record CommissionCalculationHeader;
        CommissionHelper: Codeunit CommissionHelper;
        NoSeriesMgt: Codeunit "No. Series";
        ExpectedNo: Code[20];
    begin
        ExpectedCommissionNoSeriesCode := ConfigureCommissionNumberSeries(false, 'R5');
        ExpectedNo := NoSeriesMgt.PeekNextNo(ExpectedCommissionNoSeriesCode);

        Assert.IsTrue(CommissionHelper.AssistEdit(CommissionHeader), 'The selected automatic number series must be accepted.');
        CommissionHeader.Insert(true);

        StoredHeader.SetLoadFields("No. Series");
        Assert.IsTrue(StoredHeader.Get(ExpectedNo), 'The AssistEdit-generated calculation must exist.');
        StoredHeader.TestField("No. Series", ExpectedCommissionNoSeriesCode);
        Assert.AreEqual(ExpectedNo, NoSeriesMgt.GetLastNoUsed(ExpectedCommissionNoSeriesCode), 'Insert must not consume a second number after AssistEdit.');
    end;

    /// <summary>
    /// R08: Cancelling the series lookup preserves the record and does not consume any number.
    /// </summary>
    [Test]
    [HandlerFunctions('CancelCommissionNoSeries')]
    procedure CancelledCommissionAssistEditKeepsNumberSeries()
    var
        CommissionHeader: Record CommissionCalculationHeader;
        CommissionHelper: Codeunit CommissionHelper;
        NoSeriesMgt: Codeunit "No. Series";
        SeriesCode: Code[20];
        ExpectedNextNo: Code[20];
    begin
        SeriesCode := ConfigureCommissionNumberSeries(false, 'R6');
        ExpectedNextNo := NoSeriesMgt.PeekNextNo(SeriesCode);
        CommissionHeader.Validate("No. Series", SeriesCode);

        Assert.IsFalse(CommissionHelper.AssistEdit(CommissionHeader), 'Cancelling the lookup must not report a number assignment.');

        CommissionHeader.TestField("No.", '');
        CommissionHeader.TestField("No. Series", SeriesCode);
        Assert.AreEqual(ExpectedNextNo, NoSeriesMgt.PeekNextNo(SeriesCode), 'Cancelling AssistEdit must not consume a number.');
    end;

    [ModalPageHandler]
    procedure SelectCommissionNoSeries(var NoSeriesPage: TestPage "No. Series")
    begin
        NoSeriesPage.GoToKey(ExpectedCommissionNoSeriesCode);
        NoSeriesPage.Code.AssertEquals(ExpectedCommissionNoSeriesCode);
        NoSeriesPage.OK().Invoke();
    end;

    [ModalPageHandler]
    procedure CancelCommissionNoSeries(var NoSeriesPage: TestPage "No. Series")
    begin
        NoSeriesPage.Cancel().Invoke();
    end;

    #region Helpers
    local procedure ConfigureCommissionNumberSeries(AllowManual: Boolean; Prefix: Code[3]): Code[20]
    var
        CommissionSetup: Record CommissionSetup;
        NoSeriesRecord: Record "No. Series";
        SeriesCode: Code[20];
    begin
        Initialize();
        SeriesCode := LibraryERM.CreateNoSeriesCode(Prefix);
        NoSeriesRecord.SetLoadFields("Default Nos.", "Manual Nos.");
        Assert.IsTrue(NoSeriesRecord.Get(SeriesCode), 'The dedicated test series must exist.');
        NoSeriesRecord.Validate("Default Nos.", true);
        NoSeriesRecord.Validate("Manual Nos.", AllowManual);
        NoSeriesRecord.Modify(true);
        CommissionSetup.SetLoadFields("Commission Nos.");
        Assert.IsTrue(CommissionSetup.Get(), 'The module setup must exist.');
        CommissionSetup.Validate("Commission Nos.", SeriesCode);
        CommissionSetup.Modify(false);
        exit(SeriesCode);
    end;

    local procedure CreatePaymentTestInvoice(CustomerNo: Code[20]): Code[20]
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
    begin
        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::Invoice, CustomerNo);
        SalesHeader.SetHideValidationDialog(true);
        SalesHeader.Validate("Posting Date", 20260115D);
        SalesHeader.Validate("Document Date", 20260115D);
        SalesHeader.Validate("Prices Including VAT", false);
        SalesHeader.Validate("Payment Terms Code", '');
        SalesHeader.Validate("Payment Method Code", '');
        SalesHeader.Modify(true);
        LibrarySales.CreateSalesLine(SalesLine, SalesHeader, SalesLine.Type::"G/L Account", LibraryERM.CreateGLAccountWithSalesSetup(), 1);
        SalesLine.Validate("Gen. Prod. Posting Group",
            CreateSettlementPostingGroup(SalesLine."Gen. Bus. Posting Group", SalesLine."VAT Prod. Posting Group"));
        SalesLine.Validate("Unit Price", 100);
        SalesLine.Modify(true);
        exit(LibrarySales.PostSalesDocument(SalesHeader, false, true));
    end;

    local procedure CreateSettlementPostingGroup(GenBusPostingGroupCode: Code[20]; VATProdPostingGroupCode: Code[20]): Code[20]
    var
        GeneralPostingSetup: Record "General Posting Setup";
        GenProductPostingGroup: Record "Gen. Product Posting Group";
    begin
        LibraryERM.CreateGenProdPostingGroup(GenProductPostingGroup);
        GenProductPostingGroup.Validate("Def. VAT Prod. Posting Group", VATProdPostingGroupCode);
        GenProductPostingGroup.Modify(true);
        LibraryERM.CreateGeneralPostingSetup(GeneralPostingSetup, GenBusPostingGroupCode, GenProductPostingGroup.Code);
        GeneralPostingSetup.TestField(Blocked, false);
        GeneralPostingSetup.Validate("Sales Account", LibraryERM.CreateGLAccountNo());
        GeneralPostingSetup.Validate("Sales Credit Memo Account", LibraryERM.CreateGLAccountNo());
        GeneralPostingSetup.Validate("Purch. Account", LibraryERM.CreateGLAccountNo());
        GeneralPostingSetup.Validate("Purch. Credit Memo Account", LibraryERM.CreateGLAccountNo());
        GeneralPostingSetup.Modify(true);
        exit(GenProductPostingGroup.Code);
    end;

    local procedure CreatePaymentTestCalculationLine(var CommissionLine: Record CommissionCalculationLine; CalculationNo: Code[20]; LineNo: Integer; InvoiceNo: Code[20]; CustomerNo: Code[20]; AgentNo: Code[20])
    begin
        CommissionLine.Init();
        CommissionLine.Validate("Document No.", CalculationNo);
        CommissionLine.Validate("Line No.", LineNo);
        CommissionLine.Validate("Source Document Type", "Item Ledger Document Type"::"Sales Invoice");
        CommissionLine.Validate("Source Document No.", InvoiceNo);
        CommissionLine.Validate("Bill-to Customer No.", CustomerNo);
        CommissionLine.Validate("Agent No.", AgentNo);
        CommissionLine.Validate(Indentation, 0);
        CommissionLine.Insert(false);
    end;

    local procedure VerifyPersistentCommissionEmailConsent(UserApproval: Enum "Privacy Notice Approval State"; OrganizationApproval: Enum "Privacy Notice Approval State"; ExpectSourceResolution: Boolean)
    var
        EmailEntry: Record "BET FN Email Document Entry";
        EmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
        TranslationHelper: Codeunit "Translation Helper";
        SourceSystemId: Guid;
        SourceNo: Code[20];
        EntryNo: Integer;
        ExpectedPrivacyError: Text;
        ActualErrorText: Text;
        ActualErrorCode: Text;
    begin
        PrepareCommissionEmailConsent(UserApproval, OrganizationApproval);
        SourceSystemId := CreateGuid();
        SourceNo := LibraryUtility.GenerateRandomCode(EmailEntry.FieldNo("Source No."), Database::"BET FN Email Document Entry");
        EntryNo := EmailDocumentMgt.CreateEmailDocumentEntryWithSourceNo(SourceNo, Database::CommissionCalculationHeader, SourceSystemId, true);
        Assert.IsTrue(EntryNo > 0, 'The public integration entry point must create a persistent email entry.');
        EmailEntry.SetLoadFields("Source Type", "Source SystemId", "Created Entry Manual", "Email Sent");
        Assert.IsTrue(EmailEntry.Get(EntryNo), 'The persistent email entry must exist.');
        Assert.IsFalse(EmailEntry.IsTemporary(), 'The regression must exercise a persistent email entry.');
        EmailEntry.TestField("Created Entry Manual", true);
        EmailEntry.TestField("Email Sent", false);
        EmailEntry.SetRecFilter();

        TranslationHelper.SetGlobalLanguageById(1033);
        ExpectedPrivacyError := CommissionEmailConsentRequiredErr;
        asserterror EmailDocumentMgt.SendEmailDocumentEntryBatch(EmailEntry, false);
        ActualErrorText := GetLastErrorText();
        ActualErrorCode := GetLastErrorCode();
        TranslationHelper.RestoreGlobalLanguage();

        Assert.AreEqual('Dialog', ActualErrorCode, 'The error must be the expected business error, not a dialog or database failure.');
        if ExpectSourceResolution then
            Assert.IsTrue(StrPos(ActualErrorText, Format(SourceSystemId)) > 0, 'Approved processing must reach the deliberately missing source, before any email can be sent.')
        else
            Assert.AreEqual(ExpectedPrivacyError, ActualErrorText, 'Missing effective consent must fail before source, layout or email processing.');
    end;

    local procedure PrepareCommissionEmailConsent(UserApproval: Enum "Privacy Notice Approval State"; OrganizationApproval: Enum "Privacy Notice Approval State")
    var
        PrivacyNoticeRecord: Record "Privacy Notice";
        PrivacyNoticeApproval: Record "Privacy Notice Approval";
        PrivacyNotice: Codeunit "Privacy Notice";
        OrganizationUserId: Guid;
    begin
        Initialize();
        Assert.AreNotEqual(OrganizationUserId, UserSecurityId(), 'The test user must have a distinct user security ID.');
        PrivacyNoticeRecord.SetLoadFields(ID);
        if not PrivacyNoticeRecord.Get(CommissionEmailNoticeIdTok) then
            Assert.IsTrue(PrivacyNotice.CreatePrivacyNotice(CommissionEmailNoticeIdTok, 'BE-terna Commission Email', 'https://www.be-terna.com/legal'), 'The Commission privacy notice fixture must exist.');
        PrivacyNoticeApproval.SetRange(ID, CommissionEmailNoticeIdTok);
        PrivacyNoticeApproval.SetRange("User SID", OrganizationUserId);
        PrivacyNoticeApproval.DeleteAll(false);
        PrivacyNoticeApproval.SetRange("User SID", UserSecurityId());
        PrivacyNoticeApproval.DeleteAll(false);
        InsertCommissionEmailConsent(OrganizationUserId, OrganizationApproval);
        InsertCommissionEmailConsent(UserSecurityId(), UserApproval);
    end;

    local procedure InsertCommissionEmailConsent(ApprovalUserId: Guid; ApprovalState: Enum "Privacy Notice Approval State")
    var
        PrivacyNoticeApproval: Record "Privacy Notice Approval";
    begin
        if ApprovalState = ApprovalState::"Not set" then
            exit;
        PrivacyNoticeApproval.Init();
        PrivacyNoticeApproval.Validate(ID, CommissionEmailNoticeIdTok);
        PrivacyNoticeApproval.Validate("User SID", ApprovalUserId);
        PrivacyNoticeApproval.Validate("Approver User SID", UserSecurityId());
        PrivacyNoticeApproval.Validate(Approved, ApprovalState = ApprovalState::Agreed);
        PrivacyNoticeApproval.Insert(false);
    end;

    local procedure CreateCaptureFixture(var Headers: array[2] of Record CommissionCalculationHeader; var Entries: array[2] of Record CommissionEntry; var Agent: Record "BET FN Agent")
    var
        HeaderIndex: Integer;
        EntryIndex: Integer;
        SourceDocumentNo: Code[20];
    begin
        Initialize();
        CommissionScenario.CreateAgentWithoutCommission(Agent);
        Agent.Validate("Personal Accounting", true);
        Agent.Modify(false);
        for HeaderIndex := 1 to ArrayLen(Headers) do begin
            Headers[HeaderIndex].Init();
            Headers[HeaderIndex].Validate("No.", LibraryUtility.GenerateRandomCode(Headers[HeaderIndex].FieldNo("No."), Database::CommissionCalculationHeader));
            Headers[HeaderIndex].Insert(false);
            Headers[HeaderIndex].Validate("Agent No.", Agent.Code);
            Headers[HeaderIndex].Modify(false);
        end;

        SourceDocumentNo := LibraryUtility.GenerateRandomCode(Entries[1].FieldNo("Document No."), Database::CommissionEntry);
        for EntryIndex := 1 to ArrayLen(Entries) do begin
            Entries[EntryIndex].Init();
            Entries[EntryIndex].Validate("Document Type", "Item Ledger Document Type"::"Sales Invoice");
#pragma warning disable PC0037
            Entries[EntryIndex]."Document No." := SourceDocumentNo;
#pragma warning restore PC0037
            Entries[EntryIndex].Validate("Document Line No.", EntryIndex * 10000);
            Entries[EntryIndex].Validate("Agent No.", Agent.Code);
            Entries[EntryIndex].Validate("Posting Date", 20260115D);
            Entries[EntryIndex].Validate("Currency Factor (Document)", 1);
            Entries[EntryIndex].Validate(Amount, 100);
            Entries[EntryIndex].Validate("Amount (LCY)", 100);
            Entries[EntryIndex].Validate("Amount Including VAT", 119);
            Entries[EntryIndex].Validate("Amount Including VAT (LCY)", 119);
            Entries[EntryIndex].Validate(Quantity, 1);
            Entries[EntryIndex].Validate("Commission Rate", 5);
            Entries[EntryIndex].Validate("Original Commission Rate", 5);
            Entries[EntryIndex].Insert(true);
        end;
    end;

    local procedure VerifyCapturedEntries(Headers: array[2] of Record CommissionCalculationHeader; Entries: array[2] of Record CommissionEntry)
    var
        CommissionEntry: Record CommissionEntry;
        CommissionLine: Record CommissionCalculationLine;
        SummaryLine: Record CommissionCalculationLine;
        EntryIndex: Integer;
        HeaderIndex: Integer;
        TotalAmount: Decimal;
        TotalCommission: Decimal;
    begin
        CommissionEntry.SetLoadFields("Commission captured", "Commission Calculation No.", "Com. Calculation Line No.", Amount);
        for EntryIndex := 1 to ArrayLen(Entries) do begin
            Assert.IsTrue(CommissionEntry.Get(Entries[EntryIndex]."Entry No."), 'Every source entry must remain after capture.');
            CommissionEntry.TestField("Commission captured", true);
            CommissionEntry.TestField(Amount, 100);
            Assert.IsTrue(CommissionEntry."Commission Calculation No." in [Headers[1]."No.", Headers[2]."No."], 'Only one of the two competing headers may own the entry.');
            CommissionLine.Reset();
            CommissionLine.SetLoadFields("Commission Entry No.", Indentation, Amount, "Commission (LCY)");
            CommissionLine.SetRange("Commission Entry No.", CommissionEntry."Entry No.");
            CommissionLine.SetRange(Indentation, 1);
            Assert.AreEqual(1, CommissionLine.Count(), 'A source entry must have exactly one financial detail line across all headers.');
            Assert.IsTrue(CommissionLine.FindFirst(), 'The unique captured detail line must exist.');
            CommissionLine.TestField("Document No.", CommissionEntry."Commission Calculation No.");
            CommissionLine.TestField("Line No.", CommissionEntry."Com. Calculation Line No.");
            CommissionLine.TestField(Amount, 100);
            CommissionLine.TestField("Commission (LCY)", 5);
        end;
        for HeaderIndex := 1 to ArrayLen(Headers) do begin
            SummaryLine.Reset();
            SummaryLine.SetRange("Document No.", Headers[HeaderIndex]."No.");
            SummaryLine.SetRange(Indentation, 0);
            SummaryLine.CalcSums(Amount, "Commission (LCY)");
            TotalAmount += SummaryLine.Amount;
            TotalCommission += SummaryLine."Commission (LCY)";
        end;
        Assert.AreEqual(200, TotalAmount, 'Both headers together must contain the original net amount only once.');
        Assert.AreEqual(10, TotalCommission, 'Both headers together must contain exactly two commissions of five.');
    end;

    local procedure VerifySalesSettlementPosting(DocumentType: Enum "Sales Document Type"; AppliedDocumentType: Enum "Item Ledger Document Type"; OtherDocumentType: Enum "Item Ledger Document Type"; CommissionAmount: Decimal; IsCommissionDocument: Boolean)
    var
        CommissionHeader: Record CommissionCalculationHeader;
        OtherCommissionHeader: Record CommissionCalculationHeader;
        CommissionEntry: Record CommissionEntry;
        OtherCommissionEntry: Record CommissionEntry;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesCreditMemoHeader: Record "Sales Cr.Memo Header";
        PostedDocumentNo: Code[20];
    begin
        Initialize();
        SalesHeader.SetHideValidationDialog(true);
        LibrarySales.CreateSalesHeader(SalesHeader, DocumentType, SalesScenario.CreateCustomerNo());
        SalesHeader.Validate("Prices Including VAT", false);
        SalesHeader.Validate("BET FN Created From Commission", IsCommissionDocument);
        SalesHeader.Modify(true);
        LibrarySales.CreateSalesLine(SalesLine, SalesHeader, SalesLine.Type::"G/L Account", LibraryERM.CreateGLAccountWithSalesSetup(), 1);
        SalesLine.Validate("Gen. Prod. Posting Group",
            CreateSettlementPostingGroup(SalesLine."Gen. Bus. Posting Group", SalesLine."VAT Prod. Posting Group"));
        SalesLine.Validate("Unit Price", 10);
        SalesLine.Modify(true);
        CreateSettlementPostingFixture(CommissionHeader, CommissionEntry, AppliedDocumentType, SalesHeader."No.", CommissionAmount);
        CreateSettlementPostingFixture(OtherCommissionHeader, OtherCommissionEntry, OtherDocumentType, SalesHeader."No.", 20);

        PostedDocumentNo := LibrarySales.PostSalesDocument(SalesHeader, false, true);

        SalesInvoiceHeader.SetLoadFields("No.");
        SalesCreditMemoHeader.SetLoadFields("No.");
        if DocumentType = DocumentType::Invoice then
            Assert.IsTrue(SalesInvoiceHeader.Get(PostedDocumentNo), 'The posted sales invoice must exist.')
        else
            Assert.IsTrue(SalesCreditMemoHeader.Get(PostedDocumentNo), 'The posted sales credit memo must exist.');
        if IsCommissionDocument then
            VerifySettlementPostingState(CommissionHeader, CommissionEntry, PostedDocumentNo, true)
        else
            VerifySettlementPostingState(CommissionHeader, CommissionEntry, SalesHeader."No.", false);
        VerifySettlementPostingState(OtherCommissionHeader, OtherCommissionEntry, SalesHeader."No.", false);
    end;

    local procedure VerifyPurchaseSettlementPosting(DocumentType: Enum "Purchase Document Type"; AppliedDocumentType: Enum "Item Ledger Document Type"; OtherDocumentType: Enum "Item Ledger Document Type"; CommissionAmount: Decimal; IsCommissionDocument: Boolean)
    var
        CommissionHeader: Record CommissionCalculationHeader;
        OtherCommissionHeader: Record CommissionCalculationHeader;
        CommissionEntry: Record CommissionEntry;
        OtherCommissionEntry: Record CommissionEntry;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchaseInvoiceHeader: Record "Purch. Inv. Header";
        PurchaseCreditMemoHeader: Record "Purch. Cr. Memo Hdr.";
        PurchaseScenario: Codeunit PurchaseScenario;
        PostedDocumentNo: Code[20];
    begin
        Initialize();
        PurchaseHeader.SetHideValidationDialog(true);
        LibraryPurchase.CreatePurchHeader(PurchaseHeader, DocumentType, PurchaseScenario.CreateVendorNo());
        PurchaseHeader.Validate("Prices Including VAT", false);
        PurchaseHeader.Validate("Vendor Invoice No.", PurchaseHeader."No.");
        PurchaseHeader.Validate("Vendor Cr. Memo No.", PurchaseHeader."No.");
        PurchaseHeader.Validate("BET FN Created From Commission", IsCommissionDocument);
        PurchaseHeader.Modify(true);
        LibraryPurchase.CreatePurchaseLine(PurchaseLine, PurchaseHeader, PurchaseLine.Type::"G/L Account", LibraryERM.CreateGLAccountWithPurchSetup(), 1);
        PurchaseLine.Validate("Gen. Prod. Posting Group",
            CreateSettlementPostingGroup(PurchaseLine."Gen. Bus. Posting Group", PurchaseLine."VAT Prod. Posting Group"));
        PurchaseLine.Validate("Direct Unit Cost", 10);
        PurchaseLine.Modify(true);
        CreateSettlementPostingFixture(CommissionHeader, CommissionEntry, AppliedDocumentType, PurchaseHeader."No.", CommissionAmount);
        CreateSettlementPostingFixture(OtherCommissionHeader, OtherCommissionEntry, OtherDocumentType, PurchaseHeader."No.", 20);

        PostedDocumentNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, false, true);

        PurchaseInvoiceHeader.SetLoadFields("No.");
        PurchaseCreditMemoHeader.SetLoadFields("No.");
        if DocumentType = DocumentType::Invoice then
            Assert.IsTrue(PurchaseInvoiceHeader.Get(PostedDocumentNo), 'The posted purchase invoice must exist.')
        else
            Assert.IsTrue(PurchaseCreditMemoHeader.Get(PostedDocumentNo), 'The posted purchase credit memo must exist.');
        if IsCommissionDocument then
            VerifySettlementPostingState(CommissionHeader, CommissionEntry, PostedDocumentNo, true)
        else
            VerifySettlementPostingState(CommissionHeader, CommissionEntry, PurchaseHeader."No.", false);
        VerifySettlementPostingState(OtherCommissionHeader, OtherCommissionEntry, PurchaseHeader."No.", false);
    end;

    local procedure CreateSettlementPostingFixture(var CommissionHeader: Record CommissionCalculationHeader; var CommissionEntry: Record CommissionEntry; DocumentType: Enum "Item Ledger Document Type"; DocumentNo: Code[20]; CommissionAmount: Decimal)
    var
        CommissionLine: Record CommissionCalculationLine;
    begin
        CreateAppliedCommissionHeader(CommissionHeader, DocumentType, DocumentNo);
        CommissionEntry.Init();
        CommissionEntry.Validate(Amount, CommissionAmount);
        CommissionEntry.Validate("Commission captured", true);
        CommissionEntry.Validate("Commission Calculation No.", CommissionHeader."No.");
        CommissionEntry.Validate("Com. Calculation Line No.", 20000);
        CommissionEntry.Insert(true);

        CommissionLine.Init();
        CommissionLine.Validate("Document No.", CommissionHeader."No.");
        CommissionLine.Validate("Line No.", 10000);
        CommissionLine.Validate("Applies to Document Type", DocumentType);
        CommissionLine.Validate("Applies to Document No.", DocumentNo);
        CommissionLine.Validate("Commission (Agent)", CommissionAmount);
        CommissionLine.Insert(false);
        CommissionLine.Init();
        CommissionLine.Validate("Line No.", 20000);
        CommissionLine.Validate(Indentation, 1);
        CommissionLine.Validate("Commission Entry No.", CommissionEntry."Entry No.");
        CommissionLine.Validate("Applies to Document Type", DocumentType);
        CommissionLine.Validate("Applies to Document No.", DocumentNo);
        CommissionLine.Validate("Commission (Agent)", CommissionAmount);
        CommissionLine.Insert(false);
    end;

    local procedure VerifySettlementPostingState(ExpectedHeader: Record CommissionCalculationHeader; ExpectedEntry: Record CommissionEntry; ExpectedDocumentNo: Code[20]; ExpectedPosted: Boolean)
    var
        CommissionHeader: Record CommissionCalculationHeader;
        CommissionLine: Record CommissionCalculationLine;
        CommissionEntry: Record CommissionEntry;
    begin
        CommissionHeader.SetLoadFields(Status, "Applies to Document Type", "Applies to Document No.");
        if not CommissionHeader.Get(ExpectedHeader."No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionHeader.TableCaption(), ExpectedHeader."No.");
        if ExpectedPosted then
            CommissionHeader.TestField(Status, CommissionHeader.Status::posted)
        else
            CommissionHeader.TestField(Status, CommissionHeader.Status::"in Invoice/Credit Memo");
        CommissionHeader.TestField("Applies to Document Type", ExpectedHeader."Applies to Document Type");
        CommissionHeader.TestField("Applies to Document No.", ExpectedDocumentNo);
        CommissionLine.SetLoadFields("Applies to Document Type", "Applies to Document No.");
        if not CommissionLine.Get(ExpectedHeader."No.", 10000) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionLine.TableCaption(), ExpectedHeader."No.");
        CommissionLine.TestField("Applies to Document Type", ExpectedHeader."Applies to Document Type");
        CommissionLine.TestField("Applies to Document No.", ExpectedDocumentNo);
        CommissionEntry.SetLoadFields("Commission posted", "Commission captured", "Commission Calculation No.", "Com. Calculation Line No.", Amount);
        if not CommissionEntry.Get(ExpectedEntry."Entry No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionEntry.TableCaption(), Format(ExpectedEntry."Entry No."));
        CommissionEntry.TestField("Commission posted", ExpectedPosted);
        CommissionEntry.TestField("Commission captured", true);
        CommissionEntry.TestField("Commission Calculation No.", ExpectedHeader."No.");
        CommissionEntry.TestField("Com. Calculation Line No.", 20000);
        CommissionEntry.TestField(Amount, ExpectedEntry.Amount);
    end;

    local procedure CreateAppliedCommissionHeader(var CommissionHeader: Record CommissionCalculationHeader; DocumentType: Enum "Item Ledger Document Type"; DocumentNo: Code[20])
    begin
        CommissionHeader.Init();
        CommissionHeader.Validate("No.", LibraryUtility.GenerateRandomCode(CommissionHeader.FieldNo("No."), Database::CommissionCalculationHeader));
        CommissionHeader.Validate("Applies to Document Type", DocumentType);
        CommissionHeader.Validate("Applies to Document No.", DocumentNo);
#pragma warning disable PC0037
        CommissionHeader.Status := CommissionHeader.Status::"in Invoice/Credit Memo";
#pragma warning restore PC0037
        CommissionHeader.Insert(false);
    end;

    /// <summary>
    /// Creates a posted Sales Invoice with an agent, then runs the commission
    /// calculation report to produce a BET FN Commission Calcu Hdr.
    /// Returns the Agent, the original SalesHeader (now posted), and the CalcHeader.
    /// </summary>
    /// <param name="Agent">The agent created for the settlement.</param>
    /// <param name="SalesHeader">The sales header used to post the invoice.</param>
    /// <param name="CommissionHeader">The commission calculation header created for the agent.</param>
    local procedure RunSettlementCycle(var Agent: Record "BET FN Agent"; var SalesHeader: Record "Sales Header"; var CommissionHeader: Record CommissionCalculationHeader)
    begin
        CommissionScenario.CreateAgent(Agent);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, GetDefaultLocationCode(), false, '');
        SalesHeader.Validate("BET FN Agent No", Agent.Code);
        SalesHeader.Modify(false);
        LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // Build a CalcHeader for the agent covering all commission entries so far
        CommissionHeader.Init();
        CommissionHeader.Validate("No.", '');
        CommissionHeader.Insert(true);
        CommissionHeader.Validate("Agent No.", Agent.Code);
        CommissionHeader.Modify(false);
        RunPreparedReport(CommissionHeader);
        Commit(); // Preserve the settlement fixture after expected validation errors.
    end;

    internal procedure RunPreparedReport(var CommissionHeader: Record CommissionCalculationHeader)
    var
        CommissionCalculation: Report CreateCommissionCalculation;
    begin
        CommissionHeader.SetRecFilter();
        CommissionCalculation.SetTableView(CommissionHeader);
        CommissionCalculation.UseRequestPage(false);
        CommissionCalculation.RunModal();
        if not CommissionHeader.Get(CommissionHeader."No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionHeader.TableCaption(), CommissionHeader."No.");
    end;

    internal procedure RunPreparedTestPayments(var CommissionHeader: Record CommissionCalculationHeader)
    var
        Resolver: Codeunit CommDocumentMgrResolver;
    begin
        Resolver.GetSalesDocumentMgr().TestPayments(CommissionHeader);
    end;

    internal procedure VerifyPreparedReportStructure(CommissionHeader: Record CommissionCalculationHeader; ExpectedAgentNo: Code[20])
    var
        CommissionLine: Record CommissionCalculationLine;
    begin
        CommissionHeader.TestField("Agent No.", ExpectedAgentNo);
        CommissionLine.SetRange("Document No.", CommissionHeader."No.");
        CommissionLine.SetRange(Indentation, 0);
        Assert.RecordIsNotEmpty(CommissionLine);
        CommissionLine.SetRange(Indentation, 1);
        Assert.RecordIsNotEmpty(CommissionLine);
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

    [FilterPageHandler]
    procedure EmptyAgentSelectionFilterPageHandler(var AgentFilters: RecordRef; var PeriodFilters: RecordRef): Boolean
    var
        ReplenishmentLocations: Record "BET FN Replenishment Locations";
    begin
        Assert.AreEqual(Database::"BET FN Agent", AgentFilters.Number(), 'The first filter must belong to agents.');
        Assert.AreEqual(Database::"BET FN Replenishment Locations", PeriodFilters.Number(), 'The second filter must belong to the calculation period.');
        PeriodFilters.SetTable(ReplenishmentLocations);
        ReplenishmentLocations.SetRange("Starting Date", WorkDate());
        ReplenishmentLocations.SetRange("Ending Date", WorkDate());
        PeriodFilters.GetTable(ReplenishmentLocations);
        exit(true);
    end;

    [MessageHandler]
    procedure NoCommissionDocumentsMessage(MessageText: Text[1024])
    begin
        Assert.IsTrue(StrPos(MessageText, ExpectedNoDocumentAgent) > 0, 'The empty second report must identify the expected agent.');
    end;

    #region local
    local procedure InitializeContract()
    var
        TestProfile: Codeunit "Commission Test Profile";
    begin
        Initialize();
        TestProfile.Apply();
    end;

    local procedure Initialize()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNCommissionSetup: Record CommissionSetup;
        BETFNLazySetup: Codeunit "LazySetupFixture";
        TestProfile: Codeunit "Commission Test Profile";
    begin
        if not IsInitialized then begin
            BETFNLazySetup.Run();
            LibrarySales.SetStockoutWarning(false);

            if not BETFNFashionSetup.Get() then
                CommissionErrorHelper.ThrowErrorRecordNotFound(BETFNFashionSetup.TableCaption(), '');
            BETFNFashionSetup.Validate("Skip Stock Value Entries", true);
            BETFNFashionSetup.Modify(false);

            if not BETFNCommissionSetup.Get() then begin
                BETFNCommissionSetup.Init();
                BETFNCommissionSetup.Insert(false);
            end;
            if BETFNCommissionSetup."Commission Nos." = '' then begin
                BETFNCommissionSetup.Validate("Commission Nos.", LibraryUtility.GetGlobalNoSeriesCode());
                BETFNCommissionSetup.Modify(false);
            end;

            IsInitialized := true;
            Commit(); // Preserve the one-time setup across test transaction rollbacks.
        end;
        TestProfile.ApplyStandard();
    end;
    #endregion
}
