codeunit 5407622 "C_7309_Whse.Jnl.Reg_EH"
{
    // beterna KWE 22.07.2019 - angelegt


    trigger OnRun()
    begin
    end;

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse. Jnl.-Register+Print", 'OnAfterRegisterBatch_FN', '', false, false)]
    // local procedure OnAfterRegisterBatch_FN(var WarehouseJournalLine: Record "Warehouse Journal Line")
    // var
    //     WhseJnlRegisterPrintFcts_LC: Codeunit "Whse.Jnl.-Register+Print Fcts.";
    // begin
    //     // beterna KWE 22.07.2019
    //     // Commit nach RegisterBatch setzen
    //     WhseJnlRegisterPrintFcts_LC.SetCommit();
    // end;
}

