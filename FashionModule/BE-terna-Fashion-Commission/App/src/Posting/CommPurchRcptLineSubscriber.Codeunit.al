namespace BeTerna.Fashion.Commission.Posting;

using Microsoft.Purchases.Document;
using Microsoft.Purchases.History;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Document;

codeunit 5595071 CommPurchRcptLineSubscriber
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Line", OnAfterInsertInvLineFromRcptLine, '', false, false)]
    local procedure "Purch. Rcpt. Line_OnAfterInsertInvLineFromRcptLine"(var PurchLine: Record "Purchase Line"; PurchOrderLine: Record "Purchase Line")
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRefFrom: RecordRef;
        RecRefTo: RecordRef;
    begin
        RecRefFrom.GetTable(PurchOrderLine);
        RecRefTo.GetTable(PurchLine);
        CommissionLineMgrResolver.GetPurchaseLineMgr().CopyFromOpenDoc(RecRefFrom, RecRefTo);
    end;
}