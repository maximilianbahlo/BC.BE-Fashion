namespace BeTerna.Fashion.Commission.Posting;

using Microsoft.Inventory.Posting;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.History;
using Microsoft.Purchases.Posting;
using Microsoft.Warehouse.Document;
using BeTerna.Fashion.Commission;

codeunit 5595105 CommPurchPostSubscriber
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPurchInvHeaderInsert, '', false, false)]
    local procedure "Purch.-Post_OnAfterPurchInvHeaderInsert"(var PurchInvHeader: Record "Purch. Inv. Header"; var PurchHeader: Record "Purchase Header")
    var
        CommEntryPosterResolver: Codeunit CommEntryPosterResolver;
        PurchInvHeaderRef: RecordRef;
        PurchHeaderRef: RecordRef;
    begin
        // [commission] Provisionsabrechnung.
        PurchInvHeaderRef.GetTable(PurchInvHeader);
        PurchHeaderRef.GetTable(PurchHeader);
        CommEntryPosterResolver.GetPurchaseEntryPoster().MarkHeaderPosted(PurchInvHeaderRef, PurchHeaderRef);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPurchCrMemoHeaderInsert, '', false, false)]
    local procedure "Purch.-Post_OnAfterPurchCrMemoHeaderInsert"(var PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr."; var PurchHeader: Record "Purchase Header")
    var
        CommEntryPosterResolver: Codeunit CommEntryPosterResolver;
        PurchCrMemoHeaderRef: RecordRef;
        PurchHeaderRef: RecordRef;
    begin
        PurchCrMemoHeaderRef.GetTable(PurchCrMemoHdr);
        PurchHeaderRef.GetTable(PurchHeader);
        CommEntryPosterResolver.GetPurchaseEntryPoster().MarkHeaderPosted(PurchCrMemoHeaderRef, PurchHeaderRef);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPurchInvLineInsert, '', false, false)]
    local procedure "Purch.-Post_OnAfterPurchInvLineInsert"(var PurchInvLine: Record "Purch. Inv. Line"; PurchInvHeader: Record "Purch. Inv. Header"; PurchLine: Record "Purchase Line")
    var
        CommEntryPosterResolver: Codeunit CommEntryPosterResolver;
        PurchInvLineRef: RecordRef;
        PurchInvHeaderRef: RecordRef;
        PurchLineRef: RecordRef;
    begin
        // [commission] Provisionsabrechnung.
        PurchInvLineRef.GetTable(PurchInvLine);
        PurchInvHeaderRef.GetTable(PurchInvHeader);
        PurchLineRef.GetTable(PurchLine);
        CommEntryPosterResolver.GetPurchaseEntryPoster().PostInvoice(PurchInvLineRef, PurchInvHeaderRef, PurchLineRef);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPurchCrMemoLineInsert, '', false, false)]
    local procedure "Purch.-Post_OnAfterPurchCrMemoLineInsert"(var PurchCrMemoLine: Record "Purch. Cr. Memo Line"; var PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr."; var PurchLine: Record "Purchase Line")
    var
        CommEntryPosterResolver: Codeunit CommEntryPosterResolver;
        PurchCrMemoLineRef: RecordRef;
        PurchCrMemoHdrRef: RecordRef;
        PurchLineRef: RecordRef;
    begin
        // [commission] Provisionsabrechnung.
        PurchCrMemoLineRef.GetTable(PurchCrMemoLine);
        PurchCrMemoHdrRef.GetTable(PurchCrMemoHdr);
        PurchLineRef.GetTable(PurchLine);
        CommEntryPosterResolver.GetPurchaseEntryPoster().PostCreditMemo(PurchCrMemoLineRef, PurchCrMemoHdrRef, PurchLineRef);
    end;
}