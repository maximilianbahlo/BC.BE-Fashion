namespace BeTerna.Fashion.Test.Warehouse;

using BeTerna.Fashion.Test.Purchase;
using Microsoft.Inventory.Location;
using Microsoft.Purchases.Vendor;
/// <summary>
/// This codeunit provides a library for advice related functionality.
/// 
/// [FEATURE] [Purchase] [Advice]
/// </summary>
codeunit 92015 "BET FN Library - Advice"
{
    Access = Public;

    var
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        LibraryWarehouse: Codeunit "Library - Warehouse";

    procedure CreateLocationCodeWithAdivce(var Location: Record Location)
    var
        Location2: Record Location;
    begin
        // Create location
        LibraryWarehouse.CreateLocationWMS(Location2, false, false, false, true, false);

        // Create related advice location
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, false);
        Location."BET FN Advice Location" := true;
        Location."BET FN Advice Def Target Loc" := Location2.Code;
        Location.Modify();
    end;

    procedure CreateVendorWithAdviceLocation(var Vendor: Record Vendor)
    var
        Location: Record Location;
    begin
        // Create vendor with advice location
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        CreateLocationCodeWithAdivce(Location);
        Vendor."Location Code" := Location.Code;
        Vendor.Modify();
    end;

    procedure SetupAdviceProcess()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Dif. AdviceGenB. Posting Group" := 'INLAND';
        BETFNFashionSetup."Dif. Advice Reason Code" := 'AVISDIFF';
        BETFNFashionSetup.Modify();
    end;
}