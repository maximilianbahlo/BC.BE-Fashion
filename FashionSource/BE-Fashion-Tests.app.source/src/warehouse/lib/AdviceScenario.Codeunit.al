namespace BeTerna.Fashion.Test.Warehouse;

using Microsoft.Inventory.Location;
using Microsoft.Purchases.Vendor;
/// <summary>
/// This codeunit provides a library for advice related functionality.
/// 
/// [FEATURE] [Purchase] [Advice]
/// </summary>
codeunit 92015 AdviceScenario
{
    Access = Public;

    var
        WarehouseHelper: Codeunit "WarehouseHelper";

    procedure CreateLocationCodeWithAdivce(var Location: Record Location)
    begin
        WarehouseHelper.CreateLocationCodeWithAdivce(Location);
    end;

    procedure CreateVendorWithAdviceLocation(var Vendor: Record Vendor)
    begin
        WarehouseHelper.CreateVendorWithAdviceLocation(Vendor);
    end;

    procedure SetupAdviceProcess()
    begin
        WarehouseHelper.SetupAdviceProcess();
    end;
}