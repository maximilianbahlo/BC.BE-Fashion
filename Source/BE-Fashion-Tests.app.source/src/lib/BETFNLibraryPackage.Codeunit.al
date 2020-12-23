codeunit 92021 "BET FN Library - Package"
{
    trigger OnRun()
    begin

    end;

    /// <summary>
    /// Propose quantities for manual package without confirm .
    /// </summary>
    /// <param name="WarehouseShipmentHeader"></param>
    procedure ProposeQuantitiesForManualPackage(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        GeneralScanMgt: Codeunit "BET FN General Scan Mgt";
    begin
        GeneralScanMgt.PropposalQtyManualPackage(WarehouseShipmentHeader, false);
    end;

    /// <summary>
    /// Create Manual Package For Whse Shipment without confirm and Package Label
    /// </summary>
    /// <param name="WarehouseShipmentHeader"></param>
    procedure CreateManualPackageForWhseShipment(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        GeneralScanMgt: Codeunit "BET FN General Scan Mgt";
    begin
        GeneralScanMgt.CreateManualPackage(WarehouseShipmentHeader, false, false);
    end;

}
