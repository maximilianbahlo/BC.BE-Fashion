/// <summary>
/// Codeunit contains event subscribers for codeunit 5772 "Whse.-Purch. Release".
/// </summary>
codeunit 5407854 C_5772_WhsePurchRelease_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Purch. Release", 'OnBeforeCreateWhseRequest', '', false, false)]
    local procedure OnBeforeCreateWhseRequest_FN(var WhseRqst: Record "Warehouse Request"; PurchHeader: Record "Purchase Header"; PurchLine: Record "Purchase Line")
    var
        WarehouseRequestFunctions_LC: Codeunit "Warehouse Request Functions";
    begin
        // beterna CLI 25.02.19
        WarehouseRequestFunctions_LC.InsertCurrencyCodeFromPurchHeader(WhseRqst, PurchHeader);
    end;
}

