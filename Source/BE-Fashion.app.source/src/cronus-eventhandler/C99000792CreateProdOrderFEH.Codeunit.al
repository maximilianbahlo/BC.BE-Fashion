/// <summary>
/// Codeunit contains event subscribers for codeunit 99000792 "Create Prod. Order from Sale".
/// </summary>
codeunit 5407626 C_99000792_CreateProdOrderF_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Create Prod. Order from Sale", 'OnCreateProdOrderOnAfterProdOrderInsert', '', false, false)]
    local procedure OnAfterInitProdOrder_FN(var ProductionOrder: Record "Production Order")
    var
        CreateProdOrderfromFunc_LC: Codeunit "Create Prod. Order from Func.";
    begin
        // beterna CLI 29.07.19
        CreateProdOrderfromFunc_LC.OnAfterInitProdOrder_FN(ProductionOrder);
    end;
}

