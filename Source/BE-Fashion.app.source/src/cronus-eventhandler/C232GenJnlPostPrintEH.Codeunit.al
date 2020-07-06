codeunit 5407889 "C_232_Gen.Jnl.-Post+Print_EH"
{
    // beterna KWE 19.07.2019 - angelegt


    trigger OnRun()
    begin
    end;

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post+Print", 'OnAfterPostJournalBatch', '', false, false)]
    // local procedure OnAfterPostJournalBatch_FN(var GenJournalLine: Record "Gen. Journal Line")
    // var
    //     GenJnlLineFunctions_LC: Codeunit "Gen. Jnl. Line Functions";
    // begin
    //     // beterna KWE 19.07.2019
    //     // Commit nach Buchung setzen
    //     GenJnlLineFunctions_LC.SetCommit_FN;
    // end;
}

