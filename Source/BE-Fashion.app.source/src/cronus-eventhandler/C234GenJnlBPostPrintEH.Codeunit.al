codeunit 5407890 "C_234_Gen.Jnl.-B.Post+Print_EH"
{
    // beterna KWE 19.07.2019 - angelegt
    // beterna CLI 13.09.2019 - EventFunction in Subscriber OnAfterPostJournalBatch_FN nach Upgrade auf BC140CU3 angepasst


    trigger OnRun()
    begin
    end;

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-B.Post+Print", 'OnAfterPostJournalBatch', '', false, false)]
    // local procedure OnAfterPostJournalBatch_FN(var GenJournalBatch: Record "Gen. Journal Batch")
    // var
    //     GenJnlBatchFunctions_LC: Codeunit "Gen. Jnl. Batch Functions";
    // begin
    //     // beterna KWE 19.07.2019
    //     // Commit nach Buchung setzen
    //     GenJnlBatchFunctions_LC.SetCommit_FN;
    // end;
}

