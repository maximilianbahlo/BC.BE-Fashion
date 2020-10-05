/// <summary>
/// Codeunit contains event subscribers for codeunit 5063 "ArchiveManagement".
/// Modules: [cronus-object-functions] [commission]
/// </summary>
codeunit 5407882 C_5063_ArchiveManagement_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::ArchiveManagement, 'OnAfterStoreSalesLineArchive', '', false, false)]
    local procedure OnAfterStoreSalesLineArchive_FN(var SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var SalesHeaderArchive: Record "Sales Header Archive"; var SalesLineArchive: Record "Sales Line Archive")
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
        ArchiveManagementFunctions_LC: Codeunit "ArchiveManagement Functions";
    begin
        // [commission] Archiviere Provision.
        CommissionMgt_LC.ArchiveSalesCommissionLines(SalesHeader, SalesLine, SalesHeaderArchive);

        // [cronus-object-functions] "Letzte archivierte Version" setzen.
        ArchiveManagementFunctions_LC.ResetLastSalesArchiv_FN(SalesHeaderArchive);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ArchiveManagement, 'OnBeforeSalesLineArchiveInsert', '', false, false)]
    local procedure OnBeforeSalesLineArchiveInsert_FN(var SalesLineArchive: Record "Sales Line Archive"; SalesLine: Record "Sales Line")
    var
        ArchiveManagementFunctions_LC: Codeunit "ArchiveManagement Functions";
    begin
        // [cronus-object-functions] Korrektur der Mengen auf Sales Line bei direkter Buchung eines VK-Auftrages (lief. & fakt.).
        ArchiveManagementFunctions_LC.UpdateSalesLineQuantities(SalesLineArchive, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ArchiveManagement, 'OnAfterStorePurchLineArchive', '', false, false)]
    local procedure OnAfterStorePurchLineArchive_FN(var PurchHeader: Record "Purchase Header"; var PurchLine: Record "Purchase Line"; var PurchHeaderArchive: Record "Purchase Header Archive"; var PurchLineArchive: Record "Purchase Line Archive")
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
        ArchiveManagementFunctions_LC: Codeunit "ArchiveManagement Functions";
    begin
        // [commission] Archiviere Provision.
        CommissionMgt_LC.ArchivePurchCommissionLines(PurchHeader, PurchLine, PurchHeaderArchive);

        // [cronus-object-functions] "Letzte archivierte Version" setzen.
        ArchiveManagementFunctions_LC.ResetLastPurchArchiv_FN(PurchHeaderArchive);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ArchiveManagement, 'OnBeforePurchLineArchiveInsert', '', false, false)]
    local procedure OnBeforePurchLineArchiveInsert_FN(var PurchaseLineArchive: Record "Purchase Line Archive"; PurchaseLine: Record "Purchase Line")
    var
        ArchiveManagementFunctions_LC: Codeunit "ArchiveManagement Functions";
    begin
        // [cronus-object-functions] Korrektur der Mengen auf Purchase Line bei direkter Buchung einer EK-Bestellung (lief. & fakt.).
        ArchiveManagementFunctions_LC.UpdatePurchaseLineQuantities(PurchaseLineArchive, PurchaseLine);
    end;
}

