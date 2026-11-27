namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using Microsoft.Inventory.Location;
using Microsoft.Sales.Document;
using Microsoft.Sales.Archive;
using Microsoft.Sales.History;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission.Ledger;

#pragma warning disable AL0432

// [FEATURE] [Commission] [Sales Line Mgr] [Integration]
codeunit 91033 "Comm Sales Line Mgr ITest"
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
        SalesScenario: Codeunit "SalesScenario";
        CommissionScenario: Codeunit "Commission Scenario";
        IsInitialized: Boolean;

    /// <summary>
    /// Updating an empty sales-header selection finishes without an error or creating commission lines.
    /// </summary>
    [Test]
    procedure UpdateEmptySalesSelectionCreatesNoCommissionLines()
    var
        SalesHeader: Record "Sales Header";
        DocumentCommissionLine: Record DocumentCommissionLine;
        SalesHeaderFunctions: Codeunit CommSalesHeaderFunctions;
        CommissionLineCountBefore: Integer;
    begin
        SalesHeader.SetRange(SystemId, CreateGuid());
        Assert.RecordIsEmpty(SalesHeader);
        CommissionLineCountBefore := DocumentCommissionLine.Count();

        SalesHeaderFunctions.UpdateCommissionFromSalesOrderList(SalesHeader, false);

        Assert.AreEqual(CommissionLineCountBefore, DocumentCommissionLine.Count(), 'An empty sales-header selection must not create commission lines.');
    end;

    // -------------------------------------------------------------------------
    // S1 — Archive flow
    // -------------------------------------------------------------------------
    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure ArchiveSalesCommissionLinesFlowsToArchive()
    var
        BETFNAgent: Record "BET FN Agent";
        DocCommissionLine: Record DocumentCommissionLine;
        DocCommissionLineArchiv: Record DocumentCommissionLnArch;
        SalesHeader: Record "Sales Header";
        SalesHeaderArchive: Record "Sales Header Archive";
        SalesLine: Record "Sales Line";
    begin
        // [FEATURE] [Commission] [Sales Line Mgr]
        // [SCENARIO] S1: Archive for line copies commission lines to archive table

        InitializeContract();

        // [GIVEN] Sales order with agent and commission lines
        CommissionScenario.CreateAgent(BETFNAgent);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, GetDefaultLocationCode(), false, '');
        SalesHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        SalesHeader.Modify(false);

        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if not SalesLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(SalesLine.TableCaption(), SalesLine.GetFilters());

        DocCommissionLine.SetRange("Source Document Type", SalesHeader."Document Type");
        DocCommissionLine.SetRange("Source Document No.", SalesHeader."No.");
        Assert.RecordIsNotEmpty(DocCommissionLine);

        // [GIVEN] A fake SalesHeaderArchive (minimal fields needed by ArchiveForLine)
        SalesHeaderArchive.Init();
#pragma warning disable PC0037 // In-memory archive key only; the archive header is never inserted.
        SalesHeaderArchive."Document Type" := SalesHeader."Document Type";
        SalesHeaderArchive."No." := SalesHeader."No.";
        SalesHeaderArchive."Version No." := 1;
        SalesHeaderArchive."Doc. No. Occurrence" := SalesHeader."Doc. No. Occurrence";
#pragma warning restore PC0037

        // [WHEN] Archive commission lines for the sales line
        ArchivePreparedLine(SalesHeader, SalesLine, SalesHeaderArchive);

        // [THEN] Archive table contains the commission lines
        DocCommissionLineArchiv.SetRange(Type, DocCommissionLineArchiv.Type::Sale);
        DocCommissionLineArchiv.SetRange("Source Document Type", SalesHeader."Document Type");
        DocCommissionLineArchiv.SetRange("Source Document No.", SalesHeader."No.");
        DocCommissionLineArchiv.SetRange("Source Document Line No.", SalesLine."Line No.");
        DocCommissionLineArchiv.SetRange("Version No.", 1);
        Assert.RecordIsNotEmpty(DocCommissionLineArchiv);

        // [THEN] Original commission lines still exist (archive does not delete)
        DocCommissionLine.Reset();
        DocCommissionLine.SetRange("Source Document Type", SalesHeader."Document Type");
        DocCommissionLine.SetRange("Source Document No.", SalesHeader."No.");
        Assert.RecordIsNotEmpty(DocCommissionLine);
    end;

    // -------------------------------------------------------------------------
    // S2 — Delete archived (header and line path)
    // -------------------------------------------------------------------------
    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure DeleteArchivedSalesCommissionLinesForHeaderAndForLine()
    var
        BETFNAgent: Record "BET FN Agent";
        DocCommissionLineArchiv: Record DocumentCommissionLnArch;
        SalesHeader: Record "Sales Header";
        SalesHeaderArchive: Record "Sales Header Archive";
        SalesLine: Record "Sales Line";
        SalesLineArchive: Record "Sales Line Archive";
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        SalesCommLineMgrDefault: Codeunit SalesCommLineMgrDefault;
        RecRefHdr: RecordRef;
        RecRefLn: RecordRef;
        RecRefArch: RecordRef;
    begin
        // [FEATURE] [Commission] [Sales Line Mgr]
        // [SCENARIO] S2: DeleteArchivedForHeader and DeleteArchivedForLine remove the archive records

        Initialize();

        // [GIVEN] Sales order with agent + commission lines archived
        CommissionScenario.CreateAgent(BETFNAgent);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, GetDefaultLocationCode(), false, '');
        SalesHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        SalesHeader.Modify(false);

        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if not SalesLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(SalesLine.TableCaption(), SalesLine.GetFilters());

        SalesHeaderArchive.Init();
#pragma warning disable PC0037 // In-memory archive key only; the archive header is never inserted.
        SalesHeaderArchive."Document Type" := SalesHeader."Document Type";
        SalesHeaderArchive."No." := SalesHeader."No.";
        SalesHeaderArchive."Version No." := 1;
        SalesHeaderArchive."Doc. No. Occurrence" := SalesHeader."Doc. No. Occurrence";
#pragma warning restore PC0037

        RecRefHdr.GetTable(SalesHeader);
        RecRefLn.GetTable(SalesLine);
        RecRefArch.GetTable(SalesHeaderArchive);
        CommissionLineMgrResolver.GetSalesLineMgr().ArchiveForLine(RecRefHdr, RecRefLn, RecRefArch);

        DocCommissionLineArchiv.SetRange("Source Document No.", SalesHeader."No.");
        Assert.RecordIsNotEmpty(DocCommissionLineArchiv);

        // [WHEN] Delete archived for header
        SalesCommLineMgrDefault.DeleteArchivedForHeader(RecRefArch);

        // [THEN] Archive records for that header+version are gone
        DocCommissionLineArchiv.Reset();
        DocCommissionLineArchiv.SetRange("Type", DocCommissionLineArchiv.Type::Sale);
        DocCommissionLineArchiv.SetRange("Source Document Type", SalesHeader."Document Type");
        DocCommissionLineArchiv.SetRange("Source Document No.", SalesHeader."No.");
        DocCommissionLineArchiv.SetRange("Version No.", 1);
        Assert.RecordIsEmpty(DocCommissionLineArchiv);

        // [GIVEN] Re-archive for the line-level delete test
        RecRefHdr.GetTable(SalesHeader);
        RecRefLn.GetTable(SalesLine);
        RecRefArch.GetTable(SalesHeaderArchive);
        CommissionLineMgrResolver.GetSalesLineMgr().ArchiveForLine(RecRefHdr, RecRefLn, RecRefArch);

        // [WHEN] Delete archived for line
        SalesLineArchive.Init();
#pragma warning disable PC0037 // In-memory archive key only; the related archive header is never inserted.
        SalesLineArchive."Document Type" := SalesLine."Document Type";
        SalesLineArchive."Document No." := SalesLine."Document No.";
        SalesLineArchive."Line No." := SalesLine."Line No.";
        SalesLineArchive."Version No." := 1;
        SalesLineArchive."Doc. No. Occurrence" := SalesHeader."Doc. No. Occurrence";
#pragma warning restore PC0037
        SalesCommLineMgrDefault.DeleteArchivedForLine(SalesLineArchive);

        // [THEN] Archive records for that line are gone
        DocCommissionLineArchiv.Reset();
        DocCommissionLineArchiv.SetRange("Source Document No.", SalesHeader."No.");
        DocCommissionLineArchiv.SetRange("Source Document Line No.", SalesLine."Line No.");
        DocCommissionLineArchiv.SetRange("Version No.", 1);
        Assert.RecordIsEmpty(DocCommissionLineArchiv);
    end;

    // -------------------------------------------------------------------------
    // S3 — CopyFromOpenDoc and CopyFromPostedDoc
    // -------------------------------------------------------------------------
    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure CopyFromOpenDocTransfersCommissionLines()
    var
        BETFNAgent: Record "BET FN Agent";
        DocCommissionLine: Record DocumentCommissionLine;
        FromSalesHeader: Record "Sales Header";
        ToSalesHeader: Record "Sales Header";
        FromSalesLine: Record "Sales Line";
        ToSalesLine: Record "Sales Line";
    begin
        // [FEATURE] [Commission] [Sales Line Mgr]
        // [SCENARIO] S3a: CopyFromOpenDoc copies commission lines from one sales line to another

        InitializeContract();

        // [GIVEN] Source order with agent and commission lines
        CommissionScenario.CreateAgent(BETFNAgent);
        SalesScenario.CreateSingleLineSalesOrder(FromSalesHeader, GetDefaultLocationCode(), false, '');
        FromSalesHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        FromSalesHeader.Modify(false);

        FromSalesLine.SetRange("Document Type", FromSalesHeader."Document Type");
        FromSalesLine.SetRange("Document No.", FromSalesHeader."No.");
        if not FromSalesLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(FromSalesLine.TableCaption(), FromSalesLine.GetFilters());

        DocCommissionLine.SetRange("Source Document No.", FromSalesHeader."No.");
        DocCommissionLine.SetRange("Source Document Line No.", FromSalesLine."Line No.");
        Assert.RecordIsNotEmpty(DocCommissionLine);

        // [GIVEN] Target order without commission lines
        SalesScenario.CreateSingleLineSalesOrder(ToSalesHeader, GetDefaultLocationCode(), false, '');
        ToSalesLine.SetRange("Document Type", ToSalesHeader."Document Type");
        ToSalesLine.SetRange("Document No.", ToSalesHeader."No.");
        if not ToSalesLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(ToSalesLine.TableCaption(), ToSalesLine.GetFilters());

        // [WHEN] Copy from open doc
        CopyPreparedOpenLine(FromSalesLine, ToSalesLine);

        // [THEN] Target sales line now has commission lines mirroring the source
        DocCommissionLine.Reset();
        DocCommissionLine.SetRange("Type", DocCommissionLine.Type::Sale);
        DocCommissionLine.SetRange("Source Document Type", ToSalesLine."Document Type");
        DocCommissionLine.SetRange("Source Document No.", ToSalesLine."Document No.");
        DocCommissionLine.SetRange("Source Document Line No.", ToSalesLine."Line No.");
        Assert.RecordIsNotEmpty(DocCommissionLine);
        if not DocCommissionLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(DocCommissionLine.TableCaption(), DocCommissionLine.GetFilters());
        DocCommissionLine.TestField("Agent No.", BETFNAgent.Code);
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure CopyFromPostedDocTransfersCommissionLines()
    var
        BETFNAgent: Record "BET FN Agent";
        DocCommissionLine: Record DocumentCommissionLine;
        PostedDocCommissionLine: Record PostedDocCommissionLine;
        SalesHeader: Record "Sales Header";
        ToSalesHeader: Record "Sales Header";
        ToSalesLine: Record "Sales Line";
        SalesInvoiceLine: Record "Sales Invoice Line";
        PostedInvoiceNo: Code[20];
    begin
        // [FEATURE] [Commission] [Sales Line Mgr]
        // [SCENARIO] S3b: CopyFromPostedDoc copies commission lines from a posted invoice line

        InitializeContract();

        // [GIVEN] Posted sales invoice with commission entries
        CommissionScenario.CreateAgent(BETFNAgent);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, GetDefaultLocationCode(), false, '');
        SalesHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        SalesHeader.Modify(false);
        PostedInvoiceNo := LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // Verify posted commission lines exist
        SalesInvoiceLine.SetRange("Document No.", PostedInvoiceNo);
        SalesInvoiceLine.SetLoadFields("Line No.");
        if not SalesInvoiceLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(SalesInvoiceLine.TableCaption(), SalesInvoiceLine.GetFilters());
        PostedDocCommissionLine.SetRange("Posted Document No.", PostedInvoiceNo);
        PostedDocCommissionLine.SetRange("Posted Document Line No.", SalesInvoiceLine."Line No.");
        Assert.RecordIsNotEmpty(PostedDocCommissionLine);

        // [GIVEN] Target sales order without commission lines
        SalesScenario.CreateSingleLineSalesOrder(ToSalesHeader, GetDefaultLocationCode(), false, '');
        ToSalesLine.SetRange("Document Type", ToSalesHeader."Document Type");
        ToSalesLine.SetRange("Document No.", ToSalesHeader."No.");
        if not ToSalesLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(ToSalesLine.TableCaption(), ToSalesLine.GetFilters());

        // [WHEN] Copy from posted doc
        CopyPreparedPostedLine(PostedInvoiceNo, SalesInvoiceLine."Line No.", ToSalesLine);

        // [THEN] Target sales line has commission lines copied from the posted invoice
        DocCommissionLine.Reset();
        DocCommissionLine.SetRange("Type", DocCommissionLine.Type::Sale);
        DocCommissionLine.SetRange("Source Document Type", ToSalesLine."Document Type");
        DocCommissionLine.SetRange("Source Document No.", ToSalesLine."Document No.");
        DocCommissionLine.SetRange("Source Document Line No.", ToSalesLine."Line No.");
        Assert.RecordIsNotEmpty(DocCommissionLine);
        if not DocCommissionLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(DocCommissionLine.TableCaption(), DocCommissionLine.GetFilters());
        DocCommissionLine.TestField("Agent No.", BETFNAgent.Code);
    end;

    // -------------------------------------------------------------------------
    // S4 — SaveBuffer / RewriteBuffer on header modify
    // -------------------------------------------------------------------------
    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure SaveAndRewriteBufferOnHeaderModify()
    var
        BETFNAgent: Record "BET FN Agent";
        DocCommissionLine: Record DocumentCommissionLine;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesLineNew: Record "Sales Line";
        OldLineNo: Integer;
        NewLineNo: Integer;
    begin
        // [FEATURE] [Commission] [Sales Line Mgr]
        // [SCENARIO] S4: SaveBufferForHeaderModify / RewriteBufferForHeaderModify preserves commission lines after line renumber

        InitializeContract();

        // [GIVEN] Sales order with agent and commission lines
        CommissionScenario.CreateAgent(BETFNAgent);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, GetDefaultLocationCode(), false, '');
        SalesHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        SalesHeader.Modify(false);

        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if not SalesLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(SalesLine.TableCaption(), SalesLine.GetFilters());
        OldLineNo := SalesLine."Line No.";

        DocCommissionLine.SetRange("Source Document No.", SalesHeader."No.");
        DocCommissionLine.SetRange("Source Document Line No.", OldLineNo);
        Assert.RecordIsNotEmpty(DocCommissionLine);

        // [WHEN] Save buffer for the old line, then simulate renumber by creating a copy with a new Line No.
        NewLineNo := OldLineNo + 5000;
        RewritePreparedLine(SalesLine, NewLineNo, SalesLineNew);

        // [THEN] Commission lines now exist under the new line no.
        DocCommissionLine.Reset();
        DocCommissionLine.SetRange("Source Document No.", SalesHeader."No.");
        DocCommissionLine.SetRange("Source Document Line No.", NewLineNo);
        Assert.RecordIsNotEmpty(DocCommissionLine);
    end;

    #region Helpers
    internal procedure ArchivePreparedLine(SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; ArchiveHeader: Record "Sales Header Archive")
    var
        Resolver: Codeunit CommissionLineMgrResolver;
        HeaderRef: RecordRef;
        LineRef: RecordRef;
        ArchiveRef: RecordRef;
    begin
        HeaderRef.GetTable(SalesHeader);
        LineRef.GetTable(SalesLine);
        ArchiveRef.GetTable(ArchiveHeader);
        Resolver.GetSalesLineMgr().ArchiveForLine(HeaderRef, LineRef, ArchiveRef);
    end;

    internal procedure CopyPreparedOpenLine(SourceLine: Record "Sales Line"; TargetLine: Record "Sales Line")
    var
        Resolver: Codeunit CommissionLineMgrResolver;
        SourceRef: RecordRef;
        TargetRef: RecordRef;
    begin
        SourceRef.GetTable(SourceLine);
        TargetRef.GetTable(TargetLine);
        Resolver.GetSalesLineMgr().CopyFromOpenDoc(SourceRef, TargetRef);
    end;

    internal procedure CopyPreparedPostedLine(PostedNo: Code[20]; PostedLineNo: Integer; TargetLine: Record "Sales Line")
    var
        Resolver: Codeunit CommissionLineMgrResolver;
        TargetRef: RecordRef;
    begin
        TargetRef.GetTable(TargetLine);
        Resolver.GetSalesLineMgr().CopyFromPostedDoc(PostedNo, PostedLineNo, TargetRef);
    end;

    internal procedure RewritePreparedLine(SourceLine: Record "Sales Line"; NewLineNo: Integer; var NewLine: Record "Sales Line")
    var
        Resolver: Codeunit CommissionLineMgrResolver;
        Buffer: Codeunit DocCommissionLineBuffer;
        SourceRef: RecordRef;
        TargetRef: RecordRef;
    begin
        Buffer.ClearBuffer();
        SourceRef.GetTable(SourceLine);
        Resolver.GetSalesLineMgr().SaveBufferForHeaderModify(SourceRef);
        NewLine := SourceLine;
        NewLine.Validate("Line No.", NewLineNo);
        NewLine.Insert(false);
        SourceRef.GetTable(SourceLine);
        TargetRef.GetTable(NewLine);
        Resolver.GetSalesLineMgr().RewriteBufferForHeaderModify(SourceRef, TargetRef);
        Buffer.ClearBuffer();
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

            IsInitialized := true;
            Commit(); // Preserve the one-time setup across test transaction rollbacks.
        end;
        TestProfile.ApplyStandard();
    end;
    #endregion
}
