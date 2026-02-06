namespace BeTerna.Fashion.Test.Warehouse;

using Microsoft.Warehouse.Document;
/// <summary>
/// This codeunit provides a library for package related functionality.
/// 
/// [FEATURE] [item-request]
/// </summary>
codeunit 92021 "BET FN Library - Package"
{
    Access = Public;

    /// <summary>
    /// Propose quantities for manual package without confirm.
    /// </summary>
    /// <param name="WarehouseShipmentHeader"></param>
    procedure ProposeQuantitiesForManualPackage(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        BETFNGeneralScanMgt: Codeunit "BET FN General Scan Mgt";
    begin
        BETFNGeneralScanMgt.PropposalQtyManualPackage(WarehouseShipmentHeader, false);
    end;

    /// <summary>
    /// Create Manual Package For Whse Shipment without confirm and Package Label.
    /// </summary>
    /// <param name="WarehouseShipmentHeader"></param>
    procedure CreateManualPackageForWhseShipment(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        BETFNGeneralScanMgt: Codeunit "BET FN General Scan Mgt";
    begin
        BETFNGeneralScanMgt.CreateManualPackage(WarehouseShipmentHeader, false, false);
    end;
}