namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Sales.Archive;

codeunit 5595118 CommSalesLineArchSubscriber
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line Archive", OnAfterDeleteEvent, '', false, false)]
    local procedure "Sales Line Archive_OnAfterDeleteEvent"(var Rec: Record "Sales Line Archive"; RunTrigger: Boolean)
    var
        SalesCommLineMgrDefault: Codeunit SalesCommLineMgrDefault;
    begin
        if RunTrigger and not Rec.IsTemporary() then
            // [commission] Delete archived commission lines.
            SalesCommLineMgrDefault.DeleteArchivedForLine(Rec);
    end;
}