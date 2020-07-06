codeunit 5407892 "C_244_ItemJnl.-B.Post+Print_EH"
{
    // beterna KWE 19.07.2019 - angelegt
    // beterna CLI 13.09.2019 - EventFunction in Subscriber OnAfterPostJournalBatch_FN nach Upgrade auf BC140CU3 angepasst


    trigger OnRun()
    begin
    end;

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-B.Post+Print", 'OnAfterPostJournalBatch', '', false, false)]
    // local procedure OnAfterPostJournalBatch_FN(var ItemJournalBatch: Record "Item Journal Batch")
    // var
    //     ItemJnlPostLineFunctions_LC: Codeunit "Item Jnl.-Post Line Functions";
    // begin
    //     // beterna KWE 19.07.2019
    //     // Commit nach Buchung setzen
    //     ItemJnlPostLineFunctions_LC.SetCommit_FN;
    // end;
}

