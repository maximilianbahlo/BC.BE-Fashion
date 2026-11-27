namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Purchases.Document;
using BeTerna.Fashion.Commission;

codeunit 5595107 CommReleasePurchDocSubscriber
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", OnAfterReleasePurchaseDoc, '', false, false)]
    local procedure "Release Purchase Document_OnAfterReleasePurchaseDoc"(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean)
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRef: RecordRef;
    begin
        if not PreviewMode then begin
            // [commission] Berechnung Provision.
            RecRef.GetTable(PurchaseHeader);
            CommissionLineMgrResolver.GetPurchaseLineMgr().RecalculateForHeader(RecRef);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", OnAfterReopenPurchaseDoc, '', false, false)]
    local procedure "Release Purchase Document_OnAfterReopenPurchaseDoc"(var PurchaseHeader: Record "Purchase Header")
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRef: RecordRef;
    begin
        // [commission] Berechnung Provision.
        RecRef.GetTable(PurchaseHeader);
        CommissionLineMgrResolver.GetPurchaseLineMgr().ResetForHeader(RecRef);
    end;
}