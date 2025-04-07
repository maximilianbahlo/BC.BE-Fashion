/// <summary>
/// Codeunit contains event subscribers for codeunit_12_"Gen. Jnl.-Post Line".
/// Modules: [prepayment]
/// </summary>
codeunit 5407795 "BET FN C12GenJnlLinePostLineEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnAfterInsertDtldCustLedgEntry, '', false, false)]
    local procedure OnAfterInsertDtldCustLedgEntry(var DtldCustLedgEntry: Record "Detailed Cust. Ledg. Entry"; GenJournalLine: Record "Gen. Journal Line"; DtldCVLedgEntryBuffer: Record "Detailed CV Ledg. Entry Buffer"; Offset: Integer)
    var
        PrepaymentFNMgt_LC: Codeunit "BET FN Prepayment Fashion Mgt";
    begin
        // [prepayment] Release warehouse shipment for FN prepayment.
        PrepaymentFNMgt_LC.FindAndSetWhsShipFromCustLedgerEntry(DtldCustLedgEntry."Cust. Ledger Entry No.");
    end;
}

