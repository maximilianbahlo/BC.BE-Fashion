/// <summary>
/// Codeunit contains event subscribers for codeunit 21 "Item Jnl.-Check Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407737 "BET FN C21ItemJnlCheckLineEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Check Line", OnAfterCheckItemJnlLine, '', false, false)]
    local procedure ItemJnlCheckLine_OnAfterCheckItemJnlLine(var ItemJnlLine: Record "Item Journal Line")
    var
        ItemJnlCheckLineFunctions_LC: Codeunit "BET FN Item Jnl Chk Ln Funcs";
    begin
        // [cronus-object-functions] Call FN checks before posting
        ItemJnlCheckLineFunctions_LC.CallFashionCheckMgt(ItemJnlLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Check Line", OnBeforeCheckDimensions, '', false, false)]
    local procedure ItemJnlCheckLine_OnBeforeCheckDimensions(var ItemJournalLine: Record "Item Journal Line"; CalledFromAdjustment: Boolean; var IsHandled: Boolean)
    var
        ItemJnlCheckLineFunctions_LC: Codeunit "BET FN Item Jnl Chk Ln Funcs";
    begin
        // [cronus-object-functions] Check dimensions for item journal line
        ItemJnlCheckLineFunctions_LC.CheckDimensions_FN(ItemJournalLine, CalledFromAdjustment, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Check Line", OnBeforeCheckPhysInventory, '', false, false)]
    local procedure ItemJnlCheckLine_OnBeforeCheckPhysInventory(ItemJnlLine: Record "Item Journal Line"; var IsHandled: Boolean)
    var
        BETFNConsPhysInvMgt: Codeunit "BET FN Cons. Phys. Inv. Mgt.";
    begin
        // [consignment] phys. inventory with purchase receipt
        if IsHandled then
            exit;

        IsHandled := BETFNConsPhysInvMgt.CheckPhysInventory(ItemJnlLine);
    end;
}

