/// <summary>
/// Codeunit contains event subscribers for codeunit 23 "Item Jnl.-Post Batch".
/// Modules: [general-whs] [pmde] [consignment]
/// </summary>
codeunit 5407757 "BET FN C23ItemJnlPostBatchEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Batch", OnBeforeCheckLines, '', false, false)]
    local procedure ItemJnlPostBatch_OnBeforeCheckLines(var ItemJnlLine: Record "Item Journal Line")
    var
        WHSGoodDataMgt_LC: Codeunit "BET FN Whse Good Data Mgt";
    begin
        // [general-whs] check if bin is required
        WHSGoodDataMgt_LC.CheckBinForItemJnlLine(ItemJnlLine, true);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Batch", OnBeforeWhseJnlPostLineRun, '', false, false)]
    local procedure ItemJnlPostBatch_OnBeforeWhseJnlPostLineRun(ItemJournalLine: Record "Item Journal Line"; var TempWarehouseJournalLine: Record "Warehouse Journal Line" temporary; var IsHandled: Boolean)
    var
        WHSGoodDataMgt_LC: Codeunit "BET FN Whse Good Data Mgt";
    begin
        WHSGoodDataMgt_LC.RegWhseJnlLineAfterPostItemJnlLine(ItemJournalLine, TempWarehouseJournalLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Batch", OnCodeOnBeforePostLines, '', false, false)]
    local procedure ItemJnlPostBatch_OnCodeOnBeforePostLines()
    var
        BETFNConsgtReturnMgt: Codeunit "BET FN Consgt. Return Mgt";
    begin
        // [consignment]
        BETFNConsgtReturnMgt.ClearBuffer();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Batch", OnAfterPostJnlLines, '', false, false)]
    local procedure ItemJnlPostBatch_OnAfterPostJnlLines()
    var
        BETFNConsgtReturnMgt: Codeunit "BET FN Consgt. Return Mgt";
    begin
        // [consignment]
        BETFNConsgtReturnMgt.PostShipmentAndReceive();
    end;
}

