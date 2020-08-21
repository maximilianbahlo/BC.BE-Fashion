/// <summary>
/// Codeunit contains event subscribers for codeunit 23 "Item Jnl.-Post Batch".
/// Modules: [general-whs]
/// </summary>
codeunit 5407757 C_23_ItemJnlPostBatch_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Batch", 'OnBeforeCheckLines', '', false, false)]
    local procedure OnBeforeCheckLines_FN(var ItemJnlLine: Record "Item Journal Line")
    var
        WHSGoodDataMgt_LC: Codeunit "WHS Good Data Mgt.";
    begin
        // [general-whs] FN Prüfung auf Lagerplatzpflicht
        WHSGoodDataMgt_LC.CheckBinForItemJnlLine(ItemJnlLine, true);
    end;
}

