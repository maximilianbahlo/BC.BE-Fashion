/// <summary>
/// Codeunit contains event subscribers for table 5766 "Warehouse Activity Header".
/// </summary>
codeunit 5407789 "BET FN T5766WhseActivHdrEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Activity Header", OnAfterDeleteWhseActivHeader, '', false, false)]
    local procedure WarehouseActivityHeader_OnAfterDeleteWhseActivHeader(var WarehouseActivityHeader: Record "Warehouse Activity Header")
    var
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
    begin
        // [cronus-object-functions] Delete whse requests.
        WMSManagementFunctions_LC.DeleteWhseActivRequest_FN(WarehouseActivityHeader);
    end;

}

