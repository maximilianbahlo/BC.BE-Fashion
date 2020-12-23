// [FEATURE] [BAW] [Integration]
// https://ternaprod.sharepoint.com/branchen/be-fashion/Prozesse_NAV_BEFashion/Forms/AllItems.aspx?RootFolder=%2Fbranchen%2Fbe%2Dfashion%2FProzesse%5FNAV%5FBEFashion
codeunit 92038 "BAW - Bestellabwicklung"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    var
        LibraryInventoryFN: Codeunit "BET FN Library - Inventory";
        LibraryPurchase: Codeunit "Library - Purchase";
        LibraryPurchaseFN: Codeunit "BET FN Library - Purchase";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        isInitialized: Boolean;

    procedure BAW_MAN_Bestellabwicklung_manuell()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
    begin
        // [SCENARIO] Bestellabwicklung manuell
        Initialize();

        // [WHEN] Einkaufsbestellung anlegen

        // BAW-MAN-0010 Bestellkopf_erstellen
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');

        // BAW-MAN-0020 Bestellzeilen_hinzufügen     
        // BAW-MAN-0030 Größen_und_Farben_definieren
        // BAW-MAN-0040 Bestellung_bearbeiten
        LibraryInventoryFN.CreateItemWithVariant(Item, ItemVariant);
        LibraryPurchaseFN.CreatePurchaseLine_FN(PurchaseLine, PurchaseHeader, PurchaseLine.Type::Item, Item."No.", ItemVariant.Code, 1, 0);

        // BAW-MAN-0050 Bestellung freigeben
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // BAW-MAN-0060 Bestellung überwachen

        // [THEN] Einkaufsbestellung muss angelegt und freigegeben sein.
        PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No.");
        PurchaseHeader.TESTFIELD(Status, PurchaseHeader.Status::Released);
    end;

    local procedure Initialize()
    var
        PurchaseHeader: Record "Purchase Header";
        CreateFashionDemoData: Codeunit "BET FN Create FN Demo Data";
        InitializeBeFashion: Codeunit "BET FN Initialize BE-Fashion";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyVendorAddressNotificationId());
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyPayToVendorAddressNotificationId());

        // Lazy Setup.
        IF isInitialized THEN
            EXIT;

        // Create FN Demo Data
        CreateFashionDemoData.Run();

        // FN Standardeinrichtung aktivieren
        InitializeBeFashion.EnableDefaultFNChecks();

        // No unique bin codes
        InitializeBeFashion.DisableUniqueBinCode();

        // Keine VK-Preis-Prüfung für Zugänge
        InitializeBeFashion.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        InitializeBeFashion.DeleteItemJournalLines();

        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralLedgerSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();
        LibraryERMCountryData.UpdatePurchasesPayablesSetup();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibrarySetupStorage.Save(DATABASE::"General Ledger Setup");
        LibrarySetupStorage.Save(DATABASE::"Purchases & Payables Setup");
        isInitialized := TRUE;
        Commit();
    end;


}
