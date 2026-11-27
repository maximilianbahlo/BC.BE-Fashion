namespace BeTerna.Fashion.Commission.Settlement;

using Microsoft.Sales.Document;
using Microsoft.Purchases.Document;

/// <summary>
/// Reopens commission calculation documents when the sales credit memo or purchase document created from them is deleted.
/// </summary>
codeunit 5595083 CommDocumentResetSubscriber
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterDeleteEvent, '', false, false)]
    local procedure "Sales Header_OnAfterDeleteEvent"(var Rec: Record "Sales Header"; RunTrigger: Boolean)
    var
        CommDocumentMgrResolver: Codeunit CommDocumentMgrResolver;
        DocumentHeader: RecordRef;
    begin
        if RunTrigger and not Rec.IsTemporary() then
            // [commission] Set "commission calculation header" status to closed.
            if (Rec."Document Type" = Rec."Document Type"::"Credit Memo") then begin
                DocumentHeader.GetTable(Rec);
                CommDocumentMgrResolver.GetSalesDocumentMgr().ReopenAfterDocumentReset(DocumentHeader);
            end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterDeleteEvent, '', false, false)]
    local procedure "Purchase Header_OnAfterDeleteEvent"(var Rec: Record "Purchase Header"; RunTrigger: Boolean)
    var
        CommDocumentMgrResolver: Codeunit CommDocumentMgrResolver;
        DocumentHeader: RecordRef;
    begin
        if RunTrigger and not Rec.IsTemporary() then begin
            DocumentHeader.GetTable(Rec);
            CommDocumentMgrResolver.GetPurchaseDocumentMgr().ReopenAfterDocumentReset(DocumentHeader);
        end;
    end;
}
