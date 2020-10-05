codeunit 92015 "Library - Advice FN"
{

    trigger OnRun()
    begin
    end;

    var
        LibraryPurchase_GC: Codeunit "Library - Purchase";
        LibraryWarehouse_GC: Codeunit "Library - Warehouse";

    procedure CreateLocationCodeWithAdivce(var Location_LT: Record Location)
    var
        Location2_LT: Record Location;
    begin
        // beterna JZw 05.07.2019
        // Lagerort anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location2_LT, FALSE, FALSE, FALSE, TRUE, FALSE);

        // Zugehöriger Avis-Lagerort anlegen.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, TRUE, FALSE);
        Location_LT."Advice Location" := TRUE;
        Location_LT."Advice Default Target Location" := Location2_LT.Code;
        Location_LT.Modify();
    end;

    procedure CreateVendorWithAdviceLocation(var Vendor_LT: Record Vendor)
    var
        Location_LT: Record Location;
    begin
        // beterna JZw 05.07.2019
        // Kreditor anlegen mit Avis Lagerort.
        LibraryPurchase_GC.CreateVendor(Vendor_LT);
        CreateLocationCodeWithAdivce(Location_LT);
        Vendor_LT."Location Code" := Location_LT.Code;
        Vendor_LT.Modify();
    end;
}

