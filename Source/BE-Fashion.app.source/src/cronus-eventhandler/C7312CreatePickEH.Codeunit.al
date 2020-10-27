/// <summary>
/// Codeunit contains event subscribers for codeunit 7312 "Create Pick".
/// Modules: [cronus-object-functions] [pmde] 
/// </summary>
codeunit 5407755 C_7312_CreatePick_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Create Pick", 'OnCreateTempActivityLineOnAfterTransferFrom', '', false, false)]
    local procedure OnCreateTempActivityLineOnAfterTransferFrom_FN(var TempWarehouseActivityLine: Record "Warehouse Activity Line" temporary)
    var
        WhseActivLineFunctions_LC: Codeunit "Whse.Activ.-Line Functions";
    begin
        // [cronus-object-functions] Fill FN fields.
        WhseActivLineFunctions_LC.FillFNFieldsInTempActivityLine(TempWarehouseActivityLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, 7312, 'OnAfterCreateWhseDocument', '', false, false)]
    local procedure OnAfterCreateWhseDocument(var FirstWhseDocNo: Code[20]; var LastWhseDocNo: Code[20])
    var
        WhseActivLineFunctions_LC: Codeunit "Whse.Activ.-Line Functions";
    begin
        // [pmde] beterna SFI 14.04.20
        WhseActivLineFunctions_LC.OnBeforeWhseActivHeaderInsert(FirstWhseDocNo, LastWhseDocNo);
    end;
}

