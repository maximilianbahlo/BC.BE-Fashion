/// <summary>
/// Codeunit contains event subscribers for codeunit 7304 "Whse. Jnl.-Register Batch".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407624 C_7304_WhseJnlRegBatch_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse. Jnl.-Register Batch", 'OnBeforeRegisterLines', '', false, false)]
    [Scope('OnPrem')]
    local procedure OnBeforeRegisterLines_FN(var WarehouseJournalLine: Record "Warehouse Journal Line"; var TempTrackingSpecification: Record "Tracking Specification" temporary)
    var
        WHSGoodDataMgt_LC: Codeunit "WHS Good Data Mgt.";
    begin
        // [cronus-object-functions] Lagerplatzprüfung.
        WHSGoodDataMgt_LC.CheckBinForWhseJnlLine(WarehouseJournalLine, true);
    end;
}

