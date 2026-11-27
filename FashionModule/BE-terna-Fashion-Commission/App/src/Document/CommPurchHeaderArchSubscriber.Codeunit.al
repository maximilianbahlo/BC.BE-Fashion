namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Purchases.Archive;
using BeTerna.Fashion.Commission;

codeunit 5595119 CommPurchHeaderArchSubscriber
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header Archive", OnAfterDeleteEvent, '', false, false)]
    local procedure "Purchase Header Archive_OnAfterDeleteEvent"(var Rec: Record "Purchase Header Archive"; RunTrigger: Boolean)
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        DocumentHeaderArchive: RecordRef;
    begin
        if RunTrigger and not Rec.IsTemporary() then begin
            // [commission] Delete archived commission lines.
            DocumentHeaderArchive.GetTable(Rec);
            CommissionLineMgrResolver.GetPurchaseLineMgr().DeleteArchivedForHeader(DocumentHeaderArchive);
        end;
    end;
}