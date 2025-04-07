/// <summary>
/// Codeunit contains event subscribers for table 418 "IC Inbox Transaction".
/// Modules: [intercompany]
/// </summary>
codeunit 5079215 "BET FN T418ICInboxTransacEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"IC Inbox Transaction", OnBeforeInsertEvent, '', false, false)]
    local procedure OnBeforeInsertEvent_FN(var Rec: Record "IC Inbox Transaction"; RunTrigger: Boolean)
    var
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
    begin
        // // [intercompany] Clone "Document Type" to "Document Type FN".
        ICPostingMgt_LC.SetICInboxDocumentTypeFN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"IC Inbox Transaction", OnBeforeModifyEvent, '', false, false)]
    local procedure OnBeforeModifyEvent_FN(var Rec: Record "IC Inbox Transaction"; RunTrigger: Boolean)
    var
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
    begin
        // // [intercompany] Clone "Document Type" to "Document Type FN".
        ICPostingMgt_LC.SetICInboxDocumentTypeFN(Rec);
    end;
}
