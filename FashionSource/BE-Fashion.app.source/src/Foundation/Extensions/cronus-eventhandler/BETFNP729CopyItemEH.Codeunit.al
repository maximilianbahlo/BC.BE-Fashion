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

    [EventSubscriber(ObjectType::Page, Page::"Copy Item", OnAfterValidateShouldCopyAllInformation, '', false, false)]
    local procedure OnAfterValidateShouldCopyAllInformation_FN(var CopyItemBuffer: Record "Copy Item Buffer"; ShouldCopyAllInfo: Boolean)
    var
        CopyItemMgt: Codeunit "BET FN Copy Item Mgt";
    begin
        // [copy-item] Set copy all information for FN data
        CopyItemMgt.ValidateShouldCopyAllInformation_FN(CopyItemBuffer, ShouldCopyAllInfo);
    end;
}
