codeunit 5407625 C_99000787_CreateProdOrderL_EH
{
    // beterna CLI 26.07.19 Objekt erstellt
    // beterna CLI 09.08.19 Subscriber für Event aus zukünftigem Release angepasst


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Create Prod. Order Lines", 'OnBeforeCopy', '', false, false)]
    local procedure OnBeforeCopy_FN(var ProductionOrder: Record "Production Order"; Direction: Option Forward,Backward; VariantCode: Code[10]; LetDueDateDecrease: Boolean; var ErrorOccured: Boolean; var IsHandled: Boolean)
    var
        CreateProdOrderLinesFunc_LC: Codeunit "Create Prod. Order Lines Func.";
    begin
        // beterna CLI 09.08.19
        CreateProdOrderLinesFunc_LC.Copy(ProductionOrder, Direction, VariantCode, LetDueDateDecrease, ErrorOccured, IsHandled);
    end;
}

