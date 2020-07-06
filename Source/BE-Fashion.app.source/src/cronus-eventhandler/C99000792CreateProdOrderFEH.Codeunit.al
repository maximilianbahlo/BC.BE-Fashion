codeunit 5407626 C_99000792_CreateProdOrderF_EH
{
    // beterna CLI 29.07.19 Objekt angelegt, Code-Isolierung: FN-Code aus COD99000792 ausgelagert
    // beterna CLI 13.09.2019 - EventFunction in Subscriber OnAfterInitProdOrder_FN nach Upgrade auf BC140CU3 angepasst


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Create Prod. Order from Sale", 'OnCreateProdOrderOnAfterProdOrderInsert', '', false, false)]
    local procedure OnAfterInitProdOrder_FN(var ProductionOrder: Record "Production Order")
    var
        CreateProdOrderfromFunc_LC: Codeunit "Create Prod. Order from Func.";
    begin
        // beterna CLI 29.07.19
        CreateProdOrderfromFunc_LC.OnAfterInitProdOrder_FN(ProductionOrder);
    end;
}

