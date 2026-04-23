/// <summary>
/// Codeunit contains event subscribers for table 7320 "Warehouse Shipment Header".
/// Modules: [cronus-object-functions] [customer-block] [prepayment] [pmde] [value-added-services]
/// </summary>
codeunit 5407807 "BET FN T7320WarehouseShptHdrEH"
{
    Access = Public;
    Permissions = tabledata "BET FN Package Header" = r;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Header", OnAfterValidateEvent, "BET FN Customer Block Rsn Code", false, false)]
    local procedure OnAfterValidateWhseShptBlockReason_FN(var Rec: Record "Warehouse Shipment Header"; var xRec: Record "Warehouse Shipment Header"; CurrFieldNo: Integer)
    var
        CustomerBlockReasonMgt_LC: Codeunit "BET FN Customer Block Rsn Mgt";
    begin
        // [customer-block] Create change log entry.
        CustomerBlockReasonMgt_LC.CreateChangeLogEntryForWhseShipHeader(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Header", OnAfterValidateEvent, "Location Code", false, false)]
    local procedure OnAfterValidateLocationCode_FN(var Rec: Record "Warehouse Shipment Header"; var xRec: Record "Warehouse Shipment Header"; CurrFieldNo: Integer)
    var
        WhseShpmtHeaderFunctions_LC: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        // [cronus-object-functions]
        WhseShpmtHeaderFunctions_LC.GetPickingZone_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Header", OnAfterValidateEvent, "Assigned User ID", false, false)]
    local procedure OnAfterValidateAssignedUserID_FN(var Rec: Record "Warehouse Shipment Header"; var xRec: Record "Warehouse Shipment Header"; CurrFieldNo: Integer)
    var
        WhseShpmtHeaderFunctions_LC: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        WhseShpmtHeaderFunctions_LC.UpdateWhsShptLines_FN(Rec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Header", OnAfterValidateEvent, "Shipping Agent Code", false, false)]
    local procedure OnAfterValidateShippingAgentCode(var Rec: Record "Warehouse Shipment Header"; var xRec: Record "Warehouse Shipment Header"; CurrFieldNo: Integer)
    var
        PackageHeader_LT: Record "BET FN Package Header";
    begin
        // [cronus-object-functions] Update packages.
        PackageHeader_LT.UpdatePackageFieldsFromWhseShipment(Rec, Rec.FieldNo(Rec."Shipping Agent Code"));
        PackageHeader_LT.UpdatePackageFieldsFromWhseShipment(Rec, Rec.FieldNo(Rec."Shipping Agent Service Code"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Header", OnBeforeValidateEvent, "Shipping Agent Service Code", false, false)]
    local procedure OnBeforeValidateShippingAgentServiceCode(var Rec: Record "Warehouse Shipment Header"; var xRec: Record "Warehouse Shipment Header"; CurrFieldNo: Integer)
    var
        PackageHeader_LT: Record "BET FN Package Header";
    begin
        // [cronus-object-functions] Update packages.
        PackageHeader_LT.UpdatePackageFieldsFromWhseShipment(Rec, Rec.FieldNo(Rec."Shipping Agent Service Code"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Header", OnAfterDeleteEvent, '', false, false)]
    local procedure OnAfterDelete(var Rec: Record "Warehouse Shipment Header"; RunTrigger: Boolean)
    var
        PrepaymentFNMgt_LC: Codeunit "BET FN Prepayment Fashion Mgt";
        WhseShpmtHeaderFunctions_LC: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        if RunTrigger and (not Rec.IsTemporary()) then begin
            // [prepayment]
            PrepaymentFNMgt_LC.CallCheckAllowDeleteWhseShipment(Rec);

            // [cronus-object-functions] Delete packages.
            WhseShpmtHeaderFunctions_LC.DeletePackages_FN(Rec);
            WhseShpmtHeaderFunctions_LC.DeleteWhseShipFreightCost_FN(Rec);

            // [pmde] Delete warehouse activity headers.
            WhseShpmtHeaderFunctions_LC.DeleteWarehouseActivityHeaders(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Header", OnBeforeInsertEvent, '', false, false)]
    local procedure OnBeforeInsert(var Rec: Record "Warehouse Shipment Header"; RunTrigger: Boolean)
    var
        WhseShpmtHeaderFunctions_LC: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        if RunTrigger and (not Rec.IsTemporary()) then
            // [cronus-object-functions]
            WhseShpmtHeaderFunctions_LC.GetPickingZone_FN(Rec);

    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Header", OnAfterValidateEvent, "BET FN Picking Type", false, false)]
    local procedure OnAfterValidatePickingType(var Rec: Record "Warehouse Shipment Header"; var xRec: Record "Warehouse Shipment Header"; CurrFieldNo: Integer)
    var
        WhseShpmtHeaderFunctions_LC: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        WhseShpmtHeaderFunctions_LC.OnAfterValidatePickingType_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Header", OnBeforeWhseShptLineDelete, '', false, false)]
    local procedure OnBeforeWhseShptLineDelete(var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    var
        BETFNValueAddedServMgt: Codeunit "BET FN Value Added Serv. Mgt.";
    begin
        // [value-added-services]
        BETFNValueAddedServMgt.TraceWhseShptLineOnDelete(WarehouseShipmentLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Header", OnAfterDeleteRelatedLines, '', false, false)]
    local procedure OnAfterDeleteRelatedLines(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; xWarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        BETFNValueAddedServMgt: Codeunit "BET FN Value Added Serv. Mgt.";
    begin
        BETFNValueAddedServMgt.TraceWhseShptHeaderOnDelete(WarehouseShipmentHeader);
    end;
}

