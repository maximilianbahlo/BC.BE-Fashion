/// <summary>
/// Codeunit contains event subscribers for table 7318 "Posted Whse. Receipt Header".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407784 T_7318_PostedWhseRcptHeader_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Posted Whse. Receipt Header", 'OnBeforeErrorIfUserIsNotWhseEmployee', '', false, false)]
    local procedure OnBeforeErrorIfUserIsNotWhseEmployee(LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // [cronus-object-functions] 
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Posted Whse. Receipt Header", 'OnInsertOnBeforeTestWhseReceiptNos', '', false, false)]
    local procedure OnInsertOnBeforeTestWhseReceiptNos(WarehouseSetup: Record "Warehouse Setup"; var IsHandled: Boolean)
    var
        PostedWhseRcptHeaderFcts_LC: Codeunit "Posted Whse Rcpt Header Fcts.";
    begin
        // [cronus-object-functions] 
        PostedWhseRcptHeaderFcts_LC.TestPostedWhseReceiptNos(WarehouseSetup, IsHandled);
    end;
}

