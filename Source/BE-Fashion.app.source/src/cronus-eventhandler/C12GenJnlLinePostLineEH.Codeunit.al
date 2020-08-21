/// <summary>
/// Codeunit contains event subscribers for codeunit 12 "Gen. Jnl.-Post Line".
/// Modules: [prepayment]
/// </summary>
codeunit 5407795 C_12_GenJnlLinePostLine_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnAfterInsertDtldCustLedgEntry', '', false, false)]
    local procedure OnAfterInsertDtldCustLedgEntry(var DtldCustLedgEntry: Record "Detailed Cust. Ledg. Entry"; GenJournalLine: Record "Gen. Journal Line"; DtldCVLedgEntryBuffer: Record "Detailed CV Ledg. Entry Buffer"; Offset: Integer)
    var
        PrepaymentFNMgt_LC: Codeunit "Prepayment FN Mgt.";
    begin
        // [prepayment] Release warehouse shipment for FN prepayment.
        PrepaymentFNMgt_LC.FindAndSetWhsShipFromCustLedgerEntry(DtldCustLedgEntry."Cust. Ledger Entry No.");
    end;
}

