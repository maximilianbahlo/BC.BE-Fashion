/// <summary>
/// Codeunit contains event subscribers for codeunit 7304 "Whse. Jnl.-Register Batch".
/// Modules: [cronus-object-functions] [pmde]
/// </summary>
codeunit 5407624 "BET FN C7304WhseJnlRegBatchEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse. Jnl.-Register Batch", OnBeforeRegisterLines, '', false, false)]
    local procedure OnBeforeRegisterLines_FN(var WarehouseJournalLine: Record "Warehouse Journal Line"; var TempTrackingSpecification: Record "Tracking Specification" temporary)
    var
        WHSGoodDataMgt_LC: Codeunit "BET FN Whse Good Data Mgt";
    begin
        // [cronus-object-functions] Lagerplatzprüfung.
        WHSGoodDataMgt_LC.CheckBinForWhseJnlLine(WarehouseJournalLine, true);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse. Jnl.-Register Batch", OnBeforeCode, '', false, false)]
    local procedure OnBeforeCode_FN(var WarehouseJournalLine: Record "Warehouse Journal Line"; var HideDialog: Boolean; var SuppressCommit: Boolean; var IsHandled: Boolean)
    var
        MDEPhysInventoryMgt_LC: Codeunit "BET FN MDE Phys Inventory Mgt";
        WhseJnlRegFunctions_LC: Codeunit "BET FN Whse Jnl Reg Functions";
    begin
        // [cronus-object-functions] Suppress commit in Codeunit 7304 "Whse. Jnl.-Register Batch".
        WhseJnlRegFunctions_LC.SetSuppressCommit(SuppressCommit, IsHandled);

        // [pmde] Hide dialog for MDE Phys. Inventory.
        MDEPhysInventoryMgt_LC.SetParametersBeforeRegister(WarehouseJournalLine, HideDialog);
    end;
}

