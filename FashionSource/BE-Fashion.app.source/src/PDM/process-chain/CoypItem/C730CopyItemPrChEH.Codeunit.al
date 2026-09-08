namespace BeTerna.PDM.ProcessChain.CopyItem;
using BeTerna.PDM.ProcessChain.Interface;
using Microsoft.Inventory.Item;
codeunit 5232617 "C730 Copy Item Pr Ch EH"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Item", OnAfterCopyItem, '', false, false)]
    local procedure CopyItem_OnAfterCopyItem(var CopyItemBuffer: Record "Copy Item Buffer"; SourceItem: Record Item; var TargetItem: Record Item)
    var
        ProcessChainFacade: Codeunit "Process Chain Facade";
    begin
        // [copy-item] Copy Process Chain from source item to target item
        ProcessChainFacade.CopyProcessChain(CopyItemBuffer, SourceItem, TargetItem);
    end;
}

