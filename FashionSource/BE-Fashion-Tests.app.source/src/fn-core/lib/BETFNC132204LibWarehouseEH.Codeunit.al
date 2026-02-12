namespace BeTerna.Fashion.Test.FnCore;

using Microsoft.Inventory.Location;
using BeTerna.Fashion.Test.Inventory;
/// <summary>
/// This codeunit provides event handlers for codeunit_132204_"Library - Warehouse".
/// </summary>
codeunit 92004 "BET FN C132204 LibWarehouse EH"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Library - Warehouse", OnAfterCreateLocationWMS, '', false, false)]
    local procedure OnAfterCreateLocationWMS(var Location: Record Location; BinMandatory: Boolean; RequirePutAway: Boolean; RequirePick: Boolean; RequireReceive: Boolean; RequireShipment: Boolean)
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        // Allow posting without unit cost
        BETFNHelpersSetup.SetNoUnitCostAllowedOnLocation(Location);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Library - Warehouse", OnAfterCreateLocationCodeAndName, '', false, false)]
    local procedure OnAfterCreateLocationCodeAndName_FN(var Location: Record Location)
    var
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
    begin
        // Disable mandatory unit cost for inventory location
        BETFNLibraryInventory.DisableUnitCostRequired(Location);
    end;
}