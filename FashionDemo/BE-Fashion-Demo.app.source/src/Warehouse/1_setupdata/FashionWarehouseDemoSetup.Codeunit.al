namespace BeTerna.Fashion.Demo.Warehouse;

using Microsoft.Warehouse.Setup;
using BeTerna.Fashion;

codeunit 5240957 "Fashion Warehouse Demo Setup"
{
    SingleInstance = true;
    Access = Internal;
    Permissions = tabledata "Warehouse Setup" = rid,
                tabledata "BET FN BE Warehouse Setup" = rid;

    var
        WarehouseSetup: Record "Warehouse Setup";
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";

    trigger OnRun()
    begin
        InsertBETFNBEWarehouseSetup();
        InsertWarehouseDemoSetup();
    end;

    procedure InsertBETFNBEWarehouseSetup()
    begin
        if BETFNBEWarehouseSetup.Get() then
            BETFNBEWarehouseSetup.Delete();

        BETFNBEWarehouseSetup.Init();
        BETFNBEWarehouseSetup.Insert();
    end;

    procedure InsertWarehouseDemoSetup()
    begin
        if WarehouseSetup.Get() then
            WarehouseSetup.Delete();

        WarehouseSetup.Init();
        WarehouseSetup.Insert();
    end;
}