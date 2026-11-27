namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Purchases.Archive;
using Microsoft.Purchases.Document;
using Microsoft.Sales.Archive;
using Microsoft.Sales.Document;
using Microsoft.Utilities;
using BeTerna.Fashion.Commission;

codeunit 5595108 CommArchiveMgtSubscriber
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ArchiveManagement, OnAfterStoreSalesLineArchive, '', false, false)]
    local procedure ArchiveManagement_OnAfterStoreSalesLineArchive(var SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var SalesHeaderArchive: Record "Sales Header Archive")
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRefHdr: RecordRef;
        RecRefLn: RecordRef;
        RecRefArch: RecordRef;
    begin
        // [commission] Archive commission.
        RecRefHdr.GetTable(SalesHeader);
        RecRefLn.GetTable(SalesLine);
        RecRefArch.GetTable(SalesHeaderArchive);
        CommissionLineMgrResolver.GetSalesLineMgr().ArchiveForLine(RecRefHdr, RecRefLn, RecRefArch);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ArchiveManagement, OnAfterStorePurchLineArchive, '', false, false)]
    local procedure ArchiveManagement_OnAfterStorePurchLineArchive(var PurchHeader: Record "Purchase Header"; var PurchLine: Record "Purchase Line"; var PurchHeaderArchive: Record "Purchase Header Archive")
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRefHdr: RecordRef;
        RecRefLn: RecordRef;
        RecRefArch: RecordRef;
    begin
        // [commission] Archive commission.
        RecRefHdr.GetTable(PurchHeader);
        RecRefLn.GetTable(PurchLine);
        RecRefArch.GetTable(PurchHeaderArchive);
        CommissionLineMgrResolver.GetPurchaseLineMgr().ArchiveForLine(RecRefHdr, RecRefLn, RecRefArch);
    end;
}