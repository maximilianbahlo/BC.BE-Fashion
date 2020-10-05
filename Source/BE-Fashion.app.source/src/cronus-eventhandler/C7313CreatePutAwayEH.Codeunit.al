/// <summary>
/// Codeunit contains event subscribers for codeunit 7313 "Create Put-away".
/// Modules: [cronus-object-functions] 
/// </summary>
codeunit 5407853 C_7313_CreatePutAway_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Create Put-away", 'OnBeforeWhseActivLineInsert', '', false, false)]
    local procedure OnBeforeWhseActivLineInsert(var WarehouseActivityLine: Record "Warehouse Activity Line"; PostedWhseRcptLine: Record "Posted Whse. Receipt Line")
    var
        WhseActivLineFunctions_LC: Codeunit "Whse.Activ.-Line Functions";
    begin
        // [cronus-object-functions] Fill FN fields in WarehouseActivityLine.
        WhseActivLineFunctions_LC.FillFNFieldsInWhseActivLine(WarehouseActivityLine, PostedWhseRcptLine);
    end;
}

