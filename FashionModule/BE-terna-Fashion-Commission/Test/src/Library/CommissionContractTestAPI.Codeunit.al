namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Settlement;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Ledger;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.Archive;
using Microsoft.Sales.Document;
using Microsoft.Sales.Archive;
using Microsoft.Sales.History;

/// <summary>
/// Runs original shared contracts and prepared customer scenarios with independent expectations.
/// </summary>
codeunit 91061 "Commission Contract Test API"
{
    Access = Public;
    Permissions = tabledata CommissionSetup = r,
        tabledata "BET FN Fashion Setup" = rm;

    var
        TempPreviousSetup: Record CommissionSetup temporary;
        CalculatorTestLib: Codeunit "Commission Calculator Test Lib";
        Assert: Codeunit Assert;
        TestProfile: Codeunit "Commission Test Profile";
        CommissionErrorHelper: Codeunit CommissionErrorHelper;
        RecoveryPending: Boolean;
        CompletedRecoveryAvailable: Boolean;
        BufferRecoveryPending: Boolean;
        MissingCompanyErr: Label 'The commission test company must be supplied.';
        WrongCompanyErr: Label 'The commission test company %1 does not match the current company %2.', Comment = '%1 = Expected test company, %2 = Current company';
        UnknownScenarioErr: Label 'Commission shared test scenario %1 is not supported.', Comment = '%1 = Shared test scenario identifier';

    /// <summary>
    /// Returns the version of the mandatory LCY scenario and recovery contract.
    /// </summary>
    /// <returns>One for the first public calculator test contract.</returns>
    procedure GetApiVersion(): Integer
    begin
        exit(1);
    end;

    /// <summary>
    /// Runs one original shared scenario with its unchanged fixtures and assertions.
    /// </summary>
    /// <param name="ScenarioId">The shared CP scenario identifier.</param>
    /// <param name="ExpectedTestCompany">The explicitly authorized current test company.</param>
    /// <remarks>
    /// This explicit whitelist only maps identifiers to original tests, which retain all business logic and assertions.
    /// The calling customer test registers the original scenario's required UI handlers.
    /// </remarks>
#pragma warning disable LC0010
    procedure RunSharedScenario(ScenarioId: Code[6]; ExpectedTestCompany: Text)
    var
        AgentTests: Codeunit "Comm Agent Field Subscr ITest";
        CalculatorTests: Codeunit "Commission Calculator UTest";
        EntryPosterTests: Codeunit "Commission Entry Poster ITest";
        PurchaseDocumentTests: Codeunit "Commission Purch Doc ITest";
        PurchaseLineTests: Codeunit "Comm Purch Line Mgr ITest";
        SalesDocumentTests: Codeunit "Commission Sales Doc ITest";
        SalesLineTests: Codeunit "Comm Sales Line Mgr ITest";
        SettlementTests: Codeunit "Commission Settlement ITest";
    begin
        CheckCompany(ExpectedTestCompany);
        TestProfile.AssertUnbound();
        case ScenarioId of
            'CP-001':
                AgentTests.MainAgentUnknownCodeRejectedThroughTestPage();
            'CP-002':
                AgentTests.SubAgentUnknownCodeRejectedThroughTestPage();
            'CP-003':
                AgentTests.MainAgentAcceptsCommissionCodeWhenEmpty();
            'CP-004':
                AgentTests.MainAgentAcceptsFixedRateWhenEmpty();
            'CP-005':
                AgentTests.MainAgentCommissionCodeReplacesFixedRate();
            'CP-006':
                AgentTests.MainAgentFixedRateReplacesCommissionCode();
            'CP-007':
                AgentTests.MainAgentEmptyCommissionCodeClearsFixedRate();
            'CP-008':
                AgentTests.MainAgentZeroFixedRateClearsCommissionCode();
            'CP-009':
                AgentTests.MainAgentCommissionCodeValidatesThroughTestPage();
            'CP-010':
                AgentTests.MainAgentFixedRateValidatesThroughTestPage();
            'CP-011':
                AgentTests.MainAgentEmptyCodeClearsThroughTestPage();
            'CP-012':
                AgentTests.MainAgentZeroRateClearsThroughTestPage();
            'CP-013':
                AgentTests.SubAgentRateValidatesThroughTestPage();
            'CP-014':
                AgentTests.SubAgentEmptyCodeClearsThroughTestPage();
            'CP-015':
                AgentTests.SubAgentZeroRateClearsThroughTestPage();
            'CP-016':
                AgentTests.SubAgentStoredNumberClearsCommissionCode();
            'CP-017':
                AgentTests.SubAgentStoredNumberClearsFixedRate();
            'CP-018':
                AgentTests.SubAgentNumberValidationClearsOnTestPage();
            'CP-019':
                AgentTests.SubAgentCommissionCodeReplacesFixedRate();
            'CP-020':
                AgentTests.SubAgentFixedRateReplacesCommissionCode();
            'CP-021':
                AgentTests.SubAgentEmptyCommissionCodeClearsFixedRate();
            'CP-022':
                AgentTests.SubAgentZeroFixedRateClearsCommissionCode();
            'CP-023':
                AgentTests.SubAgentRemovingNumberClearsCommissionCode();
            'CP-024':
                AgentTests.SubAgentRemovingNumberClearsFixedRate();
            'CP-025':
                AgentTests.SubAgentCommissionCodeValidatesThroughTestPage();
            'CP-026':
                AgentTests.ShipmentInvoiceCopyCopiesCommissionAgentNo();
            'CP-027':
                AgentTests.PurchaseLineDefaultsCopyCommissionAgentNo();
            'CP-028':
                AgentTests.PurchaseHeaderAgentNoPropagatesToOpenLine();
            'CP-029':
                AgentTests.PurchaseHeaderAgentNoDoesNotPropagateToReceiptLine();
            'CP-030':
                AgentTests.ItemJournalLineCopyCopiesCommissionAgentNo();
            'CP-031':
                AgentTests.CustomerStructureBufferCopiesCommissionAgentNo();
            'CP-032':
                CalculatorTests.FxEntryFirstDateHasExactThreeCurrencyAmounts();
            'CP-033':
                CalculatorTests.FxEntrySecondDateHasExactThreeCurrencyAmounts();
            'CP-034':
                CalculatorTests.FxEntryCentPrecisionRoundsEachCurrency();
            'CP-035':
                CalculatorTests.FxEntryDocumentNickelPrecisionKeepsAgentCents();
            'CP-036':
                CalculatorTests.FxEntryAgentNickelPrecisionKeepsDocumentCents();
            'CP-037':
                CalculatorTests.FxEntryBothNickelPrecisionsAreIndependent();
            'CP-038':
                CalculatorTests.CalcRateFromDocLineUsesFixedAgentPercent();
            'CP-039':
                CalculatorTests.CalcRateFromEntryUsesFixedCommissionPercent();
            'CP-040':
                SalesDocumentTests.SalesOrderCreationWithCommission();
            'CP-041':
                SalesDocumentTests.SalesOrderCreationWithCommissionAndReopenSO();
            'CP-042':
                SalesDocumentTests.SalesOrderCreationWithCommissionAndRecreateSalesLines();
            'CP-043':
                SalesDocumentTests.SalesOrderChangeAgent();
            'CP-044':
                SalesDocumentTests.SalesOrderCreationWithCommissionAndLineUpdates();
            'CP-045':
                SalesDocumentTests.SalesOrderCreationWithCommissionAndUpdateCommissionCode();
            'CP-046':
                PurchaseDocumentTests.PurchaseOrderCreationWithCommission();
            'CP-047':
                PurchaseDocumentTests.PurchaseOrderCreationWithCommissionAndReopenSO();
            'CP-048':
                PurchaseDocumentTests.PurchaseOrderCreationWithCommissionAndRecreatePurchaseLines();
            'CP-049':
                PurchaseDocumentTests.PurchaseOrderCreationWithCommissionAndLineUpdates();
            'CP-050':
                PurchaseDocumentTests.PurchaseOrderForWhseLocation_FN();
            'CP-051':
                PurchaseDocumentTests.PurchaseOrderForWhseLocationAndCreatePurchaseInvoice_FN();
            'CP-052':
                PurchaseDocumentTests.PurchaseOrderWarehouseReceiveWithFNWhsePosting_FN();
            'CP-053':
                PurchaseDocumentTests.PurchaseOrderWarehouseReceiveWithBins();
            'CP-054':
                EntryPosterTests.PostSalesInvoiceCreatesCommissionEntry();
            'CP-055':
                EntryPosterTests.SalesShipmentThenInvoiceCreatesCommissionOnlyOnce();
            'CP-056':
                EntryPosterTests.GetSalesShipmentLinesPreservesCommissionSource();
            'CP-057':
                EntryPosterTests.PartialSalesInvoicesCommissionOnlyPostedQuantity();
            'CP-058':
                EntryPosterTests.PostSalesCrMemoCreatesNegativeCommissionEntry();
            'CP-059':
                EntryPosterTests.PostSalesCrMemoTransfersCommissionCodeToPostedLine();
            'CP-060':
                EntryPosterTests.PostSalesCrMemoWithoutCommissionLinesLeavesSuccessorFieldsBlank();
            'CP-061':
                EntryPosterTests.PostPurchInvoiceCreatesCommissionEntry();
            'CP-062':
                EntryPosterTests.PurchReceiptThenInvoiceCreatesCommissionOnlyOnce();
            'CP-063':
                EntryPosterTests.GetPurchReceiptLinesPreservesCommissionSource();
            'CP-064':
                EntryPosterTests.PartialPurchInvoicesCommissionOnlyPostedQuantity();
            'CP-065':
                EntryPosterTests.PostPurchCrMemoCreatesNegativeCommissionEntry();
            'CP-066':
                EntryPosterTests.SetSalesInvoiceBlockedTogglesNoCommission();
            'CP-067':
                SalesLineTests.ArchiveSalesCommissionLinesFlowsToArchive();
            'CP-068':
                SalesLineTests.CopyFromOpenDocTransfersCommissionLines();
            'CP-069':
                SalesLineTests.CopyFromPostedDocTransfersCommissionLines();
            'CP-070':
                SalesLineTests.SaveAndRewriteBufferOnHeaderModify();
            'CP-071':
                PurchaseLineTests.ArchivePurchCommissionLinesFlowsToArchive();
            'CP-072':
                PurchaseLineTests.CopyFromOpenDocTransfersCommissionLines();
            'CP-073':
                PurchaseLineTests.CopyFromPostedDocTransfersCommissionLines();
            'CP-074':
                PurchaseLineTests.CreateLinesFromModifyForPurchaseOrder();
            'CP-075':
                SettlementTests.TestPaymentsRunsWithoutError();
            'CP-076':
                SettlementTests.DirectReportRunCreatesCalcHeaderForAgent();
            'CP-077':
                EntryPosterTests.CombinedSalesShipmentsCommissionEachQuantityOnce();
            'CP-078':
                EntryPosterTests.CombinedSalesLinesKeepMainAndSubAgentCommission();
            'CP-079':
                EntryPosterTests.CombinedPurchReceiptsCommissionEachQuantityOnce();
            'CP-080':
                EntryPosterTests.CombinedPurchLinesKeepMainAndSubAgentCommission();
            else
                Error(UnknownScenarioErr, ScenarioId);
        end;
    end;
#pragma warning restore LC0010

    /// <summary>
    /// Runs both original Commission Calculator UTest fixed-rate methods against the supplied customer roles.
    /// </summary>
    /// <param name="Profile">Explicit role configuration; the API binds its own copy.</param>
    /// <param name="ExpectedTestCompany">The explicitly authorized current test company.</param>
    /// <remarks>
    /// Reuses original fixtures and assertions without accepting replacement expectations.
    /// After a caught test failure, call ResetAfterError on the same API instance before product access.
    /// </remarks>
    procedure VerifyFixedRateContracts(var Profile: Codeunit "Commission Contract Selection"; ExpectedTestCompany: Text)
    var
        CalculatorTests: Codeunit "Commission Calculator UTest";
        LocalSelection: Codeunit "Commission Contract Selection";
    begin
        Prepare(Profile, ExpectedTestCompany, LocalSelection);
        CalculatorTests.CalcRateFromDocLineUsesFixedAgentPercent();
        CalculatorTests.CalcRateFromEntryUsesFixedCommissionPercent();
        Complete(LocalSelection);
    end;

    /// <summary>
    /// Verifies one fixed-code-free document context against an independent rate and base.
    /// </summary>
    /// <param name="Profile">Explicit role configuration; the API binds its own copy.</param>
    /// <param name="ExpectedTestCompany">The explicitly authorized current test company.</param>
    /// <param name="InputRate">The prepared agent rate.</param>
    /// <param name="NetAmount">The document net amount in LCY.</param>
    /// <param name="GrossAmount">The document amount including VAT in LCY.</param>
    /// <param name="ExpectedRate">The independently specified returned rate, including zero.</param>
    /// <param name="ExpectedBase">The independently specified document base.</param>
    /// <remarks>Requires existing Commission Setup and LCY precision 0.01. Does not commit or change company.</remarks>
    procedure VerifyDocumentRate(var Profile: Codeunit "Commission Contract Selection"; ExpectedTestCompany: Text; InputRate: Decimal; NetAmount: Decimal; GrossAmount: Decimal; ExpectedRate: Decimal; ExpectedBase: Decimal)
    var
        DocumentCommissionLine: Record DocumentCommissionLine;
        LocalSelection: Codeunit "Commission Contract Selection";
        ActualRate: Decimal;
    begin
        Prepare(Profile, ExpectedTestCompany, LocalSelection);
        ActualRate := CalculatorTestLib.CalculateDocument(DocumentCommissionLine, InputRate, NetAmount, GrossAmount);
        Complete(LocalSelection);
        CalculatorTestLib.VerifyDocumentRate(ActualRate, ExpectedRate);
        CalculatorTestLib.VerifyDocumentBase(DocumentCommissionLine, ExpectedBase);
    end;

    /// <summary>
    /// Verifies one prepared LCY entry, all four bases, all three commissions and the calculated-line flags.
    /// </summary>
    /// <param name="Profile">Explicit role configuration; the API binds its own copy.</param>
    /// <param name="ExpectedTestCompany">The explicitly authorized current test company.</param>
    /// <param name="InputRate">The prepared entry rate.</param>
    /// <param name="NetAmountLCY">The entry net amount in LCY.</param>
    /// <param name="GrossAmountLCY">The entry amount including VAT in LCY.</param>
    /// <param name="ExpectedRate">The independently specified calculated rate, including zero.</param>
    /// <param name="ExpectedBaseLCY">The expected current and original bases in both LCY views.</param>
    /// <param name="ExpectedCommissionLCY">The expected LCY commission, including zero.</param>
    /// <param name="ExpectedCommissionDocument">The expected document commission, including zero.</param>
    /// <param name="ExpectedCommissionAgent">The expected agent commission, including zero.</param>
    /// <remarks>This prepares an entry context, not a posted invoice. Requires LCY precision 0.01 and does not commit.</remarks>
    procedure VerifyEntryCalculation(var Profile: Codeunit "Commission Contract Selection"; ExpectedTestCompany: Text; InputRate: Decimal; NetAmountLCY: Decimal; GrossAmountLCY: Decimal; ExpectedRate: Decimal; ExpectedBaseLCY: Decimal; ExpectedCommissionLCY: Decimal; ExpectedCommissionDocument: Decimal; ExpectedCommissionAgent: Decimal)
    var
        CalculationLine: Record CommissionCalculationLine;
        LocalSelection: Codeunit "Commission Contract Selection";
    begin
        Prepare(Profile, ExpectedTestCompany, LocalSelection);
        CalculatorTestLib.CalculateEntry(CalculationLine, CalculatorTestLib.CreateCalculationHeader(), InputRate, NetAmountLCY, GrossAmountLCY);
        Complete(LocalSelection);
        CalculatorTestLib.VerifyEntryAmounts(CalculationLine, ExpectedRate, ExpectedBaseLCY, ExpectedCommissionLCY, ExpectedCommissionDocument, ExpectedCommissionAgent);
        CalculatorTestLib.VerifyEntryState(CalculationLine, ExpectedRate);
    end;

    /// <summary>
    /// Calculates a prepared native LCY document context without replacing its source or customer data.
    /// </summary>
    /// <param name="Profile">Explicit role configuration; the API binds its own copy.</param>
    /// <param name="ExpectedTestCompany">The explicitly authorized current test company.</param>
    /// <param name="PreparedLine">Native source and agent keys, amounts, date and discount prepared by the caller.</param>
    /// <param name="DocumentNetAmount">The independently prepared document net total.</param>
    /// <param name="DocumentGrossAmount">The independently prepared document gross total.</param>
    /// <param name="DiscountPercent">The discount passed by the real document workflow.</param>
    /// <param name="ExpectedRate">The independent returned rate, including zero and negative values.</param>
    /// <param name="ExpectedBase">The independent document base, including zero and negative values.</param>
    /// <remarks>No initialization, commit or source repair. After a caught Act error call ResetAfterError on this instance.</remarks>
    procedure VerifyPreparedDocumentRate(var Profile: Codeunit "Commission Contract Selection"; ExpectedTestCompany: Text; var PreparedLine: Record DocumentCommissionLine; DocumentNetAmount: Decimal; DocumentGrossAmount: Decimal; DiscountPercent: Decimal; ExpectedRate: Decimal; ExpectedBase: Decimal)
    var
        OriginalLine: Record DocumentCommissionLine;
        LocalSelection: Codeunit "Commission Contract Selection";
        ActualRate: Decimal;
    begin
        Prepare(Profile, ExpectedTestCompany, LocalSelection);
        PreparedLine.TestField("Currency Code", '');
        PreparedLine.TestField("Source Document No.");
        PreparedLine.TestField("Source Document Line No.");
        PreparedLine.TestField("Agent No.");
        OriginalLine := PreparedLine;
        ActualRate := CalculatorTestLib.CalculatePreparedDocument(PreparedLine, DocumentNetAmount, DocumentGrossAmount, DiscountPercent);
        Complete(LocalSelection);
        CalculatorTestLib.VerifyDocumentRate(ActualRate, ExpectedRate);
        CalculatorTestLib.VerifyDocumentBase(PreparedLine, ExpectedBase);
        PreparedLine.TestField(Type, OriginalLine.Type);
        PreparedLine.TestField("Source Document Type", OriginalLine."Source Document Type");
        PreparedLine.TestField("Source Document No.", OriginalLine."Source Document No.");
        PreparedLine.TestField("Source Document Line No.", OriginalLine."Source Document Line No.");
        PreparedLine.TestField("Agent No.", OriginalLine."Agent No.");
        PreparedLine.TestField("Currency Code", OriginalLine."Currency Code");
        PreparedLine.TestField("Posting Date", OriginalLine."Posting Date");
    end;

    /// <summary>
    /// Calculates prepared native entry/header/line contexts with separate mandatory LCY and FX expectations.
    /// </summary>
    /// <param name="Profile">Explicit role configuration; the API binds its own copy.</param>
    /// <param name="ExpectedTestCompany">The explicitly authorized current test company.</param>
    /// <param name="SourceEntry">Prepared entry with reachable native source, agent and customer context.</param>
    /// <param name="PreparedCalculationLine">Prepared line referencing an existing calculation header; not reinitialized.</param>
    /// <param name="DocumentNetAmountLCY">The real document net total in LCY, not necessarily this entry's amount.</param>
    /// <param name="DocumentGrossAmountLCY">The real document gross total in LCY.</param>
    /// <param name="ExpectedCalculation">Independent rate, four bases, three commissions, two flags, document currency, two factors and posting date. Every value is checked, including zero and blank.</param>
    /// <remarks>Preserves input identity and currency context. Does not post, insert results, commit or change company.</remarks>
    procedure VerifyPreparedEntryCalculation(var Profile: Codeunit "Commission Contract Selection"; ExpectedTestCompany: Text; SourceEntry: Record CommissionEntry; var PreparedCalculationLine: Record CommissionCalculationLine; DocumentNetAmountLCY: Decimal; DocumentGrossAmountLCY: Decimal; ExpectedCalculation: Record CommissionCalculationLine temporary)
    var
        CalculationHeader: Record CommissionCalculationHeader;
        OriginalLine: Record CommissionCalculationLine;
        LocalSelection: Codeunit "Commission Contract Selection";
        AgentCurrencyCode: Code[10];
    begin
        Prepare(Profile, ExpectedTestCompany, LocalSelection);
        PreparedCalculationLine.TestField("Document No.");
        CalculationHeader.SetLoadFields("Currency Code (Agent)");
        if not CalculationHeader.Get(PreparedCalculationLine."Document No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CalculationHeader.TableCaption(), PreparedCalculationLine."Document No.");
        AgentCurrencyCode := CalculationHeader."Currency Code (Agent)";
        OriginalLine := PreparedCalculationLine;
        CalculatorTestLib.CalculatePreparedEntry(SourceEntry, PreparedCalculationLine, DocumentNetAmountLCY, DocumentGrossAmountLCY);
        Complete(LocalSelection);
        CalculatorTestLib.VerifyPreparedEntry(PreparedCalculationLine, ExpectedCalculation);
        CalculatorTestLib.VerifyEntryContext(PreparedCalculationLine, OriginalLine);
        CalculationHeader.SetLoadFields("Currency Code (Agent)");
        if not CalculationHeader.Get(OriginalLine."Document No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CalculationHeader.TableCaption(), OriginalLine."Document No.");
        CalculationHeader.TestField("Currency Code (Agent)", AgentCurrencyCode);
    end;

    /// <summary>
    /// Creates the shared two-date FX fixture before customer-specific native record preparation.
    /// </summary>
    /// <param name="ExpectedTestCompany">The explicitly authorized current test company.</param>
    /// <param name="SourceEntry">New code-free entry; customer source keys may be supplied afterwards.</param>
    /// <param name="CalculationLine">New line linked to a new header and independent document/agent currencies.</param>
    /// <param name="PostingDate">The explicitly supplied calculation date.</param>
    /// <param name="InputRate">Prepared source rate, not the expected calculated rate.</param>
    /// <param name="NetAmountLCY">Prepared entry net amount in LCY.</param>
    /// <param name="GrossAmountLCY">Prepared entry gross amount in LCY.</param>
    /// <param name="DocumentFactor">Explicit document factor; not selected automatically by date.</param>
    /// <param name="AgentFactor">Explicit agent factor; not selected automatically by date.</param>
    /// <param name="DocumentPrecision">Document currency rounding precision.</param>
    /// <param name="AgentPrecision">Independent agent currency rounding precision.</param>
    /// <remarks>Creates only fixture inputs. Does not select roles, calculate results or commit.</remarks>
    procedure PrepareFxEntry(ExpectedTestCompany: Text; var SourceEntry: Record CommissionEntry; var CalculationLine: Record CommissionCalculationLine; PostingDate: Date; InputRate: Decimal; NetAmountLCY: Decimal; GrossAmountLCY: Decimal; DocumentFactor: Decimal; AgentFactor: Decimal; DocumentPrecision: Decimal; AgentPrecision: Decimal)
    begin
        CheckCompany(ExpectedTestCompany);
        CalculatorTestLib.PrepareFxEntry(SourceEntry, CalculationLine, PostingDate, InputRate, NetAmountLCY, GrossAmountLCY, DocumentFactor, AgentFactor, DocumentPrecision, AgentPrecision);
    end;

    /// <summary>
    /// Initializes existing shared technical fixtures before the caller prepares customer records.
    /// </summary>
    /// <param name="ExpectedTestCompany">The explicitly authorized current test company.</param>
    /// <remarks>Explicit fixture setup only; never call after customer arrangement. Does not commit or choose customer roles.</remarks>
    procedure InitializeScenarioFixture(ExpectedTestCompany: Text)
    var
        FashionSetup: Record "BET FN Fashion Setup";
        LazySetup: Codeunit LazySetupFixture;
        LibrarySales: Codeunit "Library - Sales";
    begin
        CheckCompany(ExpectedTestCompany);
        TestProfile.AssertUnbound();
        if RecoveryPending or BufferRecoveryPending then
            ResetAfterError(ExpectedTestCompany);
        CompletedRecoveryAvailable := false;
        Clear(TempPreviousSetup);
        LazySetup.Run();
        LibrarySales.SetStockoutWarning(false);
        if not FashionSetup.Get() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(FashionSetup.TableCaption(), '');
#pragma warning disable PC0037
        FashionSetup."Skip Stock Value Entries" := true;
#pragma warning restore PC0037
        FashionSetup.Modify(false);
    end;

    /// <summary>
    /// Runs CP-040/042/043/044/045 on an already prepared native sales order and mandatory expected lines.
    /// </summary>
    /// <param name="Profile">Explicit customer role selections.</param>
    /// <param name="ExpectedTestCompany">The authorized current company.</param>
    /// <param name="ScenarioId">The supported original scenario identifier.</param>
    /// <param name="SalesHeader">Prepared order; its lines and customer data are not recreated by a factory.</param>
    /// <param name="InitialAgent">Prepared initial agent used before the original product actions.</param>
    /// <param name="TargetAgent">Prepared replacement agent for CP-043/044.</param>
    /// <param name="TargetCustomerNo">Prepared replacement customer for CP-042.</param>
    /// <param name="TempExpectedLines">Independent native source fields, calculated fields and state for every resulting commission line. CP-045 also takes its target codes from these input rows.</param>
    /// <remarks>CP-040 includes mandatory rate/base/commission verification. Other cases preserve their original action sequence; no extra release or recalculation is added.</remarks>
    procedure VerifyPreparedSalesOrder(var Profile: Codeunit "Commission Contract Selection"; ExpectedTestCompany: Text; ScenarioId: Code[6]; var SalesHeader: Record "Sales Header"; InitialAgent: Record "BET FN Agent"; TargetAgent: Record "BET FN Agent"; TargetCustomerNo: Code[20]; var TempExpectedLines: Record DocumentCommissionLine temporary)
    var
        SalesLine: Record "Sales Line";
        ActualLine: Record DocumentCommissionLine;
        SalesTests: Codeunit "Commission Sales Doc ITest";
        LibrarySales: Codeunit "Library - Sales";
        LocalSelection: Codeunit "Commission Contract Selection";
    begin
        CheckCompany(ExpectedTestCompany);
        if not (ScenarioId in ['CP-040', 'CP-042', 'CP-043', 'CP-044', 'CP-045']) then
            Error(UnknownScenarioErr, ScenarioId);
        SalesHeader.TestField("Document Type", SalesHeader."Document Type"::Order);
        Assert.IsFalse(TempExpectedLines.IsEmpty(), 'Prepared sales scenarios require explicit expected commission lines.');
        Prepare(Profile, ExpectedTestCompany, LocalSelection);
        SalesHeader.Validate("BET FN Agent No", InitialAgent.Code);
        SalesHeader.Modify(false);
        if ScenarioId = 'CP-042' then begin
            SalesHeader.SetHideValidationDialog(true);
            SalesHeader.Validate("Sell-to Customer No.", TargetCustomerNo);
            SalesHeader.Modify(false);
        end else begin
            LibrarySales.ReleaseSalesDocument(SalesHeader);
            case ScenarioId of
                'CP-043':
                    begin
                        LibrarySales.ReopenSalesDocument(SalesHeader);
                        SalesHeader.Validate("BET FN Agent No", TargetAgent.Code);
                        SalesHeader.Modify(false);
                    end;
                'CP-044':
                    begin
                        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
                        SalesLine.SetRange("Document No.", SalesHeader."No.");
                        if not SalesLine.FindFirst() then
                            CommissionErrorHelper.ThrowErrorRecordNotFound(SalesLine.TableCaption(), SalesLine.GetFilters());
                        SalesLine.Validate("BET FN Agent No", TargetAgent.Code);
                        SalesLine.Modify(false);
                    end;
                'CP-045':
                    begin
                        LibrarySales.ReopenSalesDocument(SalesHeader);
                        ApplySalesTargetCodes(SalesHeader, TempExpectedLines);
                    end;
            end;
        end;
        Complete(LocalSelection);
        VerifyDocumentExpectations(TempExpectedLines, Enum::GeneralCommissionType::Sale, SalesHeader."No.");
        TempExpectedLines.FindSet();
        repeat
            Assert.IsTrue(SalesLine.Get(SalesHeader."Document Type", SalesHeader."No.", TempExpectedLines."Source Document Line No."), 'Every expected sales source line must exist after the product action.');
            FindExpectedDocumentLine(ActualLine, TempExpectedLines);
            case ScenarioId of
                'CP-040':
                    begin
                        SalesLine.TestField("BET FN Agent No", SalesHeader."BET FN Agent No");
                        SalesTests.VerifyAgentAssignment(ActualLine, SalesLine, InitialAgent);
                        ActualLine.TestField(Amount, SalesLine.Amount);
                        ActualLine.TestField("Amount Including VAT", SalesLine."Amount Including VAT");
                        ActualLine.TestField("Discount Rate", SalesLine."Line Discount %");
                    end;
                'CP-043', 'CP-044':
                    SalesTests.VerifyAgentAssignment(ActualLine, SalesLine, TargetAgent);
                'CP-045':
                    SalesTests.VerifyCodeAssignment(ActualLine, SalesLine);
            end;
        until TempExpectedLines.Next() = 0;
    end;

    /// <summary>
    /// Runs CP-046/048/049 on prepared purchase records without overwriting customer arrangement.
    /// </summary>
    /// <param name="Profile">Explicit customer role selections.</param>
    /// <param name="ExpectedTestCompany">The authorized current company.</param>
    /// <param name="ScenarioId">The supported original scenario identifier.</param>
    /// <param name="PurchaseHeader">Prepared native purchase order.</param>
    /// <param name="Agent">Prepared initial agent, or CP-049's target line agent.</param>
    /// <param name="TargetVendorNo">Prepared pay-to vendor for CP-048.</param>
    /// <param name="TempExpectedLines">Independent mandatory source, calculation and state expectations for every result row.</param>
    /// <remarks>CP-049 deliberately releases without an initial header agent, then changes the first released line.</remarks>
    procedure VerifyPreparedPurchaseOrder(var Profile: Codeunit "Commission Contract Selection"; ExpectedTestCompany: Text; ScenarioId: Code[6]; var PurchaseHeader: Record "Purchase Header"; Agent: Record "BET FN Agent"; TargetVendorNo: Code[20]; var TempExpectedLines: Record DocumentCommissionLine temporary)
    var
        PurchaseLine: Record "Purchase Line";
        ActualLine: Record DocumentCommissionLine;
        PurchaseTests: Codeunit "Commission Purch Doc ITest";
        LibraryPurchase: Codeunit "Library - Purchase";
        LocalSelection: Codeunit "Commission Contract Selection";
    begin
        CheckCompany(ExpectedTestCompany);
        if not (ScenarioId in ['CP-046', 'CP-048', 'CP-049']) then
            Error(UnknownScenarioErr, ScenarioId);
        PurchaseHeader.TestField("Document Type", PurchaseHeader."Document Type"::Order);
        Assert.IsFalse(TempExpectedLines.IsEmpty(), 'Prepared purchase scenarios require explicit expected commission lines.');
        Prepare(Profile, ExpectedTestCompany, LocalSelection);
        if ScenarioId <> 'CP-049' then begin
            PurchaseHeader.Validate("BET FN Agent No", Agent.Code);
            PurchaseHeader.Modify(false);
        end;
        if ScenarioId = 'CP-048' then begin
            PurchaseHeader.SetHideValidationDialog(true);
            PurchaseHeader.Validate("Pay-to Vendor No.", TargetVendorNo);
            PurchaseHeader.Modify(false);
        end else begin
            LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
            if ScenarioId = 'CP-049' then begin
                PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
                PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
                if not PurchaseLine.FindFirst() then
                    CommissionErrorHelper.ThrowErrorRecordNotFound(PurchaseLine.TableCaption(), PurchaseLine.GetFilters());
                PurchaseLine.Validate("BET FN Agent No", Agent.Code);
                PurchaseLine.Modify(false);
            end;
        end;
        Complete(LocalSelection);
        VerifyDocumentExpectations(TempExpectedLines, Enum::GeneralCommissionType::Purchase, PurchaseHeader."No.");
        TempExpectedLines.FindSet();
        repeat
            Assert.IsTrue(PurchaseLine.Get(PurchaseHeader."Document Type", PurchaseHeader."No.", TempExpectedLines."Source Document Line No."), 'Every expected purchase source line must exist after the product action.');
            FindExpectedDocumentLine(ActualLine, TempExpectedLines);
            case ScenarioId of
                'CP-046':
                    begin
                        PurchaseLine.TestField("BET FN Agent No", PurchaseHeader."BET FN Agent No");
                        PurchaseTests.VerifyReleasedLine(ActualLine, PurchaseLine);
                    end;
                'CP-049':
                    PurchaseTests.VerifyAgentAssignment(ActualLine, PurchaseLine, Agent);
            end;
        until TempExpectedLines.Next() = 0;
    end;

    /// <summary>
    /// Runs one prepared LCY single-source sales posting scenario with independent entry and calculation oracles.
    /// </summary>
    /// <param name="Profile">Explicit customer role selections.</param>
    /// <param name="ExpectedTestCompany">The authorized current company.</param>
    /// <param name="ScenarioId">CP-054, CP-055, CP-057 or CP-058.</param>
    /// <param name="SalesHeader">Prepared real order or return order; prices, discounts, date and customer data are retained.</param>
    /// <param name="Agent">Prepared single agent, selected before the first commission-producing action.</param>
    /// <param name="PartQuantities">The two explicit physical/invoice quantities for CP-057; no fixture values are substituted.</param>
    /// <param name="TempPreparedCalculations">Separate native input lines numbered by stage, with real headers and customer context fields. They never contain the expected calculator outputs.</param>
    /// <param name="TempExpectedEntries">Rows numbered 1 or 1/2 by Entry No. for the posting stages. Source/line/agent, date, quantity, code, source/original rate, four amounts, currency, discount and manual fields are mandatory.</param>
    /// <param name="TempExpectedCalculations">Matching Line No. ordinals with existing calculation headers and independent rate, four bases, three commissions, flags and FX/date context. No expected result is written into actual calculations.</param>
    /// <returns>The last real posted invoice or credit memo number.</returns>
    procedure VerifyPreparedSalesPosting(var Profile: Codeunit "Commission Contract Selection"; ExpectedTestCompany: Text; ScenarioId: Code[6]; var SalesHeader: Record "Sales Header"; Agent: Record "BET FN Agent"; PartQuantities: array[2] of Decimal; var TempPreparedCalculations: Record CommissionCalculationLine temporary; var TempExpectedEntries: Record CommissionEntry temporary; var TempExpectedCalculations: Record CommissionCalculationLine temporary): Code[20]
    var
        TempActualEntries: Record CommissionEntry temporary;
        TempActualCalculations: Record CommissionCalculationLine temporary;
        EntryTests: Codeunit "Commission Entry Poster ITest";
        LocalSelection: Codeunit "Commission Contract Selection";
        SourceNo: Code[20];
    begin
        CheckCompany(ExpectedTestCompany);
        if not (ScenarioId in ['CP-054', 'CP-055', 'CP-057', 'CP-058']) then
            Error(UnknownScenarioErr, ScenarioId);
        if ScenarioId = 'CP-058' then
            SalesHeader.TestField("Document Type", SalesHeader."Document Type"::"Return Order")
        else
            SalesHeader.TestField("Document Type", SalesHeader."Document Type"::Order);
        SourceNo := SalesHeader."No.";
        Prepare(Profile, ExpectedTestCompany, LocalSelection);
        EntryTests.RunPreparedSalesPosting(ScenarioId, SalesHeader, Agent, PartQuantities, TempExpectedEntries, TempPreparedCalculations, TempActualEntries, TempActualCalculations);
        Complete(LocalSelection);
        EntryTests.VerifyPreparedPostingResults(TempExpectedEntries, TempExpectedCalculations, TempActualEntries, TempActualCalculations, SourceNo, Agent.Code);
        exit(TempActualEntries."Document No.");
    end;

    /// <summary>
    /// Runs one prepared LCY single-source purchase posting scenario without replacing vendor data or input amounts.
    /// </summary>
    /// <param name="Profile">Explicit customer role selections.</param>
    /// <param name="ExpectedTestCompany">The authorized current company.</param>
    /// <param name="ScenarioId">CP-061, CP-062, CP-064 or CP-065.</param>
    /// <param name="PurchaseHeader">Prepared real purchase order or return order.</param>
    /// <param name="Agent">Prepared single agent.</param>
    /// <param name="PartQuantities">The two explicit quantities for CP-064.</param>
    /// <param name="SecondVendorInvoiceNo">Prepared unique vendor invoice number for the invoice-only or second partial stage.</param>
    /// <param name="TempPreparedCalculations">Separate native input calculation lines, with customer context and existing headers, never expected output values.</param>
    /// <param name="TempExpectedEntries">One mandatory native entry oracle per invoice stage, numbered by Entry No. 1/2.</param>
    /// <param name="TempExpectedCalculations">Independent native calculation oracles and prepared header contexts, numbered by matching Line No.</param>
    /// <returns>The last real posted purchase invoice or credit memo number.</returns>
    procedure VerifyPreparedPurchasePosting(var Profile: Codeunit "Commission Contract Selection"; ExpectedTestCompany: Text; ScenarioId: Code[6]; var PurchaseHeader: Record "Purchase Header"; Agent: Record "BET FN Agent"; PartQuantities: array[2] of Decimal; SecondVendorInvoiceNo: Code[20]; var TempPreparedCalculations: Record CommissionCalculationLine temporary; var TempExpectedEntries: Record CommissionEntry temporary; var TempExpectedCalculations: Record CommissionCalculationLine temporary): Code[20]
    var
        TempActualEntries: Record CommissionEntry temporary;
        TempActualCalculations: Record CommissionCalculationLine temporary;
        EntryTests: Codeunit "Commission Entry Poster ITest";
        LocalSelection: Codeunit "Commission Contract Selection";
        SourceNo: Code[20];
    begin
        CheckCompany(ExpectedTestCompany);
        if not (ScenarioId in ['CP-061', 'CP-062', 'CP-064', 'CP-065']) then
            Error(UnknownScenarioErr, ScenarioId);
        if ScenarioId = 'CP-065' then
            PurchaseHeader.TestField("Document Type", PurchaseHeader."Document Type"::"Return Order")
        else
            PurchaseHeader.TestField("Document Type", PurchaseHeader."Document Type"::Order);
        SourceNo := PurchaseHeader."No.";
        Prepare(Profile, ExpectedTestCompany, LocalSelection);
        EntryTests.RunPreparedPurchasePosting(ScenarioId, PurchaseHeader, Agent, PartQuantities, SecondVendorInvoiceNo, TempExpectedEntries, TempPreparedCalculations, TempActualEntries, TempActualCalculations);
        Complete(LocalSelection);
        EntryTests.VerifyPreparedPostingResults(TempExpectedEntries, TempExpectedCalculations, TempActualEntries, TempActualCalculations, SourceNo, Agent.Code);
        exit(TempActualEntries."Document No.");
    end;

    /// <summary>
    /// Runs CP-059's real sales credit code transfer without claiming a calculation or settlement result.
    /// </summary>
    /// <param name="Profile">Explicit customer role selections.</param>
    /// <param name="ExpectedTestCompany">The authorized current company.</param>
    /// <param name="SalesHeader">Prepared native return order and customer fields.</param>
    /// <param name="Agent">Prepared source agent.</param>
    /// <param name="CommissionCode">Prepared existing successor commission code.</param>
    /// <returns>The real posted credit memo number.</returns>
    procedure VerifyPreparedSalesCreditCode(var Profile: Codeunit "Commission Contract Selection"; ExpectedTestCompany: Text; var SalesHeader: Record "Sales Header"; Agent: Record "BET FN Agent"; CommissionCode: Code[20]): Code[20]
    var
        SalesLine: Record "Sales Line";
        EntryTests: Codeunit "Commission Entry Poster ITest";
        LibrarySales: Codeunit "Library - Sales";
        LocalSelection: Codeunit "Commission Contract Selection";
        PostedNo: Code[20];
    begin
        CheckCompany(ExpectedTestCompany);
        SalesHeader.TestField("Document Type", SalesHeader."Document Type"::"Return Order");
        Prepare(Profile, ExpectedTestCompany, LocalSelection);
        SalesHeader.Validate("BET FN Agent No", Agent.Code);
        SalesHeader.Modify(false);
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        Assert.AreEqual(1, SalesLine.Count(), 'The credit code scenario requires one real source item line.');
        Assert.IsTrue(SalesLine.FindFirst(), 'The prepared credit item line must exist.');
        SalesLine.Validate("BET FN Agent No", Agent.Code);
        SalesLine.Validate("BETFN Commission Code", CommissionCode);
        SalesLine.Modify(false);
        PostedNo := LibrarySales.PostSalesDocument(SalesHeader, true, true);
        Complete(LocalSelection);
        EntryTests.VerifyCreditCodeResult(PostedNo, CommissionCode);
        exit(PostedNo);
    end;

    /// <summary>
    /// Runs CP-066's block/unblock and foreign-document protection on two real, nonempty invoices of the same agent.
    /// </summary>
    /// <param name="Profile">Explicit customer roles, including the selected sales document manager.</param>
    /// <param name="ExpectedTestCompany">The authorized current company.</param>
    /// <param name="TargetInvoice">Real target invoice, initially unblocked.</param>
    /// <param name="ForeignInvoice">Distinct real control invoice of the same agent, always unblocked.</param>
    /// <remarks>Each action restores roles before its mandatory fixed-state checks. No optional block expectations or synthetic entries.</remarks>
    procedure VerifyPreparedSalesInvoiceBlocking(var Profile: Codeunit "Commission Contract Selection"; ExpectedTestCompany: Text; var TargetInvoice: Record "Sales Invoice Header"; ForeignInvoice: Record "Sales Invoice Header")
    var
        Entry: Record CommissionEntry;
        ForeignEntry: Record CommissionEntry;
        EntryTests: Codeunit "Commission Entry Poster ITest";
        Resolver: Codeunit CommDocumentMgrResolver;
        LocalSelection: Codeunit "Commission Contract Selection";
        InvoiceRef: RecordRef;
        Step: Integer;
    begin
        CheckCompany(ExpectedTestCompany);
        Assert.AreNotEqual(TargetInvoice."No.", ForeignInvoice."No.", 'The target and foreign invoices must be distinct.');
        EntryTests.VerifyInvoiceBlockedState(TargetInvoice."No.", false);
        EntryTests.VerifyInvoiceBlockedState(ForeignInvoice."No.", false);
        Entry.SetRange("Document Type", Entry."Document Type"::"Sales Invoice");
        Entry.SetRange("Document No.", TargetInvoice."No.");
        Assert.IsTrue(Entry.FindFirst(), 'The real target entry must exist.');
        ForeignEntry.SetRange("Document Type", ForeignEntry."Document Type"::"Sales Invoice");
        ForeignEntry.SetRange("Document No.", ForeignInvoice."No.");
        Assert.IsTrue(ForeignEntry.FindFirst(), 'The real foreign entry must exist.');
        ForeignEntry.TestField("Agent No.", Entry."Agent No.");
        for Step := 1 to 2 do begin
            Prepare(Profile, ExpectedTestCompany, LocalSelection);
            Assert.IsTrue(TargetInvoice.Get(TargetInvoice."No."), 'The current target invoice must exist before each block action.');
            InvoiceRef.GetTable(TargetInvoice);
            Resolver.GetSalesDocumentMgr().SetDocumentCommissionBlocked(InvoiceRef, Step = 1);
            Complete(LocalSelection);
            EntryTests.VerifyInvoiceBlockedState(TargetInvoice."No.", Step = 1);
            EntryTests.VerifyInvoiceBlockedState(ForeignInvoice."No.", false);
        end;
    end;

    /// <summary>
    /// Posts the existing one/two prepared sales source lines in one/two shipment-only stages.
    /// </summary>
    /// <param name="Profile">Explicit customer roles active before agent validation and physical posting.</param>
    /// <param name="ExpectedTestCompany">The authorized current company.</param>
    /// <param name="SalesHeader">Prepared native source order with customer data.</param>
    /// <param name="Agent">Prepared main agent; native subagent assignments already exist.</param>
    /// <param name="PartQuantities">Positive quantities indexed by source line and physical stage, each 1..2.</param>
    /// <param name="StageCount">One or two existing physical posting stages.</param>
    /// <param name="ShipmentNos">The actual generated shipment identities for subsequent prepared invoice arrangement.</param>
    procedure ShipPreparedSalesSources(var Profile: Codeunit "Commission Contract Selection"; ExpectedTestCompany: Text; var SalesHeader: Record "Sales Header"; Agent: Record "BET FN Agent"; PartQuantities: array[2, 2] of Decimal; StageCount: Integer; var ShipmentNos: array[2] of Code[20])
    var
        EntryTests: Codeunit "Commission Entry Poster ITest";
        LocalSelection: Codeunit "Commission Contract Selection";
    begin
        Prepare(Profile, ExpectedTestCompany, LocalSelection);
        EntryTests.ShipPreparedSalesSources(SalesHeader, Agent, PartQuantities, StageCount, ShipmentNos);
        Complete(LocalSelection);
    end;

    /// <summary>
    /// Posts prepared purchase source lines in the existing one/two receipt-only stages, with mandatory zero-entry checks.
    /// </summary>
    /// <param name="Profile">Explicit customer roles.</param>
    /// <param name="ExpectedTestCompany">The authorized current company.</param>
    /// <param name="PurchaseHeader">Prepared source purchase order.</param>
    /// <param name="Agent">Prepared main agent with any required native subagent assignment.</param>
    /// <param name="PartQuantities">Positive quantities indexed by source and receipt stage, both 1..2.</param>
    /// <param name="StageCount">One or two physical receipt stages.</param>
    /// <param name="ReceiptNos">The real generated receipt identities.</param>
    procedure ReceivePreparedPurchaseSources(var Profile: Codeunit "Commission Contract Selection"; ExpectedTestCompany: Text; var PurchaseHeader: Record "Purchase Header"; Agent: Record "BET FN Agent"; PartQuantities: array[2, 2] of Decimal; StageCount: Integer; var ReceiptNos: array[2] of Code[20])
    var
        EntryTests: Codeunit "Commission Entry Poster ITest";
        LocalSelection: Codeunit "Commission Contract Selection";
    begin
        Prepare(Profile, ExpectedTestCompany, LocalSelection);
        EntryTests.ReceivePreparedPurchaseSources(PurchaseHeader, Agent, PartQuantities, StageCount, ReceiptNos);
        Complete(LocalSelection);
    end;

    /// <summary>
    /// Creates a technically compatible agent-free invoice before the customer sets invoice-specific fields.
    /// </summary>
    /// <param name="ExpectedTestCompany">The authorized current company.</param>
    /// <param name="SourceHeader">Prepared native source order, supplying date and amount context.</param>
    /// <param name="ShipmentNo">The first real shipment used for the existing Fashion compatibility copy.</param>
    /// <param name="InvoiceHeader">New invoice with a preceding blank line to exercise real target renumbering.</param>
    /// <remarks>Call only before customer invoice arrangement. The later retrieval API never calls this constructor again.</remarks>
    procedure CreateCompatibleSalesInvoice(ExpectedTestCompany: Text; SourceHeader: Record "Sales Header"; ShipmentNo: Code[20]; var InvoiceHeader: Record "Sales Header")
    var
        ShipmentHeader: Record "Sales Shipment Header";
        InvoiceLine: Record "Sales Line";
        LibrarySales: Codeunit "Library - Sales";
        GetShipmentFunctions: Codeunit "BET FN Sales Get Shpt Funcs";
    begin
        CheckCompany(ExpectedTestCompany);
        Assert.IsTrue(ShipmentHeader.Get(ShipmentNo), 'The real source shipment must exist before compatible invoice construction.');
        LibrarySales.CreateSalesHeader(InvoiceHeader, InvoiceHeader."Document Type"::Invoice, SourceHeader."Sell-to Customer No.");
        InvoiceHeader.SetHideValidationDialog(true);
        GetShipmentFunctions.FillSalesHeaderInvFieldsFromSaleShpHeader_FN(InvoiceHeader, ShipmentHeader);
        InvoiceHeader.Validate("Posting Date", SourceHeader."Posting Date");
        InvoiceHeader.Validate("Prices Including VAT", SourceHeader."Prices Including VAT");
        InvoiceHeader.Validate("Currency Code", SourceHeader."Currency Code");
        InvoiceHeader.Validate("BET FN Agent No", '');
        InvoiceHeader.Modify(true);
        LibrarySales.CreateSalesLine(InvoiceLine, InvoiceHeader, InvoiceLine.Type::" ", '', 0);
    end;

    /// <summary>
    /// Creates the native agent-free receipt-invoice target before customer-specific invoice arrangement.
    /// </summary>
    /// <param name="ExpectedTestCompany">The authorized current company.</param>
    /// <param name="SourceHeader">Prepared native purchase source order.</param>
    /// <param name="VendorInvoiceNo">The customer's explicit unique vendor invoice number.</param>
    /// <param name="InvoiceHeader">New target invoice with a preceding blank line.</param>
    procedure CreateCompatiblePurchaseInvoice(ExpectedTestCompany: Text; SourceHeader: Record "Purchase Header"; VendorInvoiceNo: Code[20]; var InvoiceHeader: Record "Purchase Header")
    var
        InvoiceLine: Record "Purchase Line";
        LibraryPurchase: Codeunit "Library - Purchase";
    begin
        CheckCompany(ExpectedTestCompany);
        LibraryPurchase.CreatePurchHeader(InvoiceHeader, InvoiceHeader."Document Type"::Invoice, SourceHeader."Buy-from Vendor No.");
        InvoiceHeader.SetHideValidationDialog(true);
        InvoiceHeader.Validate("Posting Date", SourceHeader."Posting Date");
        InvoiceHeader.Validate("Prices Including VAT", SourceHeader."Prices Including VAT");
        InvoiceHeader.Validate("Currency Code", SourceHeader."Currency Code");
        InvoiceHeader.Validate("BET FN Agent No", '');
        InvoiceHeader.Validate("Vendor Invoice No.", VendorInvoiceNo);
        InvoiceHeader.Modify(true);
        LibraryPurchase.CreatePurchaseLine(InvoiceLine, InvoiceHeader, InvoiceLine.Type::" ", '', 0);
    end;

    /// <summary>
    /// Runs CP-056/077/078's real retrieval and invoice-only posting against the prepared target invoice.
    /// </summary>
    /// <param name="Profile">Explicit customer role selections.</param>
    /// <param name="ExpectedTestCompany">The authorized current company.</param>
    /// <param name="ScenarioId">The existing single, combined or 2x2x2 sales case.</param>
    /// <param name="InvoiceHeader">Native target prepared after compatibility defaults; never reconstructed here.</param>
    /// <param name="OriginalOrderNo">The real original source identity, distinct from the commission invoice source.</param>
    /// <param name="ShipmentNos">Real physical source identities from the earlier shipment-only phase.</param>
    /// <param name="MainAgentNo">The independently prepared main-agent identity for mandatory Main flags.</param>
    /// <param name="TempPreparedCalculations">Separate native calculation input rows and customer fields, numbered by plan ordinal.</param>
    /// <param name="TempExpectedEntries">Independent source-entry oracles. Entry No. is source-major, then stage, then agent (main first); Document Line No. is the original source line. Only the generated target line identity is mapped locally.</param>
    /// <param name="TempExpectedCalculations">Independent calculation oracles numbered by matching Line No.; all expected monetary and state fields are mandatory.</param>
    /// <returns>The real posted combined sales invoice number.</returns>
    procedure VerifyPreparedSalesRetrieval(var Profile: Codeunit "Commission Contract Selection"; ExpectedTestCompany: Text; ScenarioId: Code[6]; var InvoiceHeader: Record "Sales Header"; OriginalOrderNo: Code[20]; ShipmentNos: array[2] of Code[20]; MainAgentNo: Code[20]; var TempPreparedCalculations: Record CommissionCalculationLine temporary; var TempExpectedEntries: Record CommissionEntry temporary; var TempExpectedCalculations: Record CommissionCalculationLine temporary): Code[20]
    var
        TempMappedExpectations: Record CommissionEntry temporary;
        TempActualEntries: Record CommissionEntry temporary;
        TempActualCalculations: Record CommissionCalculationLine temporary;
        EntryTests: Codeunit "Commission Entry Poster ITest";
        LocalSelection: Codeunit "Commission Contract Selection";
        CommissionSourceNo: Code[20];
        PostedNo: Code[20];
    begin
        CheckCompany(ExpectedTestCompany);
        if not (ScenarioId in ['CP-056', 'CP-077', 'CP-078']) then
            Error(UnknownScenarioErr, ScenarioId);
        CommissionSourceNo := InvoiceHeader."No.";
        Prepare(Profile, ExpectedTestCompany, LocalSelection);
        PostedNo := EntryTests.RunPreparedSalesRetrieval(ScenarioId, InvoiceHeader, OriginalOrderNo, ShipmentNos, TempPreparedCalculations, TempExpectedEntries, TempMappedExpectations, TempActualEntries, TempActualCalculations);
        Complete(LocalSelection);
        EntryTests.VerifyPreparedPostingResults(TempMappedExpectations, TempExpectedCalculations, TempActualEntries, TempActualCalculations, CommissionSourceNo, MainAgentNo);
        exit(PostedNo);
    end;

    /// <summary>
    /// Runs CP-063/079/080's existing receipt retrieval and invoice-only posting without any synthetic result insertion.
    /// </summary>
    /// <param name="Profile">Explicit customer role selections.</param>
    /// <param name="ExpectedTestCompany">The authorized current company.</param>
    /// <param name="ScenarioId">The existing single, combined or 2x2x2 purchase case.</param>
    /// <param name="InvoiceHeader">The prepared native target invoice, not recreated here.</param>
    /// <param name="OriginalOrderNo">The original source order identity.</param>
    /// <param name="ReceiptNos">The real earlier physical receipt identities.</param>
    /// <param name="MainAgentNo">Prepared main-agent identity, not a calculated result.</param>
    /// <param name="TempPreparedCalculations">Native input contexts and customer fields, separate from output oracles.</param>
    /// <param name="TempExpectedEntries">Mandatory source-major/stage/agent entry oracles; Document Line No. identifies the original source.</param>
    /// <param name="TempExpectedCalculations">Independent required rate, base, commission, flag and context expectations.</param>
    /// <returns>The real posted combined purchase invoice number.</returns>
    procedure VerifyPreparedPurchaseRetrieval(var Profile: Codeunit "Commission Contract Selection"; ExpectedTestCompany: Text; ScenarioId: Code[6]; var InvoiceHeader: Record "Purchase Header"; OriginalOrderNo: Code[20]; ReceiptNos: array[2] of Code[20]; MainAgentNo: Code[20]; var TempPreparedCalculations: Record CommissionCalculationLine temporary; var TempExpectedEntries: Record CommissionEntry temporary; var TempExpectedCalculations: Record CommissionCalculationLine temporary): Code[20]
    var
        TempMappedExpectations: Record CommissionEntry temporary;
        TempActualEntries: Record CommissionEntry temporary;
        TempActualCalculations: Record CommissionCalculationLine temporary;
        EntryTests: Codeunit "Commission Entry Poster ITest";
        LocalSelection: Codeunit "Commission Contract Selection";
        CommissionSourceNo: Code[20];
        PostedNo: Code[20];
    begin
        CheckCompany(ExpectedTestCompany);
        if not (ScenarioId in ['CP-063', 'CP-079', 'CP-080']) then
            Error(UnknownScenarioErr, ScenarioId);
        CommissionSourceNo := InvoiceHeader."No.";
        Prepare(Profile, ExpectedTestCompany, LocalSelection);
        PostedNo := EntryTests.RunPreparedPurchaseRetrieval(ScenarioId, InvoiceHeader, OriginalOrderNo, ReceiptNos, TempPreparedCalculations, TempExpectedEntries, TempMappedExpectations, TempActualEntries, TempActualCalculations);
        Complete(LocalSelection);
        EntryTests.VerifyPreparedPostingResults(TempMappedExpectations, TempExpectedCalculations, TempActualEntries, TempActualCalculations, CommissionSourceNo, MainAgentNo);
        exit(PostedNo);
    end;

    /// <summary>
    /// Runs CP-067's direct sales archive contract with the caller's concrete native archive header.
    /// </summary>
    /// <param name="Profile">Explicit customer line-manager roles.</param>
    /// <param name="ExpectedTestCompany">The authorized current company.</param>
    /// <param name="SalesHeader">Prepared persisted source header and customer fields.</param>
    /// <param name="SalesLine">Prepared real source line, refreshed after the scoped agent action.</param>
    /// <param name="Agent">Prepared source agent.</param>
    /// <param name="ArchiveHeader">Native archive input, optionally persisted by the customer before this call; never recreated here.</param>
    /// <param name="TempExpectedArchive">Independent mandatory source/agent/version/occurrence and code/rate/main/manual expectations for all archive rows.</param>
    /// <remarks>No ArchiveManagement pre-run or generated archive-result insertion. Original sales source records must remain.</remarks>
    procedure VerifyPreparedSalesArchive(var Profile: Codeunit "Commission Contract Selection"; ExpectedTestCompany: Text; var SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; Agent: Record "BET FN Agent"; ArchiveHeader: Record "Sales Header Archive"; var TempExpectedArchive: Record DocumentCommissionLnArch temporary)
    var
        SourceAssignment: Record DocumentCommissionLine;
        SalesTests: Codeunit "Comm Sales Line Mgr ITest";
        LocalSelection: Codeunit "Commission Contract Selection";
    begin
        ArchiveHeader.TestField("No.", SalesHeader."No.");
        ArchiveHeader.TestField("Document Type", SalesHeader."Document Type");
        Prepare(Profile, ExpectedTestCompany, LocalSelection);
        AssignPreparedSalesAgent(SalesHeader, SalesLine, Agent);
        SalesTests.ArchivePreparedLine(SalesHeader, SalesLine, ArchiveHeader);
        Complete(LocalSelection);
        VerifyArchiveExpectations(TempExpectedArchive, Enum::GeneralCommissionType::Sale, SalesHeader."No.", ArchiveHeader."Version No.", ArchiveHeader."Doc. No. Occurrence");
        SourceAssignment.SetRange(Type, SourceAssignment.Type::Sale);
        SourceAssignment.SetRange("Source Document Type", SalesHeader."Document Type");
        SourceAssignment.SetRange("Source Document No.", SalesHeader."No.");
        SourceAssignment.SetRange("Source Document Line No.", SalesLine."Line No.");
        Assert.RecordIsNotEmpty(SourceAssignment);
    end;

    /// <summary>
    /// Runs CP-071's direct purchase archive contract on prepared native source and archive inputs.
    /// </summary>
    /// <param name="Profile">Explicit customer roles.</param>
    /// <param name="ExpectedTestCompany">The authorized current company.</param>
    /// <param name="PurchaseHeader">Prepared native source header.</param>
    /// <param name="PurchaseLine">Prepared real source line.</param>
    /// <param name="Agent">Prepared source agent.</param>
    /// <param name="ArchiveHeader">Concrete native archive header, optionally persisted by the customer.</param>
    /// <param name="TempExpectedArchive">Independent obligatory archive source, version, occurrence, agent and copied-value oracles.</param>
    /// <remarks>This is a direct interface contract, not a complete standard ArchiveManagement command test.</remarks>
    procedure VerifyPreparedPurchaseArchive(var Profile: Codeunit "Commission Contract Selection"; ExpectedTestCompany: Text; var PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line"; Agent: Record "BET FN Agent"; ArchiveHeader: Record "Purchase Header Archive"; var TempExpectedArchive: Record DocumentCommissionLnArch temporary)
    var
        PurchaseTests: Codeunit "Comm Purch Line Mgr ITest";
        LocalSelection: Codeunit "Commission Contract Selection";
    begin
        ArchiveHeader.TestField("No.", PurchaseHeader."No.");
        ArchiveHeader.TestField("Document Type", PurchaseHeader."Document Type");
        Prepare(Profile, ExpectedTestCompany, LocalSelection);
        AssignPreparedPurchaseAgent(PurchaseHeader, PurchaseLine, Agent);
        PurchaseTests.ArchivePreparedLine(PurchaseHeader, PurchaseLine, ArchiveHeader);
        Complete(LocalSelection);
        VerifyArchiveExpectations(TempExpectedArchive, Enum::GeneralCommissionType::Purchase, PurchaseHeader."No.", ArchiveHeader."Version No.", ArchiveHeader."Doc. No. Occurrence");
    end;

    /// <summary>
    /// Runs CP-068/069/070's direct sales open-copy, posted-copy or buffer-rewrite contract on prepared native records.
    /// </summary>
    /// <param name="Profile">Explicit customer role selections.</param>
    /// <param name="ExpectedTestCompany">The authorized current company.</param>
    /// <param name="ScenarioId">CP-068, CP-069 or CP-070, not a standard Copy Document UI command.</param>
    /// <param name="SourceHeader">Prepared open source header for CP-068/070; unused for posted copy.</param>
    /// <param name="SourceLine">Prepared open source line, with customer fields preserved through native copying.</param>
    /// <param name="TargetLine">Prepared open-copy target, or the real newly inserted CP-070 line returned to the caller.</param>
    /// <param name="Agent">Prepared source agent for the open-source cases.</param>
    /// <param name="PostedNo">Real posted invoice identity for CP-069; no posted result is manufactured.</param>
    /// <param name="PostedLineNo">Real posted source line for CP-069.</param>
    /// <param name="NewLineNo">Explicit unused target line number for CP-070.</param>
    /// <param name="TempExpectedLines">Independent mandatory result keys, agent/source/original values, calculated fields and state.</param>
    /// <remarks>CP-070 clears its business buffer on success and through ResetAfterError after a caught failure.</remarks>
    procedure VerifyPreparedSalesLineContract(var Profile: Codeunit "Commission Contract Selection"; ExpectedTestCompany: Text; ScenarioId: Code[6]; var SourceHeader: Record "Sales Header"; var SourceLine: Record "Sales Line"; var TargetLine: Record "Sales Line"; Agent: Record "BET FN Agent"; PostedNo: Code[20]; PostedLineNo: Integer; NewLineNo: Integer; var TempExpectedLines: Record DocumentCommissionLine temporary)
    var
        PostedAssignment: Record PostedDocCommissionLine;
        SalesTests: Codeunit "Comm Sales Line Mgr ITest";
        Buffer: Codeunit DocCommissionLineBuffer;
        LocalSelection: Codeunit "Commission Contract Selection";
    begin
        CheckCompany(ExpectedTestCompany);
        if not (ScenarioId in ['CP-068', 'CP-069', 'CP-070']) then
            Error(UnknownScenarioErr, ScenarioId);
        Prepare(Profile, ExpectedTestCompany, LocalSelection);
        if ScenarioId <> 'CP-069' then
            AssignPreparedSalesAgent(SourceHeader, SourceLine, Agent);
        case ScenarioId of
            'CP-068':
                SalesTests.CopyPreparedOpenLine(SourceLine, TargetLine);
            'CP-069':
                begin
                    PostedAssignment.SetRange(Type, PostedAssignment.Type::Sale);
                    PostedAssignment.SetRange("Posted Document No.", PostedNo);
                    PostedAssignment.SetRange("Posted Document Line No.", PostedLineNo);
                    Assert.RecordIsNotEmpty(PostedAssignment);
                    SalesTests.CopyPreparedPostedLine(PostedNo, PostedLineNo, TargetLine);
                end;
            'CP-070':
                begin
                    BufferRecoveryPending := true;
                    SalesTests.RewritePreparedLine(SourceLine, NewLineNo, TargetLine);
                    Buffer.ClearBuffer();
                    BufferRecoveryPending := false;
                end;
        end;
        Complete(LocalSelection);
        VerifyDocumentExpectations(TempExpectedLines, Enum::GeneralCommissionType::Sale, TargetLine."Document No.");
    end;

    /// <summary>
    /// Runs CP-072/073/074's direct purchase copy or CreateLinesFromModify contract on native prepared records.
    /// </summary>
    /// <param name="Profile">Explicit customer roles.</param>
    /// <param name="ExpectedTestCompany">The authorized current company.</param>
    /// <param name="ScenarioId">CP-072, CP-073 or CP-074; no purchase Modify subscriber is added or claimed.</param>
    /// <param name="SourceHeader">Prepared open source header for CP-072.</param>
    /// <param name="SourceLine">Prepared open source line for CP-072.</param>
    /// <param name="TargetLine">Prepared target; CP-074 directly assigns its agent without prior Validate and preserves the empty-before precondition.</param>
    /// <param name="Agent">Prepared source/target agent.</param>
    /// <param name="PostedNo">Real posted invoice identity for CP-073.</param>
    /// <param name="PostedLineNo">Real posted line identity for CP-073.</param>
    /// <param name="TempExpectedLines">Independent mandatory native source and result expectations.</param>
    procedure VerifyPreparedPurchaseLineContract(var Profile: Codeunit "Commission Contract Selection"; ExpectedTestCompany: Text; ScenarioId: Code[6]; var SourceHeader: Record "Purchase Header"; var SourceLine: Record "Purchase Line"; var TargetLine: Record "Purchase Line"; Agent: Record "BET FN Agent"; PostedNo: Code[20]; PostedLineNo: Integer; var TempExpectedLines: Record DocumentCommissionLine temporary)
    var
        PostedAssignment: Record PostedDocCommissionLine;
        ExistingLine: Record DocumentCommissionLine;
        PurchaseTests: Codeunit "Comm Purch Line Mgr ITest";
        LocalSelection: Codeunit "Commission Contract Selection";
    begin
        CheckCompany(ExpectedTestCompany);
        if not (ScenarioId in ['CP-072', 'CP-073', 'CP-074']) then
            Error(UnknownScenarioErr, ScenarioId);
        Prepare(Profile, ExpectedTestCompany, LocalSelection);
        case ScenarioId of
            'CP-072':
                begin
                    AssignPreparedPurchaseAgent(SourceHeader, SourceLine, Agent);
                    PurchaseTests.CopyPreparedOpenLine(SourceLine, TargetLine);
                end;
            'CP-073':
                begin
                    PostedAssignment.SetRange(Type, PostedAssignment.Type::Purchase);
                    PostedAssignment.SetRange("Posted Document No.", PostedNo);
                    PostedAssignment.SetRange("Posted Document Line No.", PostedLineNo);
                    Assert.RecordIsNotEmpty(PostedAssignment);
                    PurchaseTests.CopyPreparedPostedLine(PostedNo, PostedLineNo, TargetLine);
                end;
            'CP-074':
                begin
                    ExistingLine.SetRange(Type, ExistingLine.Type::Purchase);
                    ExistingLine.SetRange("Source Document Type", TargetLine."Document Type");
                    ExistingLine.SetRange("Source Document No.", TargetLine."Document No.");
                    ExistingLine.SetRange("Source Document Line No.", TargetLine."Line No.");
                    Assert.RecordIsEmpty(ExistingLine);
#pragma warning disable PC0037
                    TargetLine."BET FN Agent No" := Agent.Code;
#pragma warning restore PC0037
                    TargetLine.Modify(false);
                    PurchaseTests.CreatePreparedLinesFromModify(TargetLine);
                end;
        end;
        Complete(LocalSelection);
        VerifyDocumentExpectations(TempExpectedLines, Enum::GeneralCommissionType::Purchase, TargetLine."Document No.");
    end;

    /// <summary>
    /// Runs CP-075/076's existing narrow report/payment smoke on a prepared header, agent and real entries.
    /// </summary>
    /// <param name="Profile">Explicit customer calculator/document-manager selections.</param>
    /// <param name="ExpectedTestCompany">The authorized current company.</param>
    /// <param name="ScenarioId">CP-075 for report plus explicit sales TestPayments; CP-076 for report/structure only.</param>
    /// <param name="CalculationHeader">Existing native header with the caller's agent, period, currency and other customer context.</param>
    /// <param name="ExpectedAgentNo">Independent prepared agent identity, not a calculator result.</param>
    /// <remarks>No header factory, commit, full payment-state oracle or CreateDocument claim. Personal accounting retains the real product's fixed manager branch.</remarks>
    procedure VerifyPreparedSettlementSmoke(var Profile: Codeunit "Commission Contract Selection"; ExpectedTestCompany: Text; ScenarioId: Code[6]; var CalculationHeader: Record CommissionCalculationHeader; ExpectedAgentNo: Code[20])
    var
        SettlementTests: Codeunit "Commission Settlement ITest";
        LocalSelection: Codeunit "Commission Contract Selection";
    begin
        CheckCompany(ExpectedTestCompany);
        if not (ScenarioId in ['CP-075', 'CP-076']) then
            Error(UnknownScenarioErr, ScenarioId);
        CalculationHeader.TestField("No.");
        CalculationHeader.TestField("Agent No.", ExpectedAgentNo);
        Prepare(Profile, ExpectedTestCompany, LocalSelection);
        SettlementTests.RunPreparedReport(CalculationHeader);
        if ScenarioId = 'CP-075' then
            SettlementTests.RunPreparedTestPayments(CalculationHeader);
        Complete(LocalSelection);
        if not CalculationHeader.Get(CalculationHeader."No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CalculationHeader.TableCaption(), CalculationHeader."No.");
        if ScenarioId = 'CP-076' then
            SettlementTests.VerifyPreparedReportStructure(CalculationHeader, ExpectedAgentNo);
    end;

    /// <summary>
    /// Restores the saved role fields and clears the resolver after a caller catches a business error.
    /// </summary>
    /// <param name="ExpectedTestCompany">The explicitly authorized current test company.</param>
    /// <remarks>
    /// After ASSERTERROR in scenario execution, call this on the same API instance before uncontrolled product access.
    /// Result mismatches occur after cleanup, but a committing workflow can roll that cleanup back when its error is caught.
    /// The latest completed snapshot remains available for explicit recovery. A normal next call preserves the caller's new setup.
    /// This method does not commit or restore unrelated fields.
    /// </remarks>
    procedure ResetAfterError(ExpectedTestCompany: Text)
    var
        CommissionSetupCache: Codeunit CommissionSetupCache;
        Buffer: Codeunit DocCommissionLineBuffer;
    begin
        CheckCompany(ExpectedTestCompany);
        CommissionSetupCache.InvalidateCache();
        if BufferRecoveryPending then begin
            Buffer.ClearBuffer();
            BufferRecoveryPending := false;
        end;
        if not (RecoveryPending or CompletedRecoveryAvailable) then
            exit;
        TestProfile.AssertUnbound();
        TestProfile.RestoreRoles(TempPreviousSetup);
        RecoveryPending := false;
        CompletedRecoveryAvailable := false;
        Clear(TempPreviousSetup);
    end;

    internal procedure ConfigureExternalProfile(var ExpectedSetup: Record CommissionSetup temporary; var SelectionCount: Integer)
    begin
        OnConfigureTestProfile(ExpectedSetup, SelectionCount);
    end;

    /// <summary>
    /// Selects customer roles for original contract tests that have no explicitly bound local profile.
    /// </summary>
    /// <param name="ExpectedSetup">Temporary selection initialized with all seven standard roles and Interface mode.</param>
    /// <param name="SelectionCount">Increment once when providing a profile; multiple providers are rejected.</param>
    /// <remarks>Does not run for explicit API profiles or ApplyStandard. Change roles, not test expectations.</remarks>
    [IntegrationEvent(false, false)]
    local procedure OnConfigureTestProfile(var ExpectedSetup: Record CommissionSetup temporary; var SelectionCount: Integer)
    begin
    end;

    local procedure Prepare(var Profile: Codeunit "Commission Contract Selection"; ExpectedTestCompany: Text; var LocalSelection: Codeunit "Commission Contract Selection")
    var
        CommissionSetup: Record CommissionSetup;
        CommissionSetupCache: Codeunit CommissionSetupCache;
    begin
        CheckCompany(ExpectedTestCompany);
        CommissionSetupCache.InvalidateCache();
        Profile.CopyTo(LocalSelection);
        TestProfile.AssertUnbound();
        if RecoveryPending or BufferRecoveryPending then
            ResetAfterError(ExpectedTestCompany);
        CompletedRecoveryAvailable := false;
        Clear(TempPreviousSetup);
        CalculatorTestLib.CheckLcySetup();
        CommissionSetup.SetLoadFields("Calculator Type", "Sales Line Mgr Type", "Purchase Line Mgr Type", "Sales Entry Poster Type", "Purchase Entry Poster Type", "Sales Document Mgr Type", "Purchase Document Mgr Type", "Line Mgr Ext. Mode");
        if not CommissionSetup.Get() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionSetup.TableCaption(), '');
        TempPreviousSetup := CommissionSetup;
        TestProfile.CheckRoles(TempPreviousSetup);
        RecoveryPending := true;
        BindSubscription(LocalSelection);
        TestProfile.Apply();
        LocalSelection.AssertApplied();
    end;

    local procedure AssignPreparedSalesAgent(var SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; Agent: Record "BET FN Agent")
    begin
        SalesHeader.Validate("BET FN Agent No", Agent.Code);
        SalesHeader.Modify(false);
        Assert.IsTrue(SalesLine.Get(SalesLine."Document Type", SalesLine."Document No.", SalesLine."Line No."), 'The prepared source sales line must remain after agent validation.');
    end;

    local procedure AssignPreparedPurchaseAgent(var PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line"; Agent: Record "BET FN Agent")
    begin
        PurchaseHeader.Validate("BET FN Agent No", Agent.Code);
        PurchaseHeader.Modify(false);
        Assert.IsTrue(PurchaseLine.Get(PurchaseLine."Document Type", PurchaseLine."Document No.", PurchaseLine."Line No."), 'The prepared source purchase line must remain after agent validation.');
        PurchaseLine.Validate("BET FN Agent No", Agent.Code);
        PurchaseLine.Modify(false);
    end;

    local procedure VerifyArchiveExpectations(var TempExpectedArchive: Record DocumentCommissionLnArch temporary; CommissionType: Enum GeneralCommissionType; SourceNo: Code[20]; VersionNo: Integer; Occurrence: Integer)
    var
        ActualArchive: Record DocumentCommissionLnArch;
    begin
        TempExpectedArchive.Reset();
        Assert.IsTrue(TempExpectedArchive.FindSet(), 'A direct archive contract requires independent nonempty expectations.');
        ActualArchive.SetRange(Type, CommissionType);
        ActualArchive.SetRange("Source Document Type", TempExpectedArchive."Source Document Type");
        ActualArchive.SetRange("Source Document No.", SourceNo);
        ActualArchive.SetRange("Version No.", VersionNo);
        ActualArchive.SetRange("Doc. No. Occurrence", Occurrence);
        Assert.AreEqual(TempExpectedArchive.Count(), ActualArchive.Count(), 'The real archive must contain exactly the expected source/agent rows.');
        repeat
            TempExpectedArchive.TestField(Type, CommissionType);
            TempExpectedArchive.TestField("Source Document No.", SourceNo);
            TempExpectedArchive.TestField("Version No.", VersionNo);
            TempExpectedArchive.TestField("Doc. No. Occurrence", Occurrence);
            ActualArchive.SetRange("Source Document Line No.", TempExpectedArchive."Source Document Line No.");
            ActualArchive.SetRange("Agent No.", TempExpectedArchive."Agent No.");
            Assert.AreEqual(1, ActualArchive.Count(), 'Each expected archive source/agent identity must exist exactly once.');
            Assert.IsTrue(ActualArchive.FindFirst(), 'The real commission archive result must exist.');
            ActualArchive.TestField("Commission Code 20", TempExpectedArchive."Commission Code 20");
            ActualArchive.TestField("Commission Rate", TempExpectedArchive."Commission Rate");
            ActualArchive.TestField("Original Commission Code 20", TempExpectedArchive."Original Commission Code 20");
            ActualArchive.TestField("Original Commission Rate", TempExpectedArchive."Original Commission Rate");
            ActualArchive.TestField("Main Agent", TempExpectedArchive."Main Agent");
            ActualArchive.TestField("Manual Commission", TempExpectedArchive."Manual Commission");
        until TempExpectedArchive.Next() = 0;
    end;

    local procedure ApplySalesTargetCodes(SalesHeader: Record "Sales Header"; var TempExpectedLines: Record DocumentCommissionLine temporary)
    var
        SalesLine: Record "Sales Line";
    begin
        TempExpectedLines.FindSet();
        repeat
            TempExpectedLines.TestField("Source Document No.", SalesHeader."No.");
            if not SalesLine.Get(SalesHeader."Document Type", SalesHeader."No.", TempExpectedLines."Source Document Line No.") then
                CommissionErrorHelper.ThrowErrorRecordNotFound(SalesLine.TableCaption(), Format(TempExpectedLines."Source Document Line No."));
            SalesLine.Validate("BETFN Commission Code", TempExpectedLines."Commission Code 20");
            SalesLine.Modify(true);
        until TempExpectedLines.Next() = 0;
    end;

    local procedure FindExpectedDocumentLine(var ActualLine: Record DocumentCommissionLine; ExpectedLine: Record DocumentCommissionLine)
    begin
        ActualLine.Reset();
        ActualLine.SetRange(Type, ExpectedLine.Type);
        ActualLine.SetRange("Source Document Type", ExpectedLine."Source Document Type");
        ActualLine.SetRange("Source Document No.", ExpectedLine."Source Document No.");
        ActualLine.SetRange("Source Document Line No.", ExpectedLine."Source Document Line No.");
        ActualLine.SetRange("Agent No.", ExpectedLine."Agent No.");
        Assert.AreEqual(1, ActualLine.Count(), 'Each expected source/agent combination must have exactly one commission line.');
        if not ActualLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(ActualLine.TableCaption(), ActualLine.GetFilters());
    end;

    local procedure VerifyDocumentExpectations(var TempExpectedLines: Record DocumentCommissionLine temporary; CommissionType: Enum GeneralCommissionType; DocumentNo: Code[20])
    var
        ActualLine: Record DocumentCommissionLine;
    begin
        TempExpectedLines.Reset();
        Assert.IsTrue(TempExpectedLines.FindFirst(), 'Prepared scenarios require at least one independent expected line.');
        ActualLine.SetRange(Type, CommissionType);
        ActualLine.SetRange("Source Document Type", TempExpectedLines."Source Document Type");
        ActualLine.SetRange("Source Document No.", DocumentNo);
        Assert.AreEqual(TempExpectedLines.Count(), ActualLine.Count(), 'The prepared scenario must produce exactly the expected commission lines, including all agents.');
        TempExpectedLines.FindSet();
        repeat
            TempExpectedLines.TestField(Type, CommissionType);
            TempExpectedLines.TestField("Source Document No.", DocumentNo);
            FindExpectedDocumentLine(ActualLine, TempExpectedLines);
            ActualLine.TestField("Commission Code 20", TempExpectedLines."Commission Code 20");
            ActualLine.TestField("Commission Rate", TempExpectedLines."Commission Rate");
            ActualLine.TestField("Original Commission Code 20", TempExpectedLines."Original Commission Code 20");
            ActualLine.TestField("Original Commission Rate", TempExpectedLines."Original Commission Rate");
            ActualLine.TestField("Main Agent", TempExpectedLines."Main Agent");
            ActualLine.TestField("Manual Commission", TempExpectedLines."Manual Commission");
            ActualLine.TestField(Amount, TempExpectedLines.Amount);
            ActualLine.TestField("Amount Including VAT", TempExpectedLines."Amount Including VAT");
            ActualLine.TestField("Discount Rate", TempExpectedLines."Discount Rate");
            ActualLine.TestField("Discount Amount", TempExpectedLines."Discount Amount");
            ActualLine.TestField("Calculated Commission Rate", TempExpectedLines."Calculated Commission Rate");
            ActualLine.TestField("Base Amount", TempExpectedLines."Base Amount");
            ActualLine.TestField("Commission Amount", TempExpectedLines."Commission Amount");
            ActualLine.TestField("Currency Code", TempExpectedLines."Currency Code");
            ActualLine.TestField("Posting Date", TempExpectedLines."Posting Date");
            ActualLine.TestField(Status, TempExpectedLines.Status);
        until TempExpectedLines.Next() = 0;
    end;

    local procedure Complete(var LocalSelection: Codeunit "Commission Contract Selection")
    begin
        UnbindSubscription(LocalSelection);
        TestProfile.RestoreRoles(TempPreviousSetup);
        RecoveryPending := false;
        CompletedRecoveryAvailable := true;
    end;

    local procedure CheckCompany(ExpectedTestCompany: Text)
    begin
        if ExpectedTestCompany = '' then
            Error(MissingCompanyErr);
        if ExpectedTestCompany <> CompanyName() then
            Error(WrongCompanyErr, ExpectedTestCompany, CompanyName());
    end;
}