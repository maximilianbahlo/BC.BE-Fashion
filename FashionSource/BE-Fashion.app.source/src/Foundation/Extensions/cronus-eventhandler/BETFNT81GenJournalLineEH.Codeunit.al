/// <summary>
/// Codeunit contains event subscribers for table 81 "Gen. Journal Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407630 "BET FN T81GenJournalLineEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", OnAfterCopyGenJnlLineFromPurchHeader, '', false, false)]
    local procedure GenJournalLine_OnAfterCopyGenJnlLineFromPurchHeader(PurchaseHeader: Record "Purchase Header"; var GenJournalLine: Record "Gen. Journal Line")
    var
        GenJnlLineFunctions_LC: Codeunit "BET FN General Jnl Ln Funcs";
    begin
        // [cronus-object-functions] Copy FN fields from purchase header.
        GenJnlLineFunctions_LC.CopyFNFieldsFromPurchHeader(PurchaseHeader, GenJournalLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", OnAfterCopyGenJnlLineFromSalesHeader, '', false, false)]
    local procedure GenJournalLine_OnAfterCopyGenJnlLineFromSalesHeader(SalesHeader: Record "Sales Header"; var GenJournalLine: Record "Gen. Journal Line")
    var
        GenJnlLineFunctions_LC: Codeunit "BET FN General Jnl Ln Funcs";
    begin
        // [cronus-object-functions] Copy FN fields from sales header.
        GenJnlLineFunctions_LC.CopyFNFieldsFromSalesHeader(SalesHeader, GenJournalLine);
    end;
}

