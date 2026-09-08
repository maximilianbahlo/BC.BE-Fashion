/// <summary>
/// Codeunit contains event subscribers for table 203 "Res. Ledger Entry".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407840 "BET FN T203ResLedgerEntryEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Res. Ledger Entry", OnAfterCopyFromResJnlLine, '', false, false)]
    local procedure ResLedgerEntry_OnAfterCopyFromResJnlLine(var ResLedgerEntry: Record "Res. Ledger Entry"; ResJournalLine: Record "Res. Journal Line")
    var
        ResJournalLineFunctions_LC: Codeunit "BET FN Resource Jnl Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields.
        ResJournalLineFunctions_LC.FillFNFieldsInResLedgEntryFromResJnlLine(ResLedgerEntry, ResJournalLine);
    end;
}

