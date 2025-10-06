namespace BeTerna.PDM.ProcessChain.CopyItem;
using Microsoft.Inventory.Item;
using BeTerna.PDM.ProcessChain.Interface;
codeunit 5232617 "C730 Copy Item Pr Ch EH"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Item", OnAfterCopyItem, '', false, false)]
    local procedure OnAfterCopyItem_FN(var CopyItemBuffer: Record "Copy Item Buffer"; SourceItem: Record Item; var TargetItem: Record Item)
    var
        ProcessChainItemFacade: Codeunit "Process Chain Item Facade";
    begin
        // [copy-item] Copy Process Chain from source item to target item
        ProcessChainItemFacade.CopyProcessChain(CopyItemBuffer, SourceItem, TargetItem);
    end;
}

