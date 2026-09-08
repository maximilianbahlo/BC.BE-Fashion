codeunit 5232712 "BET FN C9030 UndoTransShpt EH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Transfer Shipment", OnAfterCopyItemJnlLineFromTransShpt, '', false, false)]
    local procedure UndoTransferShipment_OnAfterCopyItemJnlLineFromTransShpt(var ItemJournalLine: Record "Item Journal Line"; TransferShipmentLine: Record "Transfer Shipment Line")
    var
        BETFNItemJnlLineFuncs: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        BETFNItemJnlLineFuncs.FillFashionFieldsFromUndoTransShpt(ItemJournalLine, TransferShipmentLine);
    end;
}