codeunit 5407792 C_212_ResJnlPostLine_EH
{
    // beterna CLI 18.03.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD212 ausgelagert


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Res. Jnl.-Post Line", 'OnBeforeResLedgEntryInsert', '', false, false)]
    local procedure OnBeforeResLedgEntryInsert(var ResLedgerEntry: Record "Res. Ledger Entry"; ResJournalLine: Record "Res. Journal Line")
    var
        ResJournalLineFunctions_LC: Codeunit "Res. Journal Line Functions";
    begin
        // beterna CLI 18.03.19
        ResJournalLineFunctions_LC.CopyFromResLedgerEntryToResLedgerEntry_FN(ResLedgerEntry);
    end;
}

