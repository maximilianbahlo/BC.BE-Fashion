/// <summary>
/// Codeunit contains event subscribers for codeunit 23 "Item Jnl.-Post Batch".
/// Modules: [general-whs] [pmde] [consignment]
/// </summary>
codeunit 5407757 "BET FN C23ItemJnlPostBatchEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Batch", "OnBeforeCheckLines", '', false, false)]
    local procedure OnBeforeCheckLines_FN(var ItemJnlLine: Record "Item Journal Line")
    var
        WHSGoodDataMgt_LC: Codeunit "BET FN Whse Good Data Mgt";
    begin
        // [general-whs] FN Prüfung auf Lagerplatzpflicht
        WHSGoodDataMgt_LC.CheckBinForItemJnlLine(ItemJnlLine, true);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Batch", "OnBeforeWhseJnlPostLineRun", '', false, false)]
    local procedure OnBeforeWhseJnlPostLineRun(ItemJournalLine: Record "Item Journal Line"; var TempWarehouseJournalLine: Record "Warehouse Journal Line" temporary; var IsHandled: Boolean)
    var
        WHSGoodDataMgt_LC: Codeunit "BET FN Whse Good Data Mgt";
    begin
        // [pmde] beterna THK 07.05.20
        WHSGoodDataMgt_LC.RegWhseJnlLineAfterPostItemJnlLine(ItemJournalLine, TempWarehouseJournalLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Batch", "OnCodeOnBeforePostLines", '', false, false)]
    local procedure OnCodeOnBeforePostLines(var ItemJournalLine: Record "Item Journal Line"; var NoOfRecords: Integer)
    var
        BETFNConsgtReturnMgt: Codeunit "BET FN Consgt. Return Mgt";
    begin
        // [consignment]
        BETFNConsgtReturnMgt.ClearBuffer();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Batch", "OnAfterPostJnlLines", '', false, false)]
    local procedure OnAfterPostJnlLines(var ItemJournalBatch: Record "Item Journal Batch"; var ItemJournalLine: Record "Item Journal Line"; ItemRegNo: Integer; WhseRegNo: Integer; var WindowIsOpen: Boolean)
    var
        BETFNConsgtReturnMgt: Codeunit "BET FN Consgt. Return Mgt";
    begin
        // [consignment]
        BETFNConsgtReturnMgt.PostShipmentAndReceive();
    end;
}

