/// <summary>
/// Codeunit contains event subscribers for codeunit 5771 "Whse.-Sales Release".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5232602 "BET FN C5771WhseSalesReleaseEH"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Sales Release", OnBeforeRelease, '', false, false)]
    local procedure WhseSalesRelease_OnBeforeRelease(var SalesHeader: Record "Sales Header")
    var
        WarehouseRequestFunctions_LC: Codeunit "BET FN Warehouse Request Funcs";
    begin
        // [cronus-object-functions] Delete WhseRqst.
        WarehouseRequestFunctions_LC.DeleteExistingWhseRqstBySales(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Sales Release", OnBeforeCreateWhseRequest, '', false, false)]
    local procedure WhseSalesRelease_OnBeforeCreateWhseRequest(var WhseRqst: Record "Warehouse Request"; var SalesHeader: Record "Sales Header")
    var
        WarehouseRequestFunctions_LC: Codeunit "BET FN Warehouse Request Funcs";
    begin
        WarehouseRequestFunctions_LC.InsertBillToInfoFromSalesHeader(WhseRqst, SalesHeader);
    end;
}
