/// <summary>
/// Codeunit contains event subscribers for codeunit 212 "Res. Jnl.-Post Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407792 "BET FN C212ResJnlPostLineEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Res. Jnl.-Post Line", OnBeforeResLedgEntryInsert, '', false, false)]
    local procedure OnBeforeResLedgEntryInsert(var ResLedgerEntry: Record "Res. Ledger Entry"; ResJournalLine: Record "Res. Journal Line")
    var
        ResJournalLineFunctions_LC: Codeunit "BET FN Resource Jnl Ln Funcs";
    begin
        // [cronus-object-functions] FN Felder füllen in ResLedgerEntry.
        ResJournalLineFunctions_LC.CopyFromResLedgerEntryToResLedgerEntry_FN(ResLedgerEntry);
    end;
}

