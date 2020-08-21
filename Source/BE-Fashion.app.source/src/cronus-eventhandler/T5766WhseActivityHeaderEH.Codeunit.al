/// <summary>
/// Codeunit contains event subscribers for table 5766 "Warehouse Activity Header".
/// </summary>
codeunit 5407789 T_5766_WhseActivityHeader_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Warehouse Activity Header", 'OnBeforeErrorIfUserIsNotWhseEmployee', '', false, false)]
    local procedure OnBeforeErrorIfUserIsNotWhseEmployee(LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 15.05.19
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Activity Header", 'OnBeforeGetUserLocation', '', false, false)]
    local procedure OnBeforeGetUserLocation(var LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 15.05.19
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Activity Header", 'OnAfterDeleteWhseActivHeader', '', false, false)]
    local procedure OnAfterDeleteWhseActivHeader(var WarehouseActivityHeader: Record "Warehouse Activity Header")
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna KWE 20.08.2019
        WMSManagementFunctions_LC.DeleteWhseActivRequest_FN(WarehouseActivityHeader);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Activity Header", 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsert(var Rec: Record "Warehouse Activity Header"; RunTrigger: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna KWE 20.08.2019
        if RunTrigger then
            WMSManagementFunctions_LC.OnBeforeInsert_FN(Rec);
    end;
}

