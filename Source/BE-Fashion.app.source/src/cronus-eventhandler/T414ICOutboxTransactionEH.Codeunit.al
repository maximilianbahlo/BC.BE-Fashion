/// <summary>
/// Codeunit contains event subscribers for table 414 "IC Outbox Transaction".
/// </summary>
codeunit 5079216 "IC Outbox Transaction EH"
{
    [EventSubscriber(ObjectType::Table, Database::"IC Outbox Transaction", 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsertEvent_FN(var Rec: Record "IC Outbox Transaction"; RunTrigger: Boolean)
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        // beterna SKe 10.02.2020
        // Clone "Document Type" to "Document Type FN"
        ICPostingMgt_LC.SetICOutboxDocumentTypeFN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"IC Outbox Transaction", 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModifyEvent_FN(var Rec: Record "IC Outbox Transaction"; RunTrigger: Boolean)
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        // beterna SKe 10.02.2020
        // Clone "Document Type" to "Document Type FN"
        ICPostingMgt_LC.SetICOutboxDocumentTypeFN(Rec);
    end;
}
