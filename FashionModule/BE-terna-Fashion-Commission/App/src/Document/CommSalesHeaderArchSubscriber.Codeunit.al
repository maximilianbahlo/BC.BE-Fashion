namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Sales.Archive;
using BeTerna.Fashion.Commission;

codeunit 5595117 CommSalesHeaderArchSubscriber
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header Archive", OnAfterDeleteEvent, '', false, false)]
    local procedure "Sales Header Archive_OnAfterDeleteEvent"(var Rec: Record "Sales Header Archive"; RunTrigger: Boolean)
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        DocumentHeaderArchive: RecordRef;
    begin
        if RunTrigger and not Rec.IsTemporary() then begin
            // [commission] Delete archived commission lines.
            DocumentHeaderArchive.GetTable(Rec);
            CommissionLineMgrResolver.GetSalesLineMgr().DeleteArchivedForHeader(DocumentHeaderArchive);
        end;
    end;
}