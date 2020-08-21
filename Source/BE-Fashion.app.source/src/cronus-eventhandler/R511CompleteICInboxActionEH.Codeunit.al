/// <summary>
/// Codeunit contains event subscribers for report 511 "Complete IC Inbox Action".
/// </summary>
codeunit 5407879 R_511_CompleteICInboxAction_EH
{
    [EventSubscriber(ObjectType::Report, Report::"Complete IC Inbox Action", 'OnBeforeHandledInboxTransactionInsert', '', false, false)]
    local procedure OnBeforeHandledInboxTransactionInsert_FN(var HandledICInboxTrans: Record "Handled IC Inbox Trans."; InboxTransaction: Record "IC Inbox Transaction")
    var
        CompleteICInboxAFunctions_LC: Codeunit "Complete IC Inbox A. Functions";
    begin
        // beterna SKe 05.07.2019
        CompleteICInboxAFunctions_LC.ProcessICInboxTransaction(InboxTransaction);
    end;
}

