/// <summary>
/// Codeunit contains event subscribers for codeunit 730 "Copy Item".
/// Modules: [copy-item]
/// </summary>
codeunit 5079223 "BET FN C730CopyItemEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Item", OnAfterCopyItem, '', false, false)]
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

        // [copy-item] Delete variant-specific prices V16
        CopyItemMgt_LC.DeleteItemVariantPrices2(CopyItemBuffer, SourceItem."No.", TargetItem."No.");

        // [copy-item] Copy Washing Labels from source item to target item
        CopyItemMgt_LC.CopyWashingLabels(CopyItemBuffer, SourceItem, TargetItem);

        // [copy-item] Copy Model Property from source item to target item
        CopyItemMgt_LC.CopyModelProperty(CopyItemBuffer, SourceItem, TargetItem);

        // [copy-item] Copy Colour Matrix from source item to target item
        CopyItemMgt_LC.CopyColourMatrix(CopyItemBuffer, SourceItem, TargetItem);

        // [copy-item] Copy Colour Position from source item to target item
        CopyItemMgt_LC.CopyColourPosition(CopyItemBuffer, SourceItem, TargetItem);

        // [copy-item] Copy Advanced Text from source item to target item
        CopyItemMgt_LC.CopyAdvancedTexts(CopyItemBuffer, SourceItem, TargetItem);

        // [copy-item] Copy Value Added Services from source item to target item
        CopyItemMgt_LC.CopyValueAddedServices(CopyItemBuffer, SourceItem, TargetItem);

        // [copy-item] Copy Item References (without GTIN) from source item to target item
        CopyItemMgt_LC.CopyItemReferences(CopyItemBuffer, SourceItem, TargetItem);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Item", OnBeforeCopyItemVariants, '', false, false)]
    local procedure OnBeforeCopyItemVariants_FN(var TempCopyItemBuffer: Record "Copy Item Buffer" temporary; FromItemNo: Code[20]; ToItemNo: Code[20]; var IsHandled: Boolean)
    var
        CopyItemMgt_LC: Codeunit "BET FN Copy Item Mgt";
    begin
        // [copy-item] Copy the item variants to the target item.
        CopyItemMgt_LC.CopyItemVariants(TempCopyItemBuffer, FromItemNo, ToItemNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Item", OnBeforeCopyItem, '', false, false)]
    local procedure OnBeforeCopyItem_FN(SourceItem: Record Item; var TargetItem: Record Item; CopyCounter: Integer; var CopyItemBuffer: Record "Copy Item Buffer")
    var
        CopyItemMgt: Codeunit "BET FN Copy Item Mgt";
    begin
        CopyItemMgt.SwitchCopyItemReferences(CopyItemBuffer)
    end;

}
