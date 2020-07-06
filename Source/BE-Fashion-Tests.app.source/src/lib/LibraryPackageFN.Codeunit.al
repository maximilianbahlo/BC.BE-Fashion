codeunit 92021 "Library - Package FN"
{
    trigger OnRun()
    begin

    end;

    procedure ProposeQuantitiesForManualPackage(var WarehouseShipment_PT: Record "Warehouse Shipment Header")
    var
        ScanMgt_LC: Codeunit "General Scan Mgt.";
    begin
        // beterna SKe 02.03.2020
        // Propose quantities for manual package without confirm 
        ScanMgt_LC.PropposalQtyManualPackage(WarehouseShipment_PT, false);
    end;

    procedure CreateManualPackageForWhseShipment(var WarehouseShipment_PT: Record "Warehouse Shipment Header")
    var
        ScanMgt_LC: Codeunit "General Scan Mgt.";
    begin
        // beterna SKe 02.03.2020
        // Create Manual Package For Whse Shipment without confirm and Package Label
        ScanMgt_LC.CreateManualPackage(WarehouseShipment_PT, false, false);
    end;

}