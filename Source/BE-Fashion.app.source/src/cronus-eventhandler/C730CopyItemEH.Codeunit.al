/// <summary>
/// Codeunit contains event subscribers for codeunit 730 "Copy Item".
/// Modules: [copy-item]
/// </summary>
codeunit 5079223 C_730_CopyItem_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Item", 'OnAfterCopyItem', '', false, false)]
    local procedure OnAfterCopyItem_FN(var CopyItemBuffer: Record "Copy Item Buffer"; SourceItem: Record Item; var TargetItem: Record Item)
    var
        CopyItemMgt_LC: Codeunit "Copy Item Mgt.";
    begin
        // [copy-item] Copy fashion documents from source item to target item.
        CopyItemMgt_LC.CopyItemFashionDocs(CopyItemBuffer, SourceItem, TargetItem);

        // [copy-item] Copy assigned colours from source item to target item.
        CopyItemMgt_LC.CopyItemColoursAssigned(CopyItemBuffer, SourceItem, TargetItem);

        // [copy-item] Set FN values on created item.
        CopyItemMgt_LC.SetFNFieldsOnNewItem(TargetItem);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Item", 'OnBeforeCopyItemVariants_FN', '', false, false)]
    local procedure OnBeforeCopyItemVariants_FN(var CopyItemBuffer: Record "Copy Item Buffer"; FromItemNo: Code[20]; ToItemNo: Code[20]; var IsHandled: Boolean)
    var
        CopyItemMgt_LC: Codeunit "Copy Item Mgt.";
    begin
        // [copy-item] Copy the item variants to the target item.
        CopyItemMgt_LC.CopyItemVariants(CopyItemBuffer, FromItemNo, ToItemNo, IsHandled);
    end;

}