/// <summary>
/// Codeunit contains event subscribers for report 5899 "Calculate Inventory Value".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5232616 "BET FN R5899CalculateInvtValEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Report, Report::"Calculate Inventory Value", OnAfterInitItemJnlLine, '', false, false)]
    local procedure OnInsertItemJnlLineOnBeforeInsertVariantCode_FN(var ItemJournalLine: Record "Item Journal Line");
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Validate variant code.
        ItemJournalLineFunctions_LC.ValidateVariantCode(ItemJournalLine);
    end;
}
