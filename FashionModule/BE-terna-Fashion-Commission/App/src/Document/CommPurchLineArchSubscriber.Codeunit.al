namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Purchases.Archive;

codeunit 5595120 CommPurchLineArchSubscriber
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line Archive", OnAfterDeleteEvent, '', false, false)]
    local procedure "Purchase Line Archive_OnAfterDeleteEvent"(var Rec: Record "Purchase Line Archive"; RunTrigger: Boolean)
    var
        PurchCommLineMgrDefault: Codeunit PurchCommLineMgrDefault;
    begin
        if RunTrigger and not Rec.IsTemporary() then
            // [commission] Delete archived commission lines.
            PurchCommLineMgrDefault.DeleteArchivedForLine(Rec);
    end;
}