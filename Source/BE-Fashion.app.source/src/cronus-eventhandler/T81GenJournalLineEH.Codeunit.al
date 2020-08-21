/// <summary>
/// Codeunit contains event subscribers for table 81 "Gen. Journal Line".
/// </summary>
codeunit 5407630 "T_81_Gen.JournalLine_EH"
{
    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterCopyGenJnlLineFromPurchHeader', '', false, false)]
    local procedure OnAfterCopyGenJnlLineFromPurchHeader(PurchaseHeader: Record "Purchase Header"; var GenJournalLine: Record "Gen. Journal Line")
    var
        GenJnlLineFunctions_LC: Codeunit "Gen. Jnl. Line Functions";
    begin
        // beterna KWE 05.08.2019
        GenJnlLineFunctions_LC.OnAfterCopyGenJnlLineFromPurchHeader(PurchaseHeader, GenJournalLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterCopyGenJnlLineFromSalesHeader', '', false, false)]
    local procedure OnAfterCopyGenJnlLineFromSalesHeader(SalesHeader: Record "Sales Header"; var GenJournalLine: Record "Gen. Journal Line")
    var
        GenJnlLineFunctions_LC: Codeunit "Gen. Jnl. Line Functions";
    begin
        // beterna KWE 05.08.2019
        GenJnlLineFunctions_LC.OnAfterCopyGenJnlLineFromSalesHeader(SalesHeader, GenJournalLine);
    end;
}

