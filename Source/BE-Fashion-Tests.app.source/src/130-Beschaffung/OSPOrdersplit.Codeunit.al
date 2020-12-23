// [FEATURE] [OSP]
codeunit 92042 "OSP - Ordersplit"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    var
        Assert: Codeunit Assert;
        LibraryPurchaseFN: Codeunit "BET FN Library - Purchase";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        isInitialized: Boolean;

    [Test]
    [HandlerFunctions('OrderSplitPageHandler')]
    procedure OSP_MAN_Ordersplit_Manuell()
    var
        BETFNPurchaseOrderSplitLn: Record "BET FN Purchase Order Split Ln";
        BETFNPurchaseOrderSptHdr: Record "BET FN Purchase Order Spt Hdr";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeader2: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        BETFNPurchaseOrderSptMgt: Codeunit "BET FN Purchase Order Spt Mgt";
        LineType: Option "Quantity in Source Purchase Order","Remaining Quantity in Source Purchase Order","Quantity for Split Order","Separator";
    begin
        // [FEATURE] [Purchase] [OSP]
        // [SCENARIO] Der Ordersplit wird manuell an der Bestellung aufgerufen und bearbeitet.

        Initialize();

        // OSP-MAN-0010 Bestellung aufrufen.

        // [GIVEN] Einkaufsbestellung errichten.
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');

        // OSP-MAN-0020 Ordersplit modifizieren.
        BETFNPurchaseOrderSptMgt.CallOrderSplit(PurchaseHeader);

        // Menge in erster Einkaufszeile auf 50 setzen.
        LibraryPurchaseFN.GetFirstPurchaseLine(PurchaseLine, PurchaseHeader, Enum::"Purchase Line Type"::Item);
        PurchaseLine.validate(Quantity, 50);
        PurchaseLine.modify(true);

        // Order Split Zeile für erste Einkaufszeile im Beleg finden.
        LibraryPurchaseFN.GetPurchaseOrderSplitLine(BETFNPurchaseOrderSplitLn, PurchaseLine, LineType::"Quantity for Split Order");

        // OSP-MAN-0030 Mengen bearbeiten.
        BETFNPurchaseOrderSptMgt.SaveValueFromMatrix(BETFNPurchaseOrderSplitLn, PurchaseLine."Variant Code", 25);

        // [WHEN] OSP-MAN-0040 Splitbestellung errichten.
        BETFNPurchaseOrderSptHdr.get(BETFNPurchaseOrderSplitLn."Document No.");
        BETFNPurchaseOrderSptMgt.CreateOrderFromOrderSplitDocument(BETFNPurchaseOrderSptHdr);

        // [THEN] Splitbestellung wurde errichtet.
        PurchaseHeader2.Reset();
        PurchaseHeader2.SetRange("BET FN Attached To Order", PurchaseHeader."No.");
        Assert.RecordIsNotEmpty(PurchaseHeader2);
    end;

    #region handler
    [PageHandler]
    procedure OrderSplitPageHandler(var BETFNPurchaseOrderSptCrd: Page "BET FN Purchase Order Spt Crd")
    begin
    end;

    #endregion handler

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
