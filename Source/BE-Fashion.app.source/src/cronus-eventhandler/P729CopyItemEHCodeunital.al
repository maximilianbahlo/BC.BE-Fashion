/// <summary>
/// Codeunit contains event subscribers for page 729 "Copy Item".
/// Modules: [copy-item]
/// </summary>
codeunit 5079224 "P_729_CopyItem_EH.Codeunit.al"
{
    [EventSubscriber(ObjectType::Page, Page::"Copy Item", 'OnAfterInitCopyItemBuffer', '', false, false)]
    local procedure OnAfterInitCopyItemBuffer_FN(var CopyItemBuffer: Record "Copy Item Buffer")
    var
        CopyItemMgt_LC: Codeunit "Copy Item Mgt.";
    begin
        // [copy-item] Use ingredient no. series if the source item is an ingredient.
        CopyItemMgt_LC.SetIngredientNoSeries(CopyItemBuffer);
    end;
}
