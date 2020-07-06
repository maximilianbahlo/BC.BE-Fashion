codeunit 5407646 T_6651_ReturnShipmentLine_EH
{
    // beterna KWE 02.09.2019 - angelegt
    // beterna KWE 07.01.2020 - Events aus bc15cu2 übernommen


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Shipment Line", 'OnBeforeValidateEvent', 'Vendor Item No.', false, false)]
    local procedure OnBeforeValidateVendorItemNo(var Rec: Record "Return Shipment Line"; var xRec: Record "Return Shipment Line"; CurrFieldNo: Integer)
    var
        ReturnShipmentLineFunctions_LC: Codeunit "Return Shipment Line Functions";
    begin
        // beterna KWE 02.09.2019
        ReturnShipmentLineFunctions_LC.OnBeforeValidateVendorItemNo_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Shipment Line", 'OnAfterCopyFieldsFromReturnShipmentLine', '', false, false)]
    local procedure OnAfterCopyFieldsFromReturnShipmentLine(var ReturnShipmentLine: Record "Return Shipment Line"; var PurchaseLine: Record "Purchase Line")
    var
        ReturnShipmentLineFunctions_LC: Codeunit "Return Shipment Line Functions";
    begin
        // beterna KWE 02.09.2019
        ReturnShipmentLineFunctions_LC.OnAfterCopyFieldsFromReturnShipmentLine_FN(ReturnShipmentLine, PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Shipment Line", 'OnInsertInvLineFromRetShptLineOnBeforeValidatePurchaseLine', '', false, false)]
    local procedure OnInsertInvLineFromRetShptLineOnBeforeValidatePurchaseLine(var ReturnShipmentLine: Record "Return Shipment Line"; var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    var
        ReturnShipmentLineFunctions_LC: Codeunit "Return Shipment Line Functions";
    begin
        // beterna KWE 02.09.2019
        ReturnShipmentLineFunctions_LC.OnInsertInvLineFromRetShptLineOnBeforeValidatePurchaseLine_FN(ReturnShipmentLine, PurchaseLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Shipment Line", 'OnBeforeInsertInvLineFromRetShptLine', '', false, false)]
    local procedure OnBeforeInsertInvLineFromRetShptLine(var PurchLine: Record "Purchase Line"; var PurchOrderLine: Record "Purchase Line"; var ReturnShipmentLine: Record "Return Shipment Line"; var IsHandled: Boolean)
    var
        ReturnShipmentLineFunctions_LC: Codeunit "Return Shipment Line Functions";
    begin
        // beterna KWE 02.09.2019
        ReturnShipmentLineFunctions_LC.OnBeforeInsertInvLineFromRetShptLine_FN(PurchLine, PurchOrderLine, ReturnShipmentLine, IsHandled);
    end;
}

