codeunit 5407891 "C_242_ItemJnl.-Post+Print_EH"
{
    // beterna KWE 19.07.2019 - angelegt
    // beterna CLI 13.09.2019 - EventFunction in Subscriber OnAfterPostJournalBatch_FN nach Upgrade auf BC140CU3 angepasst


    trigger OnRun()
    begin
    end;

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post+Print", 'OnAfterPostJournalBatch', '', false, false)]
    // local procedure OnAfterPostJournalBatch_FN(var ItemJournalLine: Record "Item Journal Line")
    // var
    //     ItemJnlPostLineFunctions_LC: Codeunit "Item Jnl.-Post Line Functions";
    // begin
    //     // beterna KWE 19.07.2019
    //     // Commit nach Buchung setzen
    //     ItemJnlPostLineFunctions_LC.SetCommit_FN;
    // end;
}

