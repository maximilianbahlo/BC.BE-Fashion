codeunit 5407894 "C_274_Res.Jnl.-B.Post+Print_EH"
{
    // beterna KWE 19.07.2019 - angelegt
    // beterna CLI 13.09.2019 - EventFunction in Subscriber OnAfterPostJournalBatch_FN nach Upgrade auf BC140CU3 angepasst


    trigger OnRun()
    begin
    end;

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Res. Jnl.-B.Post+Print", 'OnAfterPostJournalBatch', '', false, false)]
    // local procedure OnAfterPostJournalBatch_FN(var ResJournalBatch: Record "Res. Journal Batch")
    // var
    //     ResJournalLineFunctions_LC: Codeunit "Res. Journal Line Functions";
    // begin
    //     // beterna KWE 19.07.2019
    //     // Commit nach Buchung setzen
    //     ResJournalLineFunctions_LC.SetCommit_FN;
    // end;
}

