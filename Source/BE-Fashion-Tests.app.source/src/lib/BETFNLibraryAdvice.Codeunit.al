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
        LibraryWarehouse.CreateLocationWMS(Location2, FALSE, FALSE, FALSE, TRUE, FALSE);

        // Zugehöriger Avis-Lagerort anlegen.
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, TRUE, FALSE);
        Location."BET FN Advice Location" := TRUE;
        Location."BET FN Advice Def Target Loc" := Location2.Code;
        Location.Modify();
    end;

    procedure CreateVendorWithAdviceLocation(var Vendor: Record Vendor)
    var
        Location: Record Location;
    begin
        // beterna JZw 05.07.2019
        // Kreditor anlegen mit Avis Lagerort.
        Vendor.get(BETFNLibraryPurchase.CreateVendorNo());
        CreateLocationCodeWithAdivce(Location);
        Vendor."Location Code" := Location.Code;
        Vendor.Modify();
    end;
}

