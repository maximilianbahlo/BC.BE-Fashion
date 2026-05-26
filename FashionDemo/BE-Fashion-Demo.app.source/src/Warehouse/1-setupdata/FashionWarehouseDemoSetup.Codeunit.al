namespace BeTerna.Fashion.Demo.Warehouse;

using BeTerna.Fashion;
using Microsoft.Warehouse.Setup;

codeunit 5240957 "Fashion Warehouse Demo Setup"
{
    SingleInstance = true;
    Access = Internal;
    Permissions = tabledata "BET FN BE Warehouse Setup" = rid,
        tabledata "Warehouse Setup" = rid;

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
            BETFNBEWarehouseSetup.Delete(false);

        BETFNBEWarehouseSetup.Init();
        BETFNBEWarehouseSetup.Insert(false);
    end;

    procedure InsertWarehouseDemoSetup()
    begin
        if WarehouseSetup.Get() then
            WarehouseSetup.Delete(false);

        WarehouseSetup.Init();
        WarehouseSetup.Insert(false);
    end;
}
