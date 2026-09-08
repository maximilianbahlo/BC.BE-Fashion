/// <summary>
/// Codeunit contains event subscribers for table 414 "IC Outbox Transaction".
/// Modules: [intercompany]
/// </summary>
codeunit 5079216 "BET FN T414ICOutboxTransacEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"IC Outbox Transaction", OnBeforeInsertEvent, '', false, false)]
    local procedure ICOutboxTransaction_OnBeforeInsertEvent(var Rec: Record "IC Outbox Transaction")
    var
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
    begin
        // [intercompany] Clone "Document Type" to "Document Type FN".
        ICPostingMgt_LC.SetICOutboxDocumentTypeFN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"IC Outbox Transaction", OnBeforeModifyEvent, '', false, false)]
    local procedure ICOutboxTransaction_OnBeforeModifyEvent(var Rec: Record "IC Outbox Transaction")
    var
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
    begin
        // [intercompany] Clone "Document Type" to "Document Type FN".
        ICPostingMgt_LC.SetICOutboxDocumentTypeFN(Rec);
    end;
}
