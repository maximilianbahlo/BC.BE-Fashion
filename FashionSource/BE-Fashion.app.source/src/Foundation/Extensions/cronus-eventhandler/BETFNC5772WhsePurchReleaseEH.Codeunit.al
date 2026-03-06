/// <summary>
/// Codeunit contains event subscribers for codeunit 5772 "Whse.-Purch. Release".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407854 "BET FN C5772WhsePurchReleaseEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Purch. Release", OnBeforeCreateWhseRequest, '', false, false)]
    local procedure OnBeforeCreateWhseRequest_FN(var WhseRqst: Record "Warehouse Request"; var PurchHeader: Record "Purchase Header"; var PurchLine: Record "Purchase Line")
    var
        WarehouseRequestFunctions_LC: Codeunit "BET FN Warehouse Request Funcs";
    begin
        // [cronus-object-functions] Fill "Currency Code" in WhseRqst.
        WarehouseRequestFunctions_LC.InsertCurrencyCodeFromPurchHeader(WhseRqst, PurchHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Purch. Release", OnBeforeRelease, '', false, false)]
    local procedure OnBeforeRelease(var PurchaseHeader: Record "Purchase Header")
    var
        WarehouseRequestFunctions_LC: Codeunit "BET FN Warehouse Request Funcs";
    begin
        // [cronus-object-functions] Delete WhseRqst.
        WarehouseRequestFunctions_LC.DeleteExistingWhseRqstByPurchase(PurchaseHeader);
    end;


}

