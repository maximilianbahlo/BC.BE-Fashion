codeunit 92015 "Library - Advice FN"
{

    trigger OnRun()
    begin
    end;

    var
        TempDocumentEntry2: Record "Document Entry" temporary;
        Assert_GC: Codeunit Assert;
        LibraryTestInitialize: Codeunit "Library - Test Initialize";
        LibraryERM: Codeunit "Library - ERM";
        LibraryPurchase_GC: Codeunit "Library - Purchase";
        LibrarySales: Codeunit "Library - Sales";
        LibraryWarehouse_GC: Codeunit "Library - Warehouse";
        LibraryUtility_GC: Codeunit "Library - Utility";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryService: Codeunit "Library - Service";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryDimension: Codeunit "Library - Dimension";
        LibraryFixedAsset: Codeunit "Library - Fixed Asset";
        LibraryRandom: Codeunit "Library - Random";
        LibraryJob: Codeunit "Library - Job";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryPurchaseFN_GC: Codeunit "Library - Purchase FN";
        isInitialized: Boolean;
        PostingDate2: Date;
        DocumentNo2: Code[20];
        DocType: Option Quote,"Blanket Order","Order",Invoice,"Return Order","Credit Memo","Posted Shipment","Posted Invoice","Posted Return Receipt","Posted Credit Memo";
        OptionStringRef: Option "Posted Receipts","Posted Invoices","Posted Return Shipments","Posted Cr. Memos";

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
        Location_LT.MODIFY;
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
        Vendor_LT.MODIFY;
    end;
}

