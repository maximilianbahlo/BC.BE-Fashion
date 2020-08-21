/// <summary>
/// Codeunit contains event subscribers for report 5899 "Calculate Inventory Value".
/// </summary>
codeunit 5232616 R_5899_CalculateInvtValue_EH
{
    [EventSubscriber(ObjectType::Report, Report::"Calculate Inventory Value", 'OnAfterInitItemJnlLine', '', false, false)]
    local procedure OnInsertItemJnlLineOnBeforeInsertVariantCode_FN(var ItemJournalLine: Record "Item Journal Line");
    var
        ItemJournalLineFunctions_LC: Codeunit "Item Journal Line Functions";
    begin
        // beterna CLI 30.10.19  
        ItemJournalLineFunctions_LC.ValidateVariantCode(ItemJournalLine);
    end;
}
