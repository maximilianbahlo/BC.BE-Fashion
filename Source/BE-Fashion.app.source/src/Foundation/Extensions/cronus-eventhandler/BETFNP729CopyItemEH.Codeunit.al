/// <summary>
/// Codeunit contains event subscribers for page 729 "Copy Item".
/// Modules: [copy-item]
/// </summary>
codeunit 5079224 "BET FN P729CopyItemEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Page, Page::"Copy Item", OnAfterInitCopyItemBuffer, '', false, false)]
    local procedure OnAfterInitCopyItemBuffer_FN(var CopyItemBuffer: Record "Copy Item Buffer")
    var
        CopyItemMgt_LC: Codeunit "BET FN Copy Item Mgt";
    begin
        // [copy-item] Use ingredient no. series if the source item is an ingredient.
        CopyItemMgt_LC.SetIngredientNoSeries(CopyItemBuffer);
    end;
}
