codeunit 92015 "BET FN Library - Advice"
{

    var
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        LibraryWarehouse: Codeunit "Library - Warehouse";

    trigger OnRun()
    begin
    end;

    procedure CreateLocationCodeWithAdivce(var Location: Record Location)
    var
        Location2: Record Location;
    begin
        // beterna JZw 05.07.2019
        // Lagerort anlegen
        LibraryWarehouse.CreateLocationWMS(Location2, false, false, false, true, false);

        // Zugehöriger Avis-Lagerort anlegen.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, false);
        Location."BET FN Advice Location" := true;
        Location."BET FN Advice Def Target Loc" := Location2.Code;
        Location.Modify();
    end;

    procedure CreateVendorWithAdviceLocation(var Vendor: Record Vendor)
    var
        Location: Record Location;
    begin
        // beterna JZw 05.07.2019
        // Kreditor anlegen mit Avis Lagerort.
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        CreateLocationCodeWithAdivce(Location);
        Vendor."Location Code" := Location.Code;
        Vendor.Modify();
    end;
}

