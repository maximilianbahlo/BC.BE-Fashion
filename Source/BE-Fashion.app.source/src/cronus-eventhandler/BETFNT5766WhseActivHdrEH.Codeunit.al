/// <summary>
/// Codeunit contains event subscribers for table 5766 "Warehouse Activity Header".
/// </summary>
codeunit 5407789 "BET FN T5766WhseActivHdrEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Warehouse Activity Header", "OnBeforeErrorIfUserIsNotWhseEmployee", '', false, false)]
    local procedure OnBeforeErrorIfUserIsNotWhseEmployee(LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
    begin
        // [cronus-object-functions]
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Activity Header", "OnBeforeGetUserLocation", '', false, false)]
    local procedure OnBeforeGetUserLocation(var LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
    begin
        // [cronus-object-functions]
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Activity Header", "OnAfterDeleteWhseActivHeader", '', false, false)]
    local procedure OnAfterDeleteWhseActivHeader(var WarehouseActivityHeader: Record "Warehouse Activity Header")
    var
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
    begin
        // [cronus-object-functions] Delete whse requests.
        WMSManagementFunctions_LC.DeleteWhseActivRequest_FN(WarehouseActivityHeader);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Activity Header", "OnBeforeInsertEvent", '', false, false)]
    local procedure OnBeforeInsert(var Rec: Record "Warehouse Activity Header"; RunTrigger: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
    begin
        if RunTrigger then
            // [cronus-object-functions] Fill creation fields.
            WMSManagementFunctions_LC.FillCreatedFields(Rec);
    end;
}

