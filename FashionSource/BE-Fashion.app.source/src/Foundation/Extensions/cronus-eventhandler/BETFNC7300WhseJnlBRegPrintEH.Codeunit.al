/// <summary>
/// Codeunit contains event subscribers for codeunit 7300 "Whse. Jnl.-B.Register+Print".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407621 "BET FN C7300WhseJnlBRegPrintEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse. Jnl.-B.Register+Print", OnAfterRegisterBatch, '', false, false)]
    local procedure OnAfterRegisterBatch_FN(var WarehouseJournalLine: Record "Warehouse Journal Line")
    var
        WhseJnlBRegPrintFcts_LC: Codeunit "BET FN WhseJnlB Reg Print Func";
    begin
        // [cronus-object-functions] Commit nach RegisterBatch setzen.
        WhseJnlBRegPrintFcts_LC.SetCommit();
    end;
}

