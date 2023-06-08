/// <summary>
/// Codeunit contains event subscribers for table 7318 "Posted Whse. Receipt Header".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407784 "BET FN T7318PstdWhseRcptHdrEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Posted Whse. Receipt Header", "OnBeforeErrorIfUserIsNotWhseEmployee", '', false, false)]
    local procedure OnBeforeErrorIfUserIsNotWhseEmployee(LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
    begin
        // [cronus-object-functions] 
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Posted Whse. Receipt Header", "OnInsertOnBeforeTestWhseReceiptNos", '', false, false)]
    local procedure OnInsertOnBeforeTestWhseReceiptNos(WarehouseSetup: Record "Warehouse Setup"; var IsHandled: Boolean)
    var
        PostedWhseRcptHeaderFcts_LC: Codeunit "BET FN Pstd WhseRcpt Hdr Funcs";
    begin
        // [cronus-object-functions] 
        PostedWhseRcptHeaderFcts_LC.TestPostedWhseReceiptNos(WarehouseSetup, IsHandled);
    end;
}

