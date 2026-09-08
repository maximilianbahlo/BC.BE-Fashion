/// <summary>
/// Codeunit contains event subscribers for codeunit 99000792 "Create Prod. Order from Sale".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407626 "BET FN C99000792CrtProdOrdFSEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Create Prod. Order from Sale", OnCreateProdOrderOnAfterProdOrderInsert, '', false, false)]
    local procedure CreateProdOrderFromSale_OnCreateProdOrderOnAfterProdOrderInsert(var ProductionOrder: Record "Production Order")
    var
        CreateProdOrderfromFunc_LC: Codeunit "BET FN Crt Prod Ord Frm Func";
    begin
        // [cronus-object-functions] Fill "Starting Time"/ "Ending Time".
        CreateProdOrderfromFunc_LC.FillTimeStampsOnProductionOrder(ProductionOrder);
    end;
}

