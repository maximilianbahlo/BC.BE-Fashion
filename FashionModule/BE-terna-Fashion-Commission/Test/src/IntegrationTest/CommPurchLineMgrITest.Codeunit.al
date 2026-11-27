namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using Microsoft.Inventory.Location;
using Microsoft.Purchases.Archive;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.History;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Ledger;

// [FEATURE] [Commission] [Purchase Line Mgr] [Integration]
codeunit 91044 "Comm Purch Line Mgr ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        CommissionErrorHelper: Codeunit CommissionErrorHelper;
        CommissionScenario: Codeunit "Commission Scenario";
        LibraryPurchase: Codeunit "Library - Purchase";
        LibrarySales: Codeunit "Library - Sales";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        PurchaseScenario: Codeunit "PurchaseScenario";
        IsInitialized: Boolean;

    [Test]
    procedure ArchivePurchCommissionLinesFlowsToArchive()
    var
        Agent: Record "BET FN Agent";
        DocumentCommissionLine: Record DocumentCommissionLine;
        DocumentCommissionLineArchive: Record DocumentCommissionLnArch;
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeaderArchive: Record "Purchase Header Archive";
        PurchaseLine: Record "Purchase Line";
    begin
        Initialize();

        CommissionScenario.CreateAgent(Agent);
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, GetDefaultLocationCode(), '');
        PurchaseHeader.Validate("BET FN Agent No", Agent.Code);
        PurchaseHeader.Modify(false);

        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        if not PurchaseLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(PurchaseLine.TableCaption(), PurchaseLine.GetFilters());
        PurchaseLine.Validate("BET FN Agent No", Agent.Code);
        PurchaseLine.Modify(false);

        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Purchase);
        DocumentCommissionLine.SetRange("Source Document No.", PurchaseHeader."No.");
        Assert.RecordIsNotEmpty(DocumentCommissionLine);

        PurchaseHeaderArchive.Init();
#pragma warning disable PC0037 // In-memory archive key only; the archive header is never inserted.
        PurchaseHeaderArchive."Document Type" := PurchaseHeader."Document Type";
        PurchaseHeaderArchive."No." := PurchaseHeader."No.";
        PurchaseHeaderArchive."Version No." := 1;
        PurchaseHeaderArchive."Doc. No. Occurrence" := PurchaseHeader."Doc. No. Occurrence";
#pragma warning restore PC0037

        ArchivePreparedLine(PurchaseHeader, PurchaseLine, PurchaseHeaderArchive);

        DocumentCommissionLineArchive.SetRange(Type, DocumentCommissionLineArchive.Type::Purchase);
        DocumentCommissionLineArchive.SetRange("Source Document Type", PurchaseHeader."Document Type");
        DocumentCommissionLineArchive.SetRange("Source Document No.", PurchaseHeader."No.");
        DocumentCommissionLineArchive.SetRange("Source Document Line No.", PurchaseLine."Line No.");
        DocumentCommissionLineArchive.SetRange("Version No.", 1);
        Assert.RecordIsNotEmpty(DocumentCommissionLineArchive);
    end;

    [Test]
    procedure CopyFromOpenDocTransfersCommissionLines()
    var
        Agent: Record "BET FN Agent";
        DocumentCommissionLine: Record DocumentCommissionLine;
        FromPurchaseHeader: Record "Purchase Header";
        FromPurchaseLine: Record "Purchase Line";
        ToPurchaseHeader: Record "Purchase Header";
        ToPurchaseLine: Record "Purchase Line";
    begin
        Initialize();

        CommissionScenario.CreateAgent(Agent);
        PurchaseScenario.CreateSingleLinePurchaseOrder(FromPurchaseHeader, GetDefaultLocationCode(), '');
        FromPurchaseHeader.Validate("BET FN Agent No", Agent.Code);
        FromPurchaseHeader.Modify(false);

        FromPurchaseLine.SetRange("Document Type", FromPurchaseHeader."Document Type");
        FromPurchaseLine.SetRange("Document No.", FromPurchaseHeader."No.");
        if not FromPurchaseLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(FromPurchaseLine.TableCaption(), FromPurchaseLine.GetFilters());
        FromPurchaseLine.Validate("BET FN Agent No", Agent.Code);
        FromPurchaseLine.Modify(false);

        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Purchase);
        DocumentCommissionLine.SetRange("Source Document No.", FromPurchaseHeader."No.");
        Assert.RecordIsNotEmpty(DocumentCommissionLine);

        PurchaseScenario.CreateSingleLinePurchaseOrder(ToPurchaseHeader, GetDefaultLocationCode(), '');
        ToPurchaseLine.SetRange("Document Type", ToPurchaseHeader."Document Type");
        ToPurchaseLine.SetRange("Document No.", ToPurchaseHeader."No.");
        if not ToPurchaseLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(ToPurchaseLine.TableCaption(), ToPurchaseLine.GetFilters());

        CopyPreparedOpenLine(FromPurchaseLine, ToPurchaseLine);

        DocumentCommissionLine.Reset();
        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Purchase);
        DocumentCommissionLine.SetRange("Source Document Type", ToPurchaseLine."Document Type");
        DocumentCommissionLine.SetRange("Source Document No.", ToPurchaseLine."Document No.");
        DocumentCommissionLine.SetRange("Source Document Line No.", ToPurchaseLine."Line No.");
        Assert.RecordIsNotEmpty(DocumentCommissionLine);
        if not DocumentCommissionLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(DocumentCommissionLine.TableCaption(), DocumentCommissionLine.GetFilters());
        DocumentCommissionLine.TestField("Agent No.", Agent.Code);
    end;

    [Test]
    procedure CopyFromPostedDocTransfersCommissionLines()
    var
        Agent: Record "BET FN Agent";
        DocumentCommissionLine: Record DocumentCommissionLine;
        PostedDocumentCommissionLine: Record PostedDocCommissionLine;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchInvLine: Record "Purch. Inv. Line";
        ToPurchaseHeader: Record "Purchase Header";
        ToPurchaseLine: Record "Purchase Line";
        PostedInvoiceNo: Code[20];
    begin
        Initialize();

        CommissionScenario.CreateAgent(Agent);
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, GetDefaultLocationCode(), '');
        PurchaseHeader.Validate("BET FN Agent No", Agent.Code);
        PurchaseHeader.Modify(false);

        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        if not PurchaseLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(PurchaseLine.TableCaption(), PurchaseLine.GetFilters());
        PurchaseLine.Validate("BET FN Agent No", Agent.Code);
        PurchaseLine.Modify(false);

        PostedInvoiceNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, true);
        PurchInvLine.SetRange("Document No.", PostedInvoiceNo);
        PurchInvLine.SetLoadFields("Line No.");
        if not PurchInvLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(PurchInvLine.TableCaption(), PurchInvLine.GetFilters());
        PostedDocumentCommissionLine.SetRange(Type, PostedDocumentCommissionLine.Type::Purchase);
        PostedDocumentCommissionLine.SetRange("Posted Document No.", PostedInvoiceNo);
        Assert.RecordIsNotEmpty(PostedDocumentCommissionLine);

        PurchaseScenario.CreateSingleLinePurchaseOrder(ToPurchaseHeader, GetDefaultLocationCode(), '');
        ToPurchaseLine.SetRange("Document Type", ToPurchaseHeader."Document Type");
        ToPurchaseLine.SetRange("Document No.", ToPurchaseHeader."No.");
        if not ToPurchaseLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(ToPurchaseLine.TableCaption(), ToPurchaseLine.GetFilters());

        CopyPreparedPostedLine(PostedInvoiceNo, PurchInvLine."Line No.", ToPurchaseLine);

        DocumentCommissionLine.Reset();
        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Purchase);
        DocumentCommissionLine.SetRange("Source Document Type", ToPurchaseLine."Document Type");
        DocumentCommissionLine.SetRange("Source Document No.", ToPurchaseLine."Document No.");
        DocumentCommissionLine.SetRange("Source Document Line No.", ToPurchaseLine."Line No.");
        Assert.RecordIsNotEmpty(DocumentCommissionLine);
        if not DocumentCommissionLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(DocumentCommissionLine.TableCaption(), DocumentCommissionLine.GetFilters());
        DocumentCommissionLine.TestField("Agent No.", Agent.Code);
    end;

    [Test]
    procedure CreateLinesFromModifyForPurchaseOrder()
    var
        Agent: Record "BET FN Agent";
        DocumentCommissionLine: Record DocumentCommissionLine;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
    begin
        Initialize();

        CommissionScenario.CreateAgent(Agent);
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, GetDefaultLocationCode(), '');
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        if not PurchaseLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(PurchaseLine.TableCaption(), PurchaseLine.GetFilters());
#pragma warning disable PC0037 // Agent set without OnValidate so no commission lines exist before the call under test.
        PurchaseLine."BET FN Agent No" := Agent.Code;
#pragma warning restore PC0037
        PurchaseLine.Modify(false);

        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Purchase);
        DocumentCommissionLine.SetRange("Source Document Type", PurchaseLine."Document Type");
        DocumentCommissionLine.SetRange("Source Document No.", PurchaseLine."Document No.");
        DocumentCommissionLine.SetRange("Source Document Line No.", PurchaseLine."Line No.");
        Assert.RecordIsEmpty(DocumentCommissionLine);

        CreatePreparedLinesFromModify(PurchaseLine);

        Assert.RecordIsNotEmpty(DocumentCommissionLine);
        if not DocumentCommissionLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(DocumentCommissionLine.TableCaption(), DocumentCommissionLine.GetFilters());
        DocumentCommissionLine.TestField("Agent No.", Agent.Code);
    end;

    internal procedure ArchivePreparedLine(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; ArchiveHeader: Record "Purchase Header Archive")
    var
        Resolver: Codeunit CommissionLineMgrResolver;
        HeaderRef: RecordRef;
        LineRef: RecordRef;
        ArchiveRef: RecordRef;
    begin
        HeaderRef.GetTable(PurchaseHeader);
        LineRef.GetTable(PurchaseLine);
        ArchiveRef.GetTable(ArchiveHeader);
        Resolver.GetPurchaseLineMgr().ArchiveForLine(HeaderRef, LineRef, ArchiveRef);
    end;

    internal procedure CopyPreparedOpenLine(SourceLine: Record "Purchase Line"; TargetLine: Record "Purchase Line")
    var
        Resolver: Codeunit CommissionLineMgrResolver;
        SourceRef: RecordRef;
        TargetRef: RecordRef;
    begin
        SourceRef.GetTable(SourceLine);
        TargetRef.GetTable(TargetLine);
        Resolver.GetPurchaseLineMgr().CopyFromOpenDoc(SourceRef, TargetRef);
    end;

    internal procedure CopyPreparedPostedLine(PostedNo: Code[20]; PostedLineNo: Integer; TargetLine: Record "Purchase Line")
    var
        Resolver: Codeunit CommissionLineMgrResolver;
        TargetRef: RecordRef;
    begin
        TargetRef.GetTable(TargetLine);
        Resolver.GetPurchaseLineMgr().CopyFromPostedDoc(PostedNo, PostedLineNo, TargetRef);
    end;

    internal procedure CreatePreparedLinesFromModify(PurchaseLine: Record "Purchase Line")
    var
        Resolver: Codeunit CommissionLineMgrResolver;
        LineRef: RecordRef;
    begin
        LineRef.GetTable(PurchaseLine);
        Resolver.GetPurchaseLineMgr().CreateLinesFromModify(LineRef, true);
    end;

    local procedure GetDefaultLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        exit(Location.Code);
    end;

    local procedure Initialize()
    var
        FashionSetup: Record "BET FN Fashion Setup";
        LazySetup: Codeunit "LazySetupFixture";
        TestProfile: Codeunit "Commission Test Profile";
    begin
        if not IsInitialized then begin
            LazySetup.Run();
            LibrarySales.SetStockoutWarning(false);

            if not FashionSetup.Get() then
                CommissionErrorHelper.ThrowErrorRecordNotFound(FashionSetup.TableCaption(), '');
            FashionSetup.Validate("Skip Stock Value Entries", true);
            FashionSetup.Modify(false);

            IsInitialized := true;
            Commit(); // Preserve the one-time setup across test transaction rollbacks.
        end;
        TestProfile.Apply();
    end;
}