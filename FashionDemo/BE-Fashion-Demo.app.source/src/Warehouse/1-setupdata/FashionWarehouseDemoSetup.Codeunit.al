namespace BeTerna.Fashion.Demo.Warehouse;

using BeTerna.Fashion.Demo.Core;
using Microsoft.Warehouse.Setup;
using Microsoft.Warehouse.Document;

codeunit 5240957 "Fashion Warehouse Demo Setup"
{
    SingleInstance = true;
    Access = Internal;
    Permissions = tabledata "BET FN BE Warehouse Setup" = rimd,
        tabledata "BET FN Scan Check Source Table" = rim,
        tabledata "BET FN Shipping Unit" = r,
        tabledata "Warehouse Setup" = rid;

    var
        WarehouseSetup: Record "Warehouse Setup";
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        WarehouseLabels: Codeunit "Warehouse Labels";

    trigger OnRun()
    begin
        InsertBETFNBEWarehouseSetup();
        InsertWarehouseDemoSetup();
        InsertScanCheckSourceTableForWhseReceipt();
    end;

    procedure InsertBETFNBEWarehouseSetup()
    var
        BETFNShippingUnit: Record "BET FN Shipping Unit";
        ShippingUnit: Codeunit "Create Shipping Unit";
    begin
        if BETFNBEWarehouseSetup.Get() then
            BETFNBEWarehouseSetup.Delete(false);

        BETFNBEWarehouseSetup.Init();
        BETFNBEWarehouseSetup.Insert(false);

        // Weight / Shipment
        BETFNBEWarehouseSetup.Validate("Play Conf. Sound", true);
        BETFNBEWarehouseSetup.Validate("Play Error Sound", true);
        BETFNBEWarehouseSetup.Validate("Max.Permitted Weight Deviation", 100);
        BETFNBEWarehouseSetup.Validate("Scan Code Weight", WarehouseLabels.GetScanCodeWeightLbl());

        // MDE
        BETFNBEWarehouseSetup.Validate("MDE Error as Confirm", true);
        BETFNBEWarehouseSetup.Validate("MDE Disable Sound Feedback", true);
        BETFNBEWarehouseSetup.Validate("Skip SumWhseRegDocument", true);
        BETFNBEWarehouseSetup.Validate("No.of.Whse. Activity(Single)", 5);
        BETFNBEWarehouseSetup.Validate("Mulit Order Max.No.Of.Pos.Whse", 3);
        BETFNBEWarehouseSetup.Validate("Mulit Order Max.No.Of.Qty.Whse", 4);
        BETFNBEWarehouseSetup.Validate("No.of.Whse. Activity(Multi)", 2);

        BETFNShippingUnit.SetLoadFields(Code);

        if BETFNShippingUnit.Get(ShippingUnit.CreateShippingUnitPackageMedium()) then begin
            BETFNBEWarehouseSetup.Validate("Main ScanPage Default ShipUnit", BETFNShippingUnit.Code);
            BETFNBEWarehouseSetup.Validate("MDE Default Shipping Unit", BETFNShippingUnit.Code);
        end;

        BETFNBEWarehouseSetup.Modify(false);
    end;

    procedure InsertWarehouseDemoSetup()
    begin
        if WarehouseSetup.Get() then
            WarehouseSetup.Delete(false);

        WarehouseSetup.Init();
        WarehouseSetup.Insert(false);
    end;

    procedure InsertScanCheckSourceTableForWhseReceipt()
    var
        ScanCheckSourceTable: Record "BET FN Scan Check Source Table";
    begin
        if not ScanCheckSourceTable.Get(Database::"Warehouse Receipt Header") then begin
            ScanCheckSourceTable.Init();
            ScanCheckSourceTable.Validate("Source Table No.", Database::"Warehouse Receipt Header");
            ScanCheckSourceTable.Insert(true);
        end;

        ScanCheckSourceTable.Validate("Default View", ScanCheckSourceTable."Default View"::Tree);
        ScanCheckSourceTable.Validate("Allow unknown SKU", ScanCheckSourceTable."Allow unknown SKU"::OptionalNo);
        ScanCheckSourceTable.Validate("Allow complete confirmation", true);
        ScanCheckSourceTable.Validate("Allow to change Variant", true);
        ScanCheckSourceTable.Validate("Allow manual quantity input", true);
        ScanCheckSourceTable.Validate("Allow Overship", true);
        ScanCheckSourceTable.Modify(true);
    end;
}
