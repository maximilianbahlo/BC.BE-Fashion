/// <summary>
/// Codeunit contains event subscribers for report 511 "Complete IC Inbox Action".
/// Modules: [intercompany]
/// </summary>
codeunit 5407879 "BET FN R511CompleteICInbxActEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Report, Report::"Complete IC Inbox Action", OnBeforeHandledInboxTransactionInsert, '', false, false)]
    local procedure CompleteICInboxAction_OnBeforeHandledInboxTransactionInsert(var HandledICInboxTrans: Record "Handled IC Inbox Trans."; InboxTransaction: Record "IC Inbox Transaction")
    var
        CompleteICInboxAFunctions_LC: Codeunit "BET FN Complete IC Inbx Funcs";
    begin
        // [intercompany] Process IC inbox transaction (replaces cronus IC).
        CompleteICInboxAFunctions_LC.ProcessICInboxTransaction(HandledICInboxTrans, InboxTransaction);
        CompleteICInboxAFunctions_LC.CopyFieldsInBox2HandledInbox(HandledICInboxTrans, InboxTransaction);
    end;
}