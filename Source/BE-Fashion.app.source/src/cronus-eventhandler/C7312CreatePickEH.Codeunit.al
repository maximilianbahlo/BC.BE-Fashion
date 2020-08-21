/// <summary>
/// Codeunit contains event subscribers for codeunit 7312 "Create Pick".
/// </summary>
codeunit 5407755 C_7312_CreatePick_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Create Pick", 'OnCreateTempActivityLineOnAfterTransferFrom', '', false, false)]
    local procedure OnCreateTempActivityLineOnAfterTransferFrom_FN(var TempWarehouseActivityLine: Record "Warehouse Activity Line" temporary)
    var
        WhseActivLineFunctions_LC: Codeunit "Whse.Activ.-Line Functions";
    begin
        // beterna CLI 17.07.19
        WhseActivLineFunctions_LC.OnCreateTempActivityLine_FN(TempWarehouseActivityLine);
    end;
}

