/// <summary>
/// Codeunit contains event subscribers for codeunit 333 "Req. Wksh.-Make Order".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407886 "BET FN C333ReqWkshMakeOrderEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Req. Wksh.-Make Order", OnAfterInitPurchOrderLine, '', false, false)]
    local procedure ReqWkshMakeOrder_OnAfterInitPurchOrderLine(var PurchaseLine: Record "Purchase Line"; RequisitionLine: Record "Requisition Line")
    var
        ReqWkshMakeOrderFcts_LC: Codeunit "BET FN Req Wksh Make Ord Funcs";
    begin
        // [cronus-object-functions]Fill fashion fields inCOD333 Req. Wksh.-Make Order InitPurchOrderLine().
        ReqWkshMakeOrderFcts_LC.FillFNFieldsInInitPurchOrderLine(PurchaseLine, RequisitionLine);
    end;
}

