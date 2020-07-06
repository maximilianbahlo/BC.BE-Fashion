codeunit 5407621 "C_7300_Whse.Jnl.-B.Reg_EH"
{
    // beterna KWE 22.07.2019 - angelegt
    // beterna CLI 13.09.2019 - EventFunction in Subscriber OnAfterRegisterBatch_FN nach Upgrade auf BC140CU3 angepasst


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse. Jnl.-B.Register+Print", 'OnAfterRegisterBatch', '', false, false)]
    local procedure OnAfterRegisterBatch_FN(var WarehouseJournalLine: Record "Warehouse Journal Line")
    var
        WhseJnlBRegPrintFcts_LC: Codeunit "Whse.Jnl.-B.Reg.+Print Fcts.";
    begin
        // beterna KWE 22.07.2019
        // Commit nach RegisterBatch setzen
        WhseJnlBRegPrintFcts_LC.SetCommit();
    end;
}

