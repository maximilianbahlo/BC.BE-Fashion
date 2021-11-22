/// <summary>
/// Codeunit contains event subscribers for table 7321 "Warehouse Shipment Line".
/// Modules: [cronus-object-functions] [prepayment] [pmde] [value-added-services]
/// </summary>
codeunit 5232641 "BET FN T7321WarehouseShptLnEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Line", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDelete(var Rec: Record "Warehouse Shipment Line"; RunTrigger: Boolean)
    var
        WhseShptLineFunctions_LC: Codeunit "BET FN Warehouse Shpt Ln Funcs";
        PrepaymentFNMgt_LC: Codeunit "BET FN Prepayment Fashion Mgt";
        BETFNValueAddedServMgt_LC: Codeunit "BET FN Value Added Serv. Mgt.";
    begin
        if RunTrigger and (not Rec.IsTemporary) then begin
            // [cronus-object-functions] Delete package lines.
            WhseShptLineFunctions_LC.DeletePackageLines_FN(Rec);

            // [prepayment]
            PrepaymentFNMgt_LC.CallCheckAllowDeleteWhseShipmentForLine(Rec);

            // [value-added-services]
            BETFNValueAddedServMgt_LC.TraceWhseShptLineOnDelete(Rec); // beterna FD 02.11.20211
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Line", 'OnAfterValidateEvent', 'Qty. to Ship', false, false)]
    local procedure OnAfterValidateQtytoShip(var Rec: Record "Warehouse Shipment Line"; var xRec: Record "Warehouse Shipment Line"; CurrFieldNo: Integer)
    var
        BETFNWarehouseShptLnFuncs: Codeunit "BET FN Warehouse Shpt Ln Funcs";

    begin
        // [cronus-object-functions] Calculate "Amount Qty. to Ship".
        BETFNWarehouseShptLnFuncs.UpdateAmountsToShip_FN(Rec);
        BETFNWarehouseShptLnFuncs.CheckQtyToShipEqualsPackageQty(Rec, xRec, CurrFieldNo);

    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Line", 'OnBeforeValidateEvent', 'Qty. to Ship (Base)', false, false)]
    local procedure OnBeforeValidateQtytoShipBase(var Rec: Record "Warehouse Shipment Line"; var xRec: Record "Warehouse Shipment Line"; CurrFieldNo: Integer)
    var
        WhseShptLineFunctions_LC: Codeunit "BET FN Warehouse Shpt Ln Funcs";
    begin
        // [cronus-object-functions]
        WhseShptLineFunctions_LC.CheckQtyPerUnitOfMeasure(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Line", 'OnBeforeValidateEvent', 'Variant Code', false, false)]
    local procedure OnBeforeValidateVariantCode(var Rec: Record "Warehouse Shipment Line"; var xRec: Record "Warehouse Shipment Line"; CurrFieldNo: Integer)
    var
        WhseShptLineFunctions_LC: Codeunit "BET FN Warehouse Shpt Ln Funcs";
    begin
        // [cronus-object-functions] Fill fashion attributes.
        WhseShptLineFunctions_LC.FillFNAttributesOnWhseShipLine(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Line", 'OnBeforeCreatePickDoc', '', false, false)]
    local procedure OnBeforeCreatePickDoc_FN(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; WarehouseShipmentHeader: Record "Warehouse Shipment Header"; HideValidationDialog: Boolean; var IsHandled: Boolean)
    var
        WhseShptLineFunctions_LC: Codeunit "BET FN Warehouse Shpt Ln Funcs";
    begin
        // [pmde] Call report with additional commit.
        WhseShptLineFunctions_LC.CreatePickDocFromWhseShpt_FN(WarehouseShipmentLine, WarehouseShipmentHeader, HideValidationDialog, IsHandled);
    end;

}

