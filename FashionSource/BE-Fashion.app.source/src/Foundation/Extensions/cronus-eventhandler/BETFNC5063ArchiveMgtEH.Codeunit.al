/// <summary>
/// Codeunit contains event subscribers for codeunit 5063 "ArchiveManagement".
/// Modules: [cronus-object-functions] [commission]
/// </summary>
codeunit 5407882 "BET FN C5063ArchiveMgtEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ArchiveManagement, OnAfterStoreSalesLineArchive, '', false, false)]
    local procedure OnAfterStoreSalesLineArchive_FN(var SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var SalesHeaderArchive: Record "Sales Header Archive"; var SalesLineArchive: Record "Sales Line Archive")
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // [commission] Archive commission.
        CommissionMgt_LC.ArchiveSalesCommissionLines(SalesHeader, SalesLine, SalesHeaderArchive);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ArchiveManagement, OnBeforeSalesLineArchiveInsert, '', false, false)]
    local procedure OnBeforeSalesLineArchiveInsert_FN(var SalesLineArchive: Record "Sales Line Archive"; SalesLine: Record "Sales Line")
    var
        ArchiveManagementFunctions_LC: Codeunit "BET FN Archive Mgt Funcs";
    begin
        // [cronus-object-functions] Correction of the quantities on a Sales Line when posting a sales order directly (wit ship & invoice).
        ArchiveManagementFunctions_LC.UpdateSalesLineQuantities(SalesLineArchive, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ArchiveManagement, OnAfterStoreSalesDocument, '', false, false)]
    local procedure OnAfterStoreSalesDocument_FN(var SalesHeader: Record "Sales Header"; var SalesHeaderArchive: Record "Sales Header Archive")
    var
        BETFNArchiveMgtFuncs: Codeunit "BET FN Archive Mgt Funcs";
        BETFNCancelMgt: Codeunit "BET FN Cancel Mgt.";
    begin
        // [cronus-object-functions] Set "Last archived version".
        BETFNArchiveMgtFuncs.ResetLastSalesArchiv_FN(SalesHeaderArchive);

        // [cancel-entry] Archive cancel entries.
        BETFNCancelMgt.ArchiveSalesCancelEntries(SalesHeaderArchive."Document Type", SalesHeaderArchive."No.", SalesHeaderArchive."Doc. No. Occurrence", SalesHeaderArchive."Version No.");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ArchiveManagement, OnAfterStorePurchLineArchive, '', false, false)]
    local procedure OnAfterStorePurchLineArchive_FN(var PurchHeader: Record "Purchase Header"; var PurchLine: Record "Purchase Line"; var PurchHeaderArchive: Record "Purchase Header Archive"; var PurchLineArchive: Record "Purchase Line Archive")
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // [commission] Archive commission.
        CommissionMgt_LC.ArchivePurchCommissionLines(PurchHeader, PurchLine, PurchHeaderArchive);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ArchiveManagement, OnBeforePurchLineArchiveInsert, '', false, false)]
    local procedure OnBeforePurchLineArchiveInsert_FN(var PurchaseLineArchive: Record "Purchase Line Archive"; PurchaseLine: Record "Purchase Line")
    var
        ArchiveManagementFunctions_LC: Codeunit "BET FN Archive Mgt Funcs";
    begin
        // [cronus-object-functions] Correction of the quantities on a Purchase Line when posting a purchase order directly (receive & invoice).
        ArchiveManagementFunctions_LC.UpdatePurchaseLineQuantities(PurchaseLineArchive, PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ArchiveManagement, OnAfterStorePurchDocument, '', false, false)]
    local procedure OnAfterStorePurchDocument_FN(var PurchaseHeader: Record "Purchase Header"; var PurchaseHeaderArchive: Record "Purchase Header Archive")
    var
        BETFNArchiveMgtFuncs: Codeunit "BET FN Archive Mgt Funcs";
        BETFNCancelMgt: Codeunit "BET FN Cancel Mgt.";
    begin
        // [cronus-object-functions] Set "Last archived version".
        BETFNArchiveMgtFuncs.ResetLastPurchArchiv_FN(PurchaseHeaderArchive);

        // [cancel-entry] Archive cancel entries.
        BETFNCancelMgt.ArchivePurchaseCancelEntries(PurchaseHeaderArchive."Document Type", PurchaseHeaderArchive."No.", PurchaseHeaderArchive."Doc. No. Occurrence", PurchaseHeaderArchive."Version No.");
    end;
}

