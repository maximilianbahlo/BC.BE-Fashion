/// <summary>
/// Codeunit contains event subscribers for table 203 "Res. Ledger Entry".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407840 T_203_ResLedgerEntry_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Res. Ledger Entry", 'OnAfterCopyFromResJnlLine', '', false, false)]
    local procedure OnAfterCopyFromResJnlLine_FN(var ResLedgerEntry: Record "Res. Ledger Entry"; ResJournalLine: Record "Res. Journal Line")
    var
        ResJournalLineFunctions_LC: Codeunit "Res. Journal Line Functions";
    begin
        // [cronus-object-functions] Fill FN fields.
        ResJournalLineFunctions_LC.FillFNFieldsInResLedgEntryFromResJnlLine(ResLedgerEntry, ResJournalLine);
    end;
}

