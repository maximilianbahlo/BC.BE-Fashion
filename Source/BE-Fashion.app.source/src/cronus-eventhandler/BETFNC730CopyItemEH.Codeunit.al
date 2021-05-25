/// <summary>
/// Codeunit contains event subscribers for codeunit 730 "Copy Item".
/// Modules: [copy-item]
/// </summary>
codeunit 5079223 "BET FN C730CopyItemEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Item", 'OnAfterCopyItem', '', false, false)]
    local procedure OnAfterCopyItem_FN(var CopyItemBuffer: Record "Copy Item Buffer"; SourceItem: Record Item; var TargetItem: Record Item)
    var
        CopyItemMgt_LC: Codeunit "BET FN Copy Item Mgt";
    begin
        // [copy-item] Copy fashion documents from source item to target item.
        CopyItemMgt_LC.CopyItemFashionDocs(CopyItemBuffer, SourceItem, TargetItem);

        // [copy-item] Copy assigned colours from source item to target item.
        CopyItemMgt_LC.CopyItemColoursAssigned(CopyItemBuffer, SourceItem, TargetItem);

        // [copy-item] Set FN values on created item.
        CopyItemMgt_LC.SetFNFieldsOnNewItem(TargetItem);

        // [copy-item] Delete variant-specific prices V15
        CopyItemMgt_LC.DeleteItemVariantPrices(CopyItemBuffer, SourceItem."No.", TargetItem."No.");

        // [copy-item] Delete variant-specific prices V16
        CopyItemMgt_LC.DeleteItemVariantPrices2(CopyItemBuffer, SourceItem."No.", TargetItem."No.");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Item", 'OnBeforeCopyItemVariants', '', false, false)]
    local procedure OnBeforeCopyItemVariants_FN(var TempCopyItemBuffer: Record "Copy Item Buffer" temporary; FromItemNo: Code[20]; ToItemNo: Code[20]; var IsHandled: Boolean)
    var
        CopyItemMgt_LC: Codeunit "BET FN Copy Item Mgt";
    begin
        // [copy-item] Copy the item variants to the target item.
        CopyItemMgt_LC.CopyItemVariants(TempCopyItemBuffer, FromItemNo, ToItemNo, IsHandled);
    end;

}
