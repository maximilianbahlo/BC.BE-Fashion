/// <summary>
/// Codeunit contains event subscribers for codeunit 333 "Req. Wksh.-Make Order".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407886 "C_333_Req.Wksh.-MakeOrder_EH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Req. Wksh.-Make Order", 'OnAfterInitPurchOrderLine', '', false, false)]
    local procedure OnAfterInitPurchOrderLine_FN(var PurchaseLine: Record "Purchase Line"; RequisitionLine: Record "Requisition Line")
    var
        ReqWkshMakeOrderFcts_LC: Codeunit "Req. Wksh.-Make Order Fcts.";
    begin
        // [cronus-object-functions] FN-Felder füllen in COD333 Req. Wksh.-Make Order InitPurchOrderLine().
        ReqWkshMakeOrderFcts_LC.FillFNFieldsInInitPurchOrderLine(PurchaseLine, RequisitionLine);
    end;
}

