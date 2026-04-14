/// <summary>
/// This codeunit contains generic helper functions related to setups and wizards.
/// [fn-core] [helpers] [edi] [intercompany]
/// </summary>
codeunit 5079260 "BET FN Helpers - Setup"
{
    Access = Public;
    Permissions = tabledata "BET FN BE Warehouse Setup" = rm,
                      tabledata "BET FN Commission Setup" = r,
                      tabledata "BET FN EDI Setup" = rm,
                      tabledata "BET FN Fashion Setup" = rm,
                      tabledata "BET FN IN EDI Message Setup" = r,
                      tabledata "BET FN Intercompany Setup" = rm,
                      tabledata "BET FN Item Request Setup" = r,
                      tabledata "BET FN PDM Setup" = r,
                      tabledata "BET FN Planning Setup" = r,
                      tabledata "BET FN Providing Setup" = r,
                      tabledata "BET FN Quality Check Setup" = r,
                      tabledata "Bin" = r,
                      tabledata "Inventory Setup" = rm,
                      tabledata "Item Journal Line" = rd,
                      tabledata "Location" = rm,
                      tabledata "Sales & Receivables Setup" = rm,
                      tabledata "Warehouse Setup" = rm,
                      tabledata "User Setup" = r;

    /// <summary>
    /// EnableLocationMandatory.
    /// </summary>
    procedure EnableLocationMandatory()
    var
        InventorySetup: Record "Inventory Setup";
    begin
        // Lagerortpflicht
        InventorySetup.ReadIsolation := InventorySetup.ReadIsolation::UpdLock;
        InventorySetup.Get();
        InventorySetup."Location Mandatory" := true;
        InventorySetup.Modify();
    end;

    /// <summary>
    /// DisableLocationMandatory.
    /// </summary>
    procedure DisableLocationMandatory()
    var
        InventorySetup: Record "Inventory Setup";
    begin
        // Lagerortpflicht
        InventorySetup.ReadIsolation := InventorySetup.ReadIsolation::UpdLock;
        InventorySetup.Get();
        InventorySetup."Location Mandatory" := false;
        InventorySetup.Modify();
    end;

    /// <summary>
    /// EnableSalesOrderReleaseChecks.
    /// </summary>
    procedure EnableSalesOrderReleaseChecks()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // Verkaufsauftrag
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Order Type (Variable) Sal." := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DisableSalesOrderReleaseChecks.
    /// </summary>
    procedure DisableSalesOrderReleaseChecks()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // Verkaufsauftrag
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Order Type (Variable) Sal." := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// EnablePurchOrderReleaseChecks.
    /// </summary>
    [Obsolete('#34316: Function contains only a field, which would be removed in the furure.', '25.1')]
    procedure EnablePurchOrderReleaseChecks()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // Einkaufsbestellung
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Order Type (Variable) Pur." := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DisablePurchOrderReleaseChecks.
    /// </summary>
    [Obsolete('#34316: Function contains only a field, which would be removed in the furure.', '25.1')]
    procedure DisablePurchOrderReleaseChecks()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // Einkaufsbestellung
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Order Type (Variable) Pur." := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// EnableCentralWhseAsDefaultLocationInSalesOrder.
    /// </summary>
    procedure EnableCentralWhseAsDefaultLocationInSalesOrder()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Centr. Whse. Def. Loc. In SO" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DisableCentralWhseAsDefaultLocationInSalesOrder.
    /// </summary>
    procedure DisableCentralWhseAsDefaultLocationInSalesOrder()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Centr. Whse. Def. Loc. In SO" := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// EnableItemHierarchy.
    /// </summary>
    procedure EnableItemHierarchy()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Division used" := true;
        BETFNFashionSetup."Main Waregroups used" := true;
        BETFNFashionSetup."Use Item Category" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DisableItemHierarchy.
    /// </summary>
    procedure DisableItemHierarchy()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Division used" := false;
        BETFNFashionSetup."Main Waregroups used" := false;
        BETFNFashionSetup."Use Item Category" := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// EnableFNItemVariant.
    /// </summary>
    procedure EnableFNItemVariant()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use FN Item Variant" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DisableFNItemVariant.
    /// </summary>
    procedure DisableFNItemVariant()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use FN Item Variant" := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// EnableInitQtyToShipInWhseShipment.
    /// </summary>
    procedure EnableInitQtyToShipInWhseShipment()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Init. Whse. Qty. to Ship" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DisableInitQtyToShipInWhseShipment.
    /// </summary>
    procedure DisableInitQtyToShipInWhseShipment()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Init. Whse. Qty. to Ship" := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// EnableReturnReasonInSalesDocs.
    /// </summary>
    procedure EnableReturnReasonInSalesDocs()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Sales Doc. Ret. Reason" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DisableReturnReasonInSalesDocs.
    /// </summary>
    procedure DisableReturnReasonInSalesDocs()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Sales Doc. Ret. Reason" := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// EnableUnitPriceCheckInSalesDocument.
    /// </summary>
    procedure EnableUnitPriceCheckInSalesDocument()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Sales Doc. Unit Price" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DisableUnitPriceCheckInSalesDocument.
    /// </summary>
    procedure DisableUnitPriceCheckInSalesDocument()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Sales Doc. Unit Price" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableDirectUnitCostCheckInPurchDocument()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Purch Direct Unit Cost" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableDirectUnitCostCheckInPurchDocument()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Purch Direct Unit Cost" := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// EnablePostWithEmptVATBusPosGrAllowed.
    /// </summary>
    procedure EnablePostWithEmptVATBusPosGrAllowed()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup.PostWithEmptVATBusPosGrAllowed := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DisablePostWithEmptVATBusPosGrAllowed.
    /// </summary>
    procedure DisablePostWithEmptVATBusPosGrAllowed()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup.PostWithEmptVATBusPosGrAllowed := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// EnableBrandCheck.
    /// </summary>
    procedure EnableBrandCheck()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // Marken
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Brands used" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DisableBrandCheck.
    /// </summary>
    procedure DisableBrandCheck()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // Marken
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Brands used" := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// EnableWarehouseShimentChecks.
    /// </summary>
    procedure EnableWarehouseShimentChecks()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // Warenausgang
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Whse. Ship. Status" := true;
        BETFNFashionSetup."Check Whse. Ship Ship. Agent" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DisableWarehouseShimentChecks.
    /// </summary>
    procedure DisableWarehouseShimentChecks()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // Warenausgang
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Whse. Ship. Status" := false;
        BETFNFashionSetup."Check Whse. Ship Ship. Agent" := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DeleteItemJournalLines.
    /// </summary>
    procedure DeleteItemJournalLines()
    var
        ItemJournalLine: Record "Item Journal Line";
    begin
        // Löschen aller Artikelbuchblattzeilen
        ItemJournalLine.Reset();
        ItemJournalLine.DeleteAll();
    end;

    /// <summary>
    /// SetNoUnitCostAllowedOnLocation.
    /// </summary>
    /// <param name="Location">VAR Record Location.</param>
    procedure SetNoUnitCostAllowedOnLocation(var Location: Record Location)
    begin
        // Buchung ohne Einstandspreis erlauben
        Location."BET FN No Check Unit Cost Nec" := true;
        Location.Modify();
    end;

    /// <summary>
    /// AllowPostingWithoutUnitCostOnAllLocations.
    /// </summary>
    procedure AllowPostingWithoutUnitCostOnAllLocations()
    var
        Location: Record Location;
    begin
        // Buchung ohne Einstandspreis auf allen Lagerorten erlauben
        Location.Reset();
        Location.ReadIsolation := Location.ReadIsolation::UpdLock;
        Location.ModifyAll("BET FN No Check Unit Cost Nec", true);
    end;

    /// <summary>
    /// DisableDefaultBinLength.
    /// </summary>
    procedure DisableDefaultBinLength()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
        // Vorgabelänge für Lagerplatzcode deaktivieren
        BETFNBEWarehouseSetup.ReadIsolation := BETFNBEWarehouseSetup.ReadIsolation::UpdLock;

        if BETFNBEWarehouseSetup.Get() then begin
            BETFNBEWarehouseSetup."Field Length Bin Level 1" := 0;
            BETFNBEWarehouseSetup."Field Length Bin Level 2" := 0;
            BETFNBEWarehouseSetup."Field Length Bin Level 3" := 0;
            BETFNBEWarehouseSetup."Field Length Bin Level 4" := 0;
            BETFNBEWarehouseSetup."Field Length Bin Level 5" := 0;
            BETFNBEWarehouseSetup."Field Length Bin Level 6" := 0;
            BETFNBEWarehouseSetup.Modify();
        end;
    end;

    /// <summary>
    /// EnableExpRecDateInPurchOrder.
    /// </summary>
    procedure EnableExpRecDateInPurchOrder()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // Erw. WE-Datum EK-Bestellung
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check PO Exp. Rec. Date" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DisableExpRecDateInPurchOrder.
    /// </summary>
    procedure DisableExpRecDateInPurchOrder()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // Erw. WE-Datum EK-Bestellung
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check PO Exp. Rec. Date" := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// EnableOrderDateInPurchOrder.
    /// </summary>
    procedure EnableOrderDateInPurchOrder()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // Bestelldatum EK-Bestellung
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check PO Order Date" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DisableOrderDateInPurchOrder.
    /// </summary>
    procedure DisableOrderDateInPurchOrder()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // Bestelldatum EK-Bestellung
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check PO Order Date" := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// EnableReturnReasonInPurchaseDocs.
    /// </summary>
    procedure EnableReturnReasonInPurchaseDocs()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Purch Doc. Ret. Reason" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DisableReturnReasonInPurchaseDocs.
    /// </summary>
    procedure DisableReturnReasonInPurchaseDocs()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Purch Doc. Ret. Reason" := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// SetDefBinLengthToMax.
    /// </summary>
    procedure SetDefBinLengthToMax()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        Bin: Record Bin;
    begin
        // Standard Bin-Länge 20 Stellen
        BETFNBEWarehouseSetup.ReadIsolation := BETFNBEWarehouseSetup.ReadIsolation::UpdLock;
        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup."Field Length Bin Level 1" := MaxStrLen(Bin.Code);
        BETFNBEWarehouseSetup."Field Length Bin Level 2" := 0;
        BETFNBEWarehouseSetup."Field Length Bin Level 3" := 0;
        BETFNBEWarehouseSetup."Field Length Bin Level 4" := 0;
        BETFNBEWarehouseSetup."Field Length Bin Level 5" := 0;
        BETFNBEWarehouseSetup."Field Length Bin Level 6" := 0;
        BETFNBEWarehouseSetup.Modify();
    end;

    /// <summary>
    /// InitWarehouseSetup.
    /// </summary>
    procedure InitWarehouseSetup()
    var
        WarehouseSetup: Record "Warehouse Setup";
    begin
        // Logistik Einrichtung
        WarehouseSetup.ReadIsolation := WarehouseSetup.ReadIsolation::UpdLock;
        WarehouseSetup.Get();
        WarehouseSetup."Shipment Posting Policy" := WarehouseSetup."Shipment Posting Policy"::"Stop and show the first posting error";
        WarehouseSetup."Receipt Posting Policy" := WarehouseSetup."Receipt Posting Policy"::"Stop and show the first posting error";
        WarehouseSetup.Modify();
    end;

    /// <summary>
    /// DisableFashionIC.
    /// </summary>
    procedure EnableFashionIC()
    var
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
    begin
        // [intercompany] Fashion IC aktivieren
        BETFNIntercompanySetup.ReadIsolation := BETFNIntercompanySetup.ReadIsolation::UpdLock;
        BETFNIntercompanySetup.Get();
        BETFNIntercompanySetup."Use Fashion IC" := true;
        BETFNIntercompanySetup.Modify();
    end;

    /// <summary>
    /// DisableFashionIC.
    /// </summary>
    procedure DisableFashionIC()
    var
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
    begin
        // [intercompany] Fashion IC deaktivieren
        BETFNIntercompanySetup.ReadIsolation := BETFNIntercompanySetup.ReadIsolation::UpdLock;
        BETFNIntercompanySetup.Get();
        BETFNIntercompanySetup."Use Fashion IC" := false;
        BETFNIntercompanySetup.Modify();
    end;

    /// <summary>
    /// EnablePostDirectTransferWithFN.
    /// </summary>
    procedure EnablePostDirectTransferWithFN()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // Direkte Umlagerung mit FN aktivieren
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Post direct Transfer with FN" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DisablePostDirectTransferWithFN.
    /// </summary>
    procedure DisablePostDirectTransferWithFN()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // Direkte Umlagerung mit FN deaktivieren
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Post direct Transfer with FN" := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// EnableArchiveDocuments.
    /// </summary>
    procedure EnableArchiveDocuments()
    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        // Belege standardmäßig archivieren
        SalesReceivablesSetup.ReadIsolation := SalesReceivablesSetup.ReadIsolation::UpdLock;
        SalesReceivablesSetup.Get();
        SalesReceivablesSetup."Archive Quotes" := SalesReceivablesSetup."Archive Quotes"::Always;
        SalesReceivablesSetup."Archive Orders" := true;
        SalesReceivablesSetup."Archive Blanket Orders" := true;
        SalesReceivablesSetup."Archive Return Orders" := true;
        SalesReceivablesSetup.Modify();
    end;

    /// <summary>
    /// EnableSalesPricePerShipmentDate.
    /// </summary>
    procedure EnableSalesPricePerShipmentDate()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // Verkaufspreis per Warenausg.-Datum
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Sales Price per Shipment Date" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DisableSalesPricePerShipmentDate.
    /// </summary>
    procedure DisableSalesPricePerShipmentDate()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // Verkaufspreis per Warenausg.-Datum
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Sales Price per Shipment Date" := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// EnableItemVariantMandatoryForBOM.
    /// </summary>
    procedure EnableItemVariantMandatoryForBOM()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // Artikelvariantenpflicht in Stückliste
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Item Variant mandatory for BOM" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DisableItemVariantMandatoryForBOM.
    /// </summary>
    procedure DisableItemVariantMandatoryForBOM()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // Artikelvariantenpflicht in Stückliste
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Item Variant mandatory for BOM" := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// EnableNonGrossSalesPricenecess.
    /// </summary>
    procedure EnableNonGrossSalesPricenecess()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // Verkaufspreispflicht in Verkaufsbelegen deaktivieren
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Non Gross Sales Price necess." := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DisableNonGrossSalesPricenecess.
    /// </summary>
    procedure DisableNonGrossSalesPricenecess()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // Verkaufspreispflicht in Verkaufsbelegen deaktivieren
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Non Gross Sales Price necess." := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DisableUniqueBinCode.
    /// </summary>
    [Obsolete('#47111 Pending removal - Not used (29.1)', '27.1')]
    procedure DisableUniqueBinCode()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
        BETFNBEWarehouseSetup.ReadIsolation := BETFNBEWarehouseSetup.ReadIsolation::UpdLock;
        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup."Unique Bin Code" := false;
        BETFNBEWarehouseSetup.Modify();
    end;

    /// <summary>
    /// EnableUniqueBinCode.
    /// </summary>
    [Obsolete('#47111 Pending removal - Not used (29.1)', '27.1')]
    procedure EnableUniqueBinCode()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
        BETFNBEWarehouseSetup.ReadIsolation := BETFNBEWarehouseSetup.ReadIsolation::UpdLock;
        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup."Unique Bin Code" := false;
        BETFNBEWarehouseSetup.Modify();
    end;

    /// <summary>
    /// EnableCompleteWhseShipment.
    /// </summary>
    procedure EnableCompleteWhseShipment()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Complete Whse. Shipment" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DisableCompleteWhseShipment.
    /// </summary>
    procedure DisableCompleteWhseShipment()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Complete Whse. Shipment" := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// EnableCompleteWhseReceipts.
    /// </summary>
    procedure EnableCompleteWhseReceipts()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Complete Whse. Receipts" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DisableCompleteWhseReceipts.
    /// </summary>
    procedure DisableCompleteWhseReceipts()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Complete Whse. Receipts" := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// EnableUseCalendarForSale.
    /// </summary>
    procedure EnableUseCalendarForSale()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Calendar for Sale" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DisableUseCalendarForSale.
    /// </summary>
    procedure DisableUseCalendarForSale()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Calendar for Sale" := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// EnableUseCalendarForPurchase.
    /// </summary>
    [Obsolete('#37944 Pending removal - No functionality behind field (will be removed on version 29)', '26.0')]
    procedure EnableUseCalendarForPurchase()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Calendar for Purchase" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DisableUseCalendarForPurchase.
    /// </summary>
    [Obsolete('#37944 Pending removal - No functionality behind field (will be removed on version 29)', '26.0')]
    procedure DisableUseCalendarForPurchase()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Calendar for Purchase" := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// EnableUseVendorColourAsInternal.
    /// </summary>
    procedure EnableUseVendorColourAsInternal()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Vendor Colour as Internal" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// DisableUseVendorColourAsInternal.
    /// </summary>
    procedure DisableUseVendorColourAsInternal()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Vendor Colour as Internal" := false;
        BETFNFashionSetup.Modify();
    end;


    /// <summary>
    /// Nachgelagerte FN Whse Buchung aktivieren
    /// </summary>
    procedure EnableFNWhseEntryPosting()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
        BETFNBEWarehouseSetup.ReadIsolation := BETFNBEWarehouseSetup.ReadIsolation::UpdLock;
        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup."Fashion Whse. Entry Posting" := true;
        BETFNBEWarehouseSetup.Modify();
    end;

    /// <summary>
    /// Nachgelagerte FN Whse Buchung deaktivieren
    /// </summary>
    procedure DisableFNWhseEntryPosting()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
        BETFNBEWarehouseSetup.ReadIsolation := BETFNBEWarehouseSetup.ReadIsolation::UpdLock;
        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup."Fashion Whse. Entry Posting" := false;
        BETFNBEWarehouseSetup.Modify();
    end;

    /// <summary>
    /// Disables No Suppress Commit error when posting
    /// </summary>
    procedure DisableNoSuppressCommitErrorWhenPosting()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Suppress Commit" := false;
        BETFNFashionSetup.Modify();
    end;

    #region [edi]
    /// <summary>
    /// Enable master data creation from EDI documents.
    /// </summary>
    procedure EnableEDIMasterDataCreation()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
    begin
        BETFNEDISetup.ReadIsolation := BETFNEDISetup.ReadIsolation::UpdLock;
        BETFNEDISetup.Get();
        BETFNEDISetup."Create Master Data" := true;
        BETFNEDISetup.Modify();
    end;

    /// <summary>
    /// Disable master data creation from EDI documents.
    /// </summary>
    procedure DisableEDIMasterDataCreation()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
    begin
        BETFNEDISetup.ReadIsolation := BETFNEDISetup.ReadIsolation::UpdLock;
        BETFNEDISetup.Get();
        BETFNEDISetup."Create Master Data" := false;
        BETFNEDISetup.Modify();
    end;

    /// <summary>
    /// Enable fashion psting codeunits for whse receipt and shipment.
    /// </summary>
    [Obsolete('#39631 Pending removal - only in BETFNFeatureKeyMgt will be checked (27.6)', '27.4')]
    procedure EnableUseFNWhsePostingCODs()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use FN Whse. Posting CODs" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// Disable fashion psting codeunits for whse receipt and shipment.
    /// </summary>
    [Obsolete('#39631 Pending removal - only in BETFNFeatureKeyMgt will be checked (27.6)', '27.4')]
    procedure DisableUseFNWhsePostingCODs()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use FN Whse. Posting CODs" := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// Set the retail price group in the BE-terna Fashion Setup.
    /// </summary>
    internal procedure SetRetailPriceGroup(CustomerPriceGroupCode: Code[10])
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.ReadIsolation := BETFNFashionSetup.ReadIsolation::UpdLock;
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Retail Price Group" := CustomerPriceGroupCode;
        BETFNFashionSetup.Modify();
    end;

    internal procedure GetRetailPriceGroup(): Code[10]
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        if BETFNFashionSetup.Get() then
            exit(BETFNFashionSetup."Retail Price Group");
    end;

    internal procedure SetItemCreationSalesPriceListType(NewType: Enum "BET FN Item Creation Pr Lt Typ")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Item Creation Sales Price" := NewType;
        BETFNFashionSetup.Modify();
    end;

    internal procedure SetItemCreationPurchasePriceListType(NewType: Enum "BET FN Item Creation Pr Lt Typ")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Item Creation Purchase Price" := NewType;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// Initialize EDI Setup with default BTE message names.
    /// </summary>
    procedure SetBTEEDIMessageNames()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNINEDIMessageSetup: Record "BET FN IN EDI Message Setup";
    begin
        BETFNEDISetup.Get();
        BETFNEDISetup."DESADV Message name" := 'DESADV';
        BETFNEDISetup."PRICAT Message Name" := 'PRICAT';
        BETFNEDISetup."ORDERS Message name" := 'ORDERS';
        BETFNEDISetup."ORDRSP Message name" := 'ORDRSP';
        BETFNEDISetup."DESADV Message name" := 'DESADV';
        BETFNEDISetup."INVOIC Message name" := 'INVOIC';
        BETFNEDISetup."SLSRPT Message name" := 'SLSRPT';
        BETFNEDISetup."INVRPT Message name" := 'INVRPT';
        BETFNEDISetup.Modify();

        BETFNINEDIMessageSetup.InsertEDIINInterfaceImplementations();
    end;
    #endregion [edi]    

    /// <summary>
    /// Returns the current BE-terna Fashion Setup.
    /// </summary>
    /// <param name="BETFNFashionSetup">current BE-terna Fashion Setup</param>
    procedure GetFashionSetup(var BETFNFashionSetup: Record "BET FN Fashion Setup")
    var
        NoSetupFoundErr: Label 'No setup found for BE-terna Fashion. Please open Page "Fashion Setup" to configure BE-terna Fashion.';
    begin
        if not BETFNFashionSetup.Get() then
            Error(NoSetupFoundErr);
    end;

    /// <summary>
    /// Returns the current user setup.
    /// </summary>
    /// <param name="UserSetup">Current user setup</param>
    /// <param name="UserId">Source user id.</param>
    procedure GetUserSetup(var UserSetup: Record "User Setup"; UserId: Code[50])
    var
        UserIdNotInSetupErr: Label 'You must set up user ID %1 in the User Setup window.', Comment = 'You must set up user ID %1 in the User Setup window.';
    begin
        if not UserSetup.Get(UserId) then
            Error(UserIdNotInSetupErr, UserId);
    end;

    /// <summary>
    /// GetFashionICSetup.
    /// </summary>
    /// <param name="BETFNIntercompanySetup">VAR Record "BET FN Intercompany Setup".</param>
    procedure GetFashionICSetup(var BETFNIntercompanySetup: Record "BET FN Intercompany Setup")
    var
        NoSetupFoundErr: Label 'No setup found for BE-terna Fashion IC. Please open Page "BET FN Intercompany Setup" to configure BE-terna Fashion IC.';
    begin
        if not BETFNIntercompanySetup.Get() then
            Error(NoSetupFoundErr);
    end;

    /// <summary>
    /// GetEDISetup.
    /// </summary>
    /// <param name="BETFNEDISetup">VAR Record "BET FN EDI Setup".</param>
    procedure GetEDISetup(var BETFNEDISetup: Record "BET FN EDI Setup")
    var
        NoSetupFoundErr: Label 'No setup found for BE-terna Fashion EDI. Please open Page "BE-terna Fashion EDI Setup" to configure BE-terna Fashion EDI.';
    begin
        if not BETFNEDISetup.Get() then
            Error(NoSetupFoundErr);
    end;

    /// <summary>
    /// GetPlanningSetup.
    /// </summary>
    /// <param name="BETFNPlanningSetup">VAR Record "BET FN Planning Setup".</param>
    procedure GetPlanningSetup(var BETFNPlanningSetup: Record "BET FN Planning Setup")
    var
        NoSetupFoundErr: Label 'No setup found for Planning. Please open Page "Planning Setup" to configure Planning.';
    begin
        if not BETFNPlanningSetup.FindFirst() then
            Error(NoSetupFoundErr);
    end;

    /// <summary>
    /// GetPDMSetup.
    /// </summary>
    /// <param name="BETFNPDMSetup">VAR Record "BET FN PDM Setup".</param>
    procedure GetPDMSetup(var BETFNPDMSetup: Record "BET FN PDM Setup")
    var
        NoSetupFoundErr: Label 'No setup found for PDM. Please open Page "PDM Setup" to configure PDM.';
    begin
        if not BETFNPDMSetup.Get() then
            Error(NoSetupFoundErr);
    end;

    /// <summary>
    /// GetCommissionSetup.
    /// </summary>
    /// <param name="BETFNCommissionSetup">VAR Record "BET FN Commission Setup".</param>
    procedure GetCommissionSetup(var BETFNCommissionSetup: Record "BET FN Commission Setup")
    var
        NoSetupFoundErr: Label 'No setup found for Commision. Please open Page "Commision Setup" to configure Commision.';
    begin
        if not BETFNCommissionSetup.Get() then
            Error(NoSetupFoundErr);
    end;

    /// <summary>
    /// GetIntercompanySetup.
    /// </summary>
    /// <param name="BETFNIntercompanySetup">VAR Record "BET FN Intercompany Setup".</param>
    procedure GetIntercompanySetup(var BETFNIntercompanySetup: Record "BET FN Intercompany Setup")
    var
        NoSetupFoundErr: Label 'No setup found for Intercompany. Please open Page "BE-terna Fashion Intercompany Setup" to configure Intercompany.';
    begin
        if not BETFNIntercompanySetup.Get() then
            Error(NoSetupFoundErr);
    end;

    /// <summary>
    /// GetWarehouseSetup.
    /// </summary>
    /// <param name="BETFNBEWarehouseSetup">VAR Record "BET FN BE Warehouse Setup".</param>
    procedure GetWarehouseSetup(var BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup")
    var
        NoSetupFoundErr: Label 'No setup found for Warehouse. Please open Page "BE-Warehouse Setup" to configure Warehouse.';
    begin
        if not BETFNBEWarehouseSetup.Get() then
            Error(NoSetupFoundErr);
    end;

    /// <summary>
    /// GetItemRequestSetup.
    /// </summary>
    /// <param name="BETFNItemRequestSetup">VAR Record "BET FN Item Request Setup".</param>
    procedure GetItemRequestSetup(var BETFNItemRequestSetup: Record "BET FN Item Request Setup")
    var
        NoSetupFoundErr: Label 'No setup found for Item Request. Please open Page "Item Request Setup" to configure Item Request.';
    begin
        if not BETFNItemRequestSetup.Get() then
            Error(NoSetupFoundErr);
    end;

    /// <summary>
    /// GetQualityCheckSetup.
    /// </summary>
    /// <param name="BETFNQualityCheckSetup">VAR Record "BET FN Quality Check Setup".</param>
    procedure GetQualityCheckSetup(var BETFNQualityCheckSetup: Record "BET FN Quality Check Setup")
    var
        NoSetupFoundErr: Label 'No setup found for Quality Check. Please open Page "Quality Check Setup" to configure Quality Check.';
    begin
        if not BETFNQualityCheckSetup.Get() then
            Error(NoSetupFoundErr);
    end;

    /// <summary>
    /// GetProvidingSetup.
    /// </summary>
    /// <param name="BETFNProvidingSetup">VAR Record "BET FN Providing Setup".</param>
    procedure GetProvidingSetup(var BETFNProvidingSetup: Record "BET FN Providing Setup")
    var
        NoSetupFoundErr: Label 'No setup found for Providing. Please open Page "Providing Setup" to configure Providing.';
    begin
        if not BETFNProvidingSetup.Get() then
            Error(NoSetupFoundErr);
    end;

    #region error handling
    /// <summary>
    /// TestSetupFields.
    /// </summary>
    /// <param name="Type">Integer.</param>
    /// <param name="FieldNo">Integer.</param>
    procedure TestSetupFields(Type: Integer; FieldNo: Integer)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNPlanningSetup: Record "BET FN Planning Setup";
        BETFNPDMSetup: Record "BET FN PDM Setup";
        BETFNCommissionSetup: Record "BET FN Commission Setup";
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        BETFNQualityCheckSetup: Record "BET FN Quality Check Setup";
        BETFNProvidingSetup: Record "BET FN Providing Setup";
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        ErrorInfo: ErrorInfo;
        FieldNotFilledErr: Label 'Missing setting in "%1".', Comment = '%1 Tablecaption';
        FieldNoValueErr: Label 'The Field "%1" on Table "%2" has no value. Please specify one.', Comment = '%1 Fieldcaption, %2 Tablecaption';
        ActionCaptionErr: Label 'Open %1', Comment = '%1 Tablecaption';
        ActionName: Text;
        ActionCaption: Text;
    begin
        case Type of
            Database::"BET FN Fashion Setup":
                begin
                    GetFashionSetup(BETFNFashionSetup);
                    RecordRef.GetTable(BETFNFashionSetup);
                    ActionName := 'OpenFashionSetup';
                end;
            Database::"BET FN EDI Setup":
                begin
                    GetEDISetup(BETFNEDISetup);
                    RecordRef.GetTable(BETFNEDISetup);
                    ActionName := 'OpenEDISetup';
                end;
            Database::"BET FN Planning Setup":
                begin
                    GetPlanningSetup(BETFNPlanningSetup);
                    RecordRef.GetTable(BETFNPlanningSetup);
                    ActionName := 'OpenPlanningSetup';
                end;
            Database::"BET FN PDM Setup":
                begin
                    GetPDMSetup(BETFNPDMSetup);
                    RecordRef.GetTable(BETFNPDMSetup);
                    ActionName := 'OpenPDMSetup';
                end;
            Database::"BET FN Commission Setup":
                begin
                    GetCommissionSetup(BETFNCommissionSetup);
                    RecordRef.GetTable(BETFNCommissionSetup);
                    ActionName := 'OpenCommissionSetup';
                end;
            Database::"BET FN Intercompany Setup":
                begin
                    GetIntercompanySetup(BETFNIntercompanySetup);
                    RecordRef.GetTable(BETFNIntercompanySetup);
                    ActionName := 'OpenIntercompanySetup';
                end;
            Database::"BET FN BE Warehouse Setup":
                begin
                    GetWarehouseSetup(BETFNBEWarehouseSetup);
                    RecordRef.GetTable(BETFNBEWarehouseSetup);
                    ActionName := 'OpenWarehouseSetup';
                end;
            Database::"BET FN Item Request Setup":
                begin
                    GetItemRequestSetup(BETFNItemRequestSetup);
                    RecordRef.GetTable(BETFNItemRequestSetup);
                    ActionName := 'OpenItemRequestSetup';
                end;
            Database::"BET FN Quality Check Setup":
                begin
                    GetQualityCheckSetup(BETFNQualityCheckSetup);
                    RecordRef.GetTable(BETFNQualityCheckSetup);
                    ActionName := 'OpenQualityCheckSetup';
                end;
            Database::"BET FN Providing Setup":
                begin
                    GetProvidingSetup(BETFNProvidingSetup);
                    RecordRef.GetTable(BETFNProvidingSetup);
                    ActionName := 'OpenProvidingSetup';
                end;
        end;

        FieldRef := RecordRef.Field(FieldNo);
        ErrorInfo.DataClassification := ErrorInfo.DataClassification::CustomerContent;
        ErrorInfo.ErrorType := ErrorInfo.ErrorType::Client;
        ErrorInfo.Title := StrSubstNo(FieldNotFilledErr, RecordRef.Caption());
        ErrorInfo.Message := StrSubstNo(FieldNoValueErr, FieldRef.Caption(), RecordRef.Caption());
        ActionCaption := StrSubstNo(ActionCaptionErr, RecordRef.Caption());
        ErrorInfo.AddAction(ActionCaption, Codeunit::"BET FN Helpers - Setup", ActionName);
        Error(ErrorInfo);
    end;

    /// <summary>
    /// OpenFashionSetup.
    /// </summary>
    /// <param name="ReceivedErr">ErrorInfo.</param>
    procedure OpenFashionSetup(ReceivedErr: ErrorInfo)
    var
        BETFNFashionSetupPage: Page "BET FN Fashion Setup";
    begin
        BETFNFashionSetupPage.Run();
    end;

    /// <summary>
    /// OpenEDISetup.
    /// </summary>
    /// <param name="ReceivedErr">ErrorInfo.</param>
    procedure OpenEDISetup(ReceivedErr: ErrorInfo)
    var
        BETFNEDISetupPage: Page "BET FN EDI Setup";
    begin
        BETFNEDISetupPage.Run();
    end;

    /// <summary>
    /// OpenPlanningSetup.
    /// </summary>
    /// <param name="ReceivedErr">ErrorInfo.</param>
    procedure OpenPlanningSetup(ReceivedErr: ErrorInfo)
    var
        BETFNPlanningSetupPage: Page "BET FN Planning Setup";
    begin
        BETFNPlanningSetupPage.Run();
    end;

    /// <summary>
    /// OpenCommissionSetup.
    /// </summary>
    /// <param name="ReceivedErr">ErrorInfo.</param>
    procedure OpenCommissionSetup(ReceivedErr: ErrorInfo)
    var
        BETFNCommissionSetup: Page "BET FN Commission Setup";
    begin
        BETFNCommissionSetup.Run();
    end;

    /// <summary>
    /// OpenIntercompanySetup.
    /// </summary>
    /// <param name="ReceivedErr">ErrorInfo.</param>
    procedure OpenIntercompanySetup(ReceivedErr: ErrorInfo)
    var
        BETFNIntercompanySetup: Page "BET FN Intercompany Setup FN";
    begin
        BETFNIntercompanySetup.Run();
    end;

    /// <summary>
    /// OpenWarehouseSetup.
    /// </summary>
    /// <param name="ReceivedErr">ErrorInfo.</param>
    procedure OpenWarehouseSetup(ReceivedErr: ErrorInfo)
    var
        BETFNBEWarehouseSetup: Page "BET FN BE Warehouse Setup";
    begin
        BETFNBEWarehouseSetup.Run();
    end;

    /// <summary>
    /// OpenItemRequestSetup.
    /// </summary>
    /// <param name="ReceivedErr">ErrorInfo.</param>
    procedure OpenItemRequestSetup(ReceivedErr: ErrorInfo)
    var
        BETFNItemRequestSetup: Page "BET FN Item Request Setup";
    begin
        BETFNItemRequestSetup.Run();
    end;

    /// <summary>
    /// OpenQualityCheckSetup.
    /// </summary>
    /// <param name="ReceivedErr">ErrorInfo.</param>
    procedure OpenQualityCheckSetup(ReceivedErr: ErrorInfo)
    var
        BETFNQualityCheckSetup: Page "BET FN Quality Check Setup";
    begin
        BETFNQualityCheckSetup.Run();
    end;

    /// <summary>
    /// OpenProvidingSetup.
    /// </summary>
    /// <param name="ReceivedErr">ErrorInfo.</param>
    procedure OpenProvidingSetup(ReceivedErr: ErrorInfo)
    var
        BETFNProvidingSetup: Page "BET FN Providing Setup";
    begin
        BETFNProvidingSetup.Run();
    end;
    #endregion
}

