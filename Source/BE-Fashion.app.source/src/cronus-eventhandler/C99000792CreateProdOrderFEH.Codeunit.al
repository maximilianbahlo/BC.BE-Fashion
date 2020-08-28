/// <summary>
/// Codeunit contains event subscribers for codeunit 99000792 "Create Prod. Order from Sale".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407626 C_99000792_CreateProdOrderF_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Create Prod. Order from Sale", 'OnCreateProdOrderOnAfterProdOrderInsert', '', false, false)]
    local procedure OnAfterInitProdOrder_FN(var ProductionOrder: Record "Production Order")
    var
        CreateProdOrderfromFunc_LC: Codeunit "Create Prod. Order from Func.";
    begin
        // [cronus-object-functions] Fill "Starting Time"/ "Ending Time".
        CreateProdOrderfromFunc_LC.FillTimeStampsOnProductionOrder(ProductionOrder);
    end;
}

