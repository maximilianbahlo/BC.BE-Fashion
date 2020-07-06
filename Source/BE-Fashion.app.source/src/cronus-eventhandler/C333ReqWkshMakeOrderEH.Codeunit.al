codeunit 5407886 "C_333_Req.Wksh.-MakeOrder_EH"
{
    // beterna KWE 15.07.2019 - angelegt
    // beterna CLI 13.09.2019 - EventFunction in Subscriber OnAfterInitPurchOrderLine_FN nach Upgrade auf BC140CU3 angepasst


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Req. Wksh.-Make Order", 'OnAfterInitPurchOrderLine', '', false, false)]
    local procedure OnAfterInitPurchOrderLine_FN(var PurchaseLine: Record "Purchase Line"; RequisitionLine: Record "Requisition Line")
    var
        ReqWkshMakeOrderFcts_LC: Codeunit "Req. Wksh.-Make Order Fcts.";
    begin
        // beterna KWE 15.07.2019
        // FN-Felder füllen in COD333 Req. Wksh.-Make Order InitPurchOrderLine()
        ReqWkshMakeOrderFcts_LC.FillFNFieldsInInitPurchOrderLine(PurchaseLine, RequisitionLine);
    end;
}

