codeunit 5232616 R_5899_CalculateInvtValue_EH
{
    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Report, 5899, 'OnInsertItemJnlLineOnBeforeInsertVariantCode_FN', '', false, false)]
    local procedure OnInsertItemJnlLineOnBeforeInsertVariantCode_FN(var ItemJnlLine: Record "Item Journal Line"; VariantCode2: Code[10]; var IsHandled: Boolean);
    var
        ItemJournalLineFunctions_LC: Codeunit "Item Journal Line Functions";
    begin
        // beterna CLI 30.10.19  
        // beterna SKe 13.02.2020 #todo BC 16 Variant Code validieren in neuem Event OnAfterInitItemJnlLine()  
        ItemJournalLineFunctions_LC.ValidateVariantCode_FN(ItemJnlLine, VariantCode2, IsHandled);
    end;
}
