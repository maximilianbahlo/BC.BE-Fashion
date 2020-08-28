/// <summary>
/// Codeunit contains event subscribers for table 6651 "Return Shipment Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407646 T_6651_ReturnShipmentLine_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Return Shipment Line", 'OnBeforeValidateEvent', 'Vendor Item No.', false, false)]
    local procedure OnBeforeValidateVendorItemNo(var Rec: Record "Return Shipment Line"; var xRec: Record "Return Shipment Line"; CurrFieldNo: Integer)
    var
        ReturnShipmentLineFunctions_LC: Codeunit "Return Shipment Line Functions";
    begin
        // [cronus-object-functions]
        ReturnShipmentLineFunctions_LC.SetVendorItemNoToUppercase(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Shipment Line", 'OnAfterCopyFieldsFromReturnShipmentLine', '', false, false)]
    local procedure OnAfterCopyFieldsFromReturnShipmentLine(var ReturnShipmentLine: Record "Return Shipment Line"; var PurchaseLine: Record "Purchase Line")
    var
        ReturnShipmentLineFunctions_LC: Codeunit "Return Shipment Line Functions";
    begin
        // [cronus-object-functions] Copy FN fields from ReturnShipmentLine to PurchaseLine.
        ReturnShipmentLineFunctions_LC.FillFNFieldsFromReturnShipmentLine(ReturnShipmentLine, PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Shipment Line", 'OnInsertInvLineFromRetShptLineOnBeforeValidatePurchaseLine', '', false, false)]
    local procedure OnInsertInvLineFromRetShptLineOnBeforeValidatePurchaseLine(var ReturnShipmentLine: Record "Return Shipment Line"; var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    var
        ReturnShipmentLineFunctions_LC: Codeunit "Return Shipment Line Functions";
    begin
        // [cronus-object-functions] Calc outstanding quantitiy for invoice line.
        ReturnShipmentLineFunctions_LC.CalcQtyForInvoiceLince(ReturnShipmentLine, PurchaseLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Shipment Line", 'OnBeforeInsertInvLineFromRetShptLine', '', false, false)]
    local procedure OnBeforeInsertInvLineFromRetShptLine(var PurchLine: Record "Purchase Line"; var PurchOrderLine: Record "Purchase Line"; var ReturnShipmentLine: Record "Return Shipment Line"; var IsHandled: Boolean)
    var
        ReturnShipmentLineFunctions_LC: Codeunit "Return Shipment Line Functions";
    begin
        // [cronus-object-functions] Check if invoice line should be inserted.
        ReturnShipmentLineFunctions_LC.CheckIfInvoiceLineShouldBeInserted(PurchLine, PurchOrderLine, ReturnShipmentLine, IsHandled);
    end;
}

