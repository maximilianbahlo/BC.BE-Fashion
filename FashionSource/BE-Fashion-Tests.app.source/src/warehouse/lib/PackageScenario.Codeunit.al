namespace BeTerna.Fashion.Test.Warehouse;

using Microsoft.Warehouse.Document;
/// <summary>
/// This codeunit provides a library for package related functionality.
/// 
/// [FEATURE] [item-request]
/// </summary>
codeunit 92021 PackageScenario
{
    Access = Public;

    var
        WarehouseHelper: Codeunit "WarehouseHelper";

    /// <summary>
    /// Propose quantities for manual package without confirm.
    /// </summary>
    /// <param name="WarehouseShipmentHeader"></param>
    procedure ProposeQuantitiesForManualPackage(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    begin
        WarehouseHelper.ProposeQuantitiesForManualPackage(WarehouseShipmentHeader);
    end;

    /// <summary>
    /// Create Manual Package For Whse Shipment without confirm and Package Label.
    /// </summary>
    /// <param name="WarehouseShipmentHeader"></param>
    procedure CreateManualPackageForWhseShipment(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    begin
        WarehouseHelper.CreateManualPackageForWhseShipment(WarehouseShipmentHeader);
    end;
}