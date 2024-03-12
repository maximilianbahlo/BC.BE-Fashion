/// <summary>
/// Codeunit contains event subscribers for table 7317 "Warehouse Receipt Line".
/// Modules: [cronus-object-functions] 
/// </summary>
codeunit 5232640 "BET FN T7317WarehouseRcptLnEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Warehouse Receipt Line", OnBeforeValidateEvent, 'Variant Code', false, false)]
    local procedure OnBeforeValidateVariantCode(var Rec: Record "Warehouse Receipt Line"; var xRec: Record "Warehouse Receipt Line"; CurrFieldNo: Integer)
    var
        WhseRcptLineFunctions_LC: Codeunit "BET FN Warehouse Rcpt Ln Funcs";
    begin
        // [cronus-object-functions] 
        WhseRcptLineFunctions_LC.OnBeforeValidateVariantCode_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Receipt Line", OnBeforeValidateEvent, 'Item No.', false, false)]
    local procedure OnBeforeValidateItemNo(var Rec: Record "Warehouse Receipt Line"; var xRec: Record "Warehouse Receipt Line"; CurrFieldNo: Integer)
    var
        WhseRcptLineFunctions_LC: Codeunit "BET FN Warehouse Rcpt Ln Funcs";
    begin
        // [cronus-object-functions] 
        WhseRcptLineFunctions_LC.OnBeforeValidateItemNo_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Receipt Line", OnBeforeValidateEvent, 'Qty. to Receive', false, false)]
    local procedure OnBeforeValidateQtytoReceive(var Rec: Record "Warehouse Receipt Line"; var xRec: Record "Warehouse Receipt Line"; CurrFieldNo: Integer)
    var
        WhseRcptLineFunctions_LC: Codeunit "BET FN Warehouse Rcpt Ln Funcs";
    begin
        // [cronus-object-functions] 
        WhseRcptLineFunctions_LC.OnBeforeValidateQtytoReceive_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Receipt Line", OnAfterValidateEvent, 'Qty. to Receive', false, false)]
    local procedure OnAfterValidateQtytoReceive(var Rec: Record "Warehouse Receipt Line"; var xRec: Record "Warehouse Receipt Line"; CurrFieldNo: Integer)
    var
        WhseRcptLineFunctions_LC: Codeunit "BET FN Warehouse Rcpt Ln Funcs";
    begin
        // [cronus-object-functions] 
        WhseRcptLineFunctions_LC.OnAfterValidateQtytoReceive_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Receipt Line", OnBeforeOverReceiptProcessing, '', false, false)]
    local procedure OnBeforeOverReceiptProcessing(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; var Result: Boolean; var IsHandled: Boolean; xWarehouseReceiptLine: Record "Warehouse Receipt Line");
    begin
        // don't use BC OverReceipt error message
        Result := false;
        IsHandled := true;
    end;

}

