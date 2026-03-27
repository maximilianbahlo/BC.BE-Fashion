/// <summary>
/// Codeunit contains event subscribers for report 7315 "Calculate Whse. Adjustment".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407658 "BET FN R7315 Calc Whse Adj EH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Report, Report::"Calculate Whse. Adjustment", OnInsertItemJnlLineOnBeforeInsert, '', false, false)]
    local procedure OnInsertItemJnlLineOnBeforeInsert(var ItemJournalLine: Record "Item Journal Line"; TempBinContentBuffer: Record "Bin Content Buffer" temporary)
    var
        ItemJnlLineFuncs: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        ItemJnlLineFuncs.FillGenBusPostingGroup(ItemJournalLine);
    end;
}