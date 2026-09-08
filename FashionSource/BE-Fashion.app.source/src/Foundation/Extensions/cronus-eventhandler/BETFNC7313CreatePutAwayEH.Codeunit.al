/// <summary>
/// Codeunit contains event subscribers for codeunit 7313 "BET FN Create Put-away".
/// Modules: [cronus-object-functions] 
/// </summary>
codeunit 5407853 "BET FN C7313CreatePutAwayEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Create Put-away", OnBeforeWhseActivLineInsert, '', false, false)]
    local procedure CreatePutAway_OnBeforeWhseActivLineInsert(var WarehouseActivityLine: Record "Warehouse Activity Line"; PostedWhseRcptLine: Record "Posted Whse. Receipt Line")
    var
        WhseActivLineFunctions_LC: Codeunit "BET FN Whse Activity Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields in WarehouseActivityLine.
        WhseActivLineFunctions_LC.FillFNFieldsInWarehouseActivityLine(WarehouseActivityLine, PostedWhseRcptLine);
    end;
}

