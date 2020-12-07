/// <summary>
/// Codeunit contains event subscribers for codeunit 21 "Item Jnl.-Check Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407737 "BET FN C21ItemJnlCheckLineEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Check Line", 'OnAfterCheckItemJnlLine', '', false, false)]
    local procedure OnAfterCheckItemJnlLine_FN(var ItemJnlLine: Record "Item Journal Line")
    var
        ItemJnlCheckLineFunctions_LC: Codeunit "BET FN Item Jnl Chk Ln Funcs";
    begin
        // [cronus-object-functions] Call FN checks before posting
        ItemJnlCheckLineFunctions_LC.CallFashionCheckMgt(ItemJnlLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Check Line", 'OnBeforeCheckDimensions', '', false, false)]
    local procedure OnBeforeCheckDimensions_FN(var ItemJournalLine: Record "Item Journal Line"; CalledFromAdjustment: Boolean; var IsHandled: Boolean)
    var
        ItemJnlCheckLineFunctions_LC: Codeunit "BET FN Item Jnl Chk Ln Funcs";
    begin
        // [cronus-object-functions] Check dimensions for item journal line
        ItemJnlCheckLineFunctions_LC.CheckDimensions_FN(ItemJournalLine, CalledFromAdjustment, IsHandled);
    end;
}

