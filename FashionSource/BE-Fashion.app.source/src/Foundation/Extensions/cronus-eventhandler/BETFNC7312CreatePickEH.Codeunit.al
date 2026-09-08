/// <summary>
/// Codeunit contains event subscribers for codeunit 7312 "Create Pick".
/// Modules: [cronus-object-functions] [pmde] 
/// </summary>
codeunit 5407755 "BET FN C7312CreatePickEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Create Pick", OnCreateTempActivityLineOnAfterTransferFrom, '', false, false)]
    local procedure CreatePick_OnCreateTempActivityLineOnAfterTransferFrom(var TempWarehouseActivityLine: Record "Warehouse Activity Line" temporary)
    var
        WhseActivLineFunctions_LC: Codeunit "BET FN Whse Activity Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields.
        WhseActivLineFunctions_LC.FillFNFieldsInTempActivityLine(TempWarehouseActivityLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Create Pick", OnAfterCreateWhseDocument, '', false, false)]
    local procedure CreatePick_OnAfterCreateWhseDocument(var FirstWhseDocNo: Code[20]; var LastWhseDocNo: Code[20]; CreatePickParameters: Record "Create Pick Parameters" temporary)
    var
        WhseActivLineFunctions_LC: Codeunit "BET FN Whse Activity Ln Funcs";
    begin
        //WhseActivLineFunctions_LC.OnBeforeWhseActivHeaderInsert(FirstWhseDocNo, LastWhseDocNo);
        WhseActivLineFunctions_LC.OnBeforeWhseActivHeaderInsert2(FirstWhseDocNo, LastWhseDocNo, CreatePickParameters);
    end;
}

