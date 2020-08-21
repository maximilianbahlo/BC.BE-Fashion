/// <summary>
/// Codeunit contains event subscribers for codeunit 212 "Res. Jnl.-Post Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407792 C_212_ResJnlPostLine_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Res. Jnl.-Post Line", 'OnBeforeResLedgEntryInsert', '', false, false)]
    local procedure OnBeforeResLedgEntryInsert(var ResLedgerEntry: Record "Res. Ledger Entry"; ResJournalLine: Record "Res. Journal Line")
    var
        ResJournalLineFunctions_LC: Codeunit "Res. Journal Line Functions";
    begin
        // [cronus-object-functions] FN Felder füllen in ResLedgerEntry.
        ResJournalLineFunctions_LC.CopyFromResLedgerEntryToResLedgerEntry_FN(ResLedgerEntry);
    end;
}

