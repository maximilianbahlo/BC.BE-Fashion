/// <summary>
/// Codeunit contains event subscribers for codeunit 5063 "ArchiveManagement".
/// Modules: [cronus-object-functions] [commission]
/// </summary>
codeunit 5407882 "BET FN C5063ArchiveMgtEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header Archive", OnAfterDeleteEvent, '', false, false)]
    local procedure SalesHeaderArchive_OnAfterDeleteEvent(var Rec: Record "Sales Header Archive"; RunTrigger: Boolean)
    var
        BETFNCancelMgt: Codeunit "BET FN Cancel Mgt.";
    begin
        if RunTrigger and not Rec.IsTemporary() then
            BETFNCancelMgt.DeleteArchivedSalesCancelEntries(Rec."Document Type", Rec."No.", Rec."Doc. No. Occurrence", Rec."Version No.");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ArchiveManagement, OnAfterStoreSalesLineArchive, '', false, false)]
    local procedure ArchiveManagement_OnAfterStoreSalesLineArchive(var SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var SalesHeaderArchive: Record "Sales Header Archive")
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // [commission] Archive commission.
        CommissionMgt_LC.ArchiveSalesCommissionLines(SalesHeader, SalesLine, SalesHeaderArchive);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ArchiveManagement, OnBeforeSalesLineArchiveInsert, '', false, false)]
    local procedure ArchiveManagement_OnBeforeSalesLineArchiveInsert(var SalesLineArchive: Record "Sales Line Archive"; SalesLine: Record "Sales Line")
    var
        ArchiveManagementFunctions_LC: Codeunit "BET FN Archive Mgt Funcs";
    begin
        // [cronus-object-functions] Correction of the quantities on a Sales Line when posting a sales order directly (wit ship & invoice).
        ArchiveManagementFunctions_LC.UpdateSalesLineQuantities(SalesLineArchive, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ArchiveManagement, OnAfterStoreSalesDocument, '', false, false)]
    local procedure ArchiveManagement_OnAfterStoreSalesDocument(var SalesHeaderArchive: Record "Sales Header Archive")
    var
        BETFNArchiveMgtFuncs: Codeunit "BET FN Archive Mgt Funcs";
        BETFNCancelMgt: Codeunit "BET FN Cancel Mgt.";
    begin
        // [cronus-object-functions] Set "Last archived version".
        BETFNArchiveMgtFuncs.ResetLastSalesArchiv_FN(SalesHeaderArchive);

        // [cronus-object-functions] Keep only the latest archived sales document version when configured.
        BETFNArchiveMgtFuncs.DeleteOldSalesArchiveVersionsIfEnabled(SalesHeaderArchive);

        // [cancel-entry] Archive cancel entries.
        BETFNCancelMgt.ArchiveSalesCancelEntries(SalesHeaderArchive."Document Type", SalesHeaderArchive."No.", SalesHeaderArchive."Doc. No. Occurrence", SalesHeaderArchive."Version No.");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ArchiveManagement, OnAfterStorePurchLineArchive, '', false, false)]
    local procedure ArchiveManagement_OnAfterStorePurchLineArchive(var PurchHeader: Record "Purchase Header"; var PurchLine: Record "Purchase Line"; var PurchHeaderArchive: Record "Purchase Header Archive")
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // [commission] Archive commission.
        CommissionMgt_LC.ArchivePurchCommissionLines(PurchHeader, PurchLine, PurchHeaderArchive);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ArchiveManagement, OnBeforePurchLineArchiveInsert, '', false, false)]
    local procedure ArchiveManagement_OnBeforePurchLineArchiveInsert(var PurchaseLineArchive: Record "Purchase Line Archive"; PurchaseLine: Record "Purchase Line")
    var
        ArchiveManagementFunctions_LC: Codeunit "BET FN Archive Mgt Funcs";
    begin
        // [cronus-object-functions] Correction of the quantities on a Purchase Line when posting a purchase order directly (receive & invoice).
        ArchiveManagementFunctions_LC.UpdatePurchaseLineQuantities(PurchaseLineArchive, PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header Archive", OnAfterDeleteEvent, '', false, false)]
    local procedure PurchaseHeaderArchive_OnAfterDeleteEvent(var Rec: Record "Purchase Header Archive"; RunTrigger: Boolean)
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
        BETFNCancelMgt: Codeunit "BET FN Cancel Mgt.";
    begin
        if RunTrigger and not Rec.IsTemporary() then begin
            CommissionMgt_LC.DeleteArchivedPurchCommissionLines(Rec);
            BETFNCancelMgt.DeleteArchivedPurchaseCancelEntries(Rec."Document Type", Rec."No.", Rec."Doc. No. Occurrence", Rec."Version No.");
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ArchiveManagement, OnAfterStorePurchDocument, '', false, false)]
    local procedure ArchiveManagement_OnAfterStorePurchDocument(var PurchaseHeaderArchive: Record "Purchase Header Archive")
    var
        BETFNArchiveMgtFuncs: Codeunit "BET FN Archive Mgt Funcs";
        BETFNCancelMgt: Codeunit "BET FN Cancel Mgt.";
    begin
        // [cronus-object-functions] Set "Last archived version".
        BETFNArchiveMgtFuncs.ResetLastPurchArchiv_FN(PurchaseHeaderArchive);

        // [cronus-object-functions] Keep only the latest archived purchase document version when configured.
        BETFNArchiveMgtFuncs.DeleteOldPurchArchiveVersionsIfEnabled(PurchaseHeaderArchive);

        // [cancel-entry] Archive cancel entries.
        BETFNCancelMgt.ArchivePurchaseCancelEntries(PurchaseHeaderArchive."Document Type", PurchaseHeaderArchive."No.", PurchaseHeaderArchive."Doc. No. Occurrence", PurchaseHeaderArchive."Version No.");
    end;
}

