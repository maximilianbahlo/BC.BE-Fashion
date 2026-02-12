/// <summary>
/// Codeunit BET FN C443SalesPostPrepmtYNEH (ID 5079383).
/// </summary>
codeunit 5079383 "BET FN C443SalesPostPrepmtYNEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post Prepayment (Yes/No)", "OnPostPrepmtDocumentOnBeforeRunSalesPostPrepayments", '', false, false)]
    local procedure OnPostPrepmtDocumentOnBeforeRunSalesPostPrepayments_FN(var SalesHeader: Record "Sales Header"; var SuppressCommit: Boolean)
    begin
        SuppressCommit := true;
    end;
}