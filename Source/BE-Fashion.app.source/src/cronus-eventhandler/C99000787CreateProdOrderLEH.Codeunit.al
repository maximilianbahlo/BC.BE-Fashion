/// <summary>
/// Codeunit contains event subscribers for codeunit 99000787 "Create Prod. Order Lines".
/// </summary>
codeunit 5407625 C_99000787_CreateProdOrderL_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Create Prod. Order Lines", 'OnBeforeCopy', '', false, false)]
    local procedure OnBeforeCopy_FN(var ProductionOrder: Record "Production Order"; Direction: Option Forward,Backward; VariantCode: Code[10]; LetDueDateDecrease: Boolean; var ErrorOccured: Boolean; var IsHandled: Boolean)
    var
        CreateProdOrderLinesFunc_LC: Codeunit "Create Prod. Order Lines Func.";
    begin
        // beterna CLI 09.08.19
        CreateProdOrderLinesFunc_LC.Copy(ProductionOrder, Direction, VariantCode, LetDueDateDecrease, ErrorOccured, IsHandled);
    end;
}

