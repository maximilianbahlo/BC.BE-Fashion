/// <summary>
/// This codeunit contains generic helper functions related to setups and wizards.
/// [fn-core] [helpers] [edi] [intercompany]
/// </summary>
codeunit 5079260 "BET FN Helpers - Setup"
{


    procedure EnableLocationMandatory()
    var
        InventorySetup: Record "Inventory Setup";
    begin
        // beterna SKe 27.05.2019
        // Lagerortpflicht
        InventorySetup.LockTable();
        InventorySetup.Get();
        InventorySetup."Location Mandatory" := true;
        InventorySetup.Modify();
    end;

    procedure DisableLocationMandatory()
    var
        InventorySetup: Record "Inventory Setup";
    begin
        // beterna SKe 27.05.2019
        // Lagerortpflicht
        InventorySetup.LockTable();
        InventorySetup.Get();
        InventorySetup."Location Mandatory" := false;
        InventorySetup.Modify();
    end;

    procedure EnableSalesOrderReleaseChecks()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        // Verkaufsauftrag
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Order Type (Variable) Sal." := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableSalesOrderReleaseChecks()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        // Verkaufsauftrag
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Order Type (Variable) Sal." := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnablePurchOrderReleaseChecks()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        // Einkaufsbestellung
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Order Type (Variable) Pur." := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisablePurchOrderReleaseChecks()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 05.07.2019
        // Einkaufsbestellung
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Order Type (Variable) Pur." := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableCentralWhseAsDefaultLocationInSalesOrder()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Centr. Whse. Def. Loc. In SO" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableCentralWhseAsDefaultLocationInSalesOrder()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Centr. Whse. Def. Loc. In SO" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableItemHierarchy()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Division used" := true;
        BETFNFashionSetup."Main Waregroups used" := true;
        BETFNFashionSetup."Use Item Category" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableItemHierarchy()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Division used" := false;
        BETFNFashionSetup."Main Waregroups used" := false;
        BETFNFashionSetup."Use Item Category" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableFNItemVariant()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use FN Item Variant" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableFNItemVariant()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use FN Item Variant" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableInitQtyToShipInWhseShipment()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Init. Whse. Qty. to Ship" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableInitQtyToShipInWhseShipment()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Init. Whse. Qty. to Ship" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableReturnReasonInSalesDocs()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Sales Doc. Ret. Reason" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableReturnReasonInSalesDocs()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Sales Doc. Ret. Reason" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableUnitPriceCheckInSalesDocument()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Sales Doc. Unit Price" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableUnitPriceCheckInSalesDocument()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Sales Doc. Unit Price" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnablePostWithEmptVATBusPosGrAllowed()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup.PostWithEmptVATBusPosGrAllowed := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisablePostWithEmptVATBusPosGrAllowed()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup.PostWithEmptVATBusPosGrAllowed := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableBrandCheck()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        // Marken
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Brands used" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableBrandCheck()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        // Marken
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Brands used" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableWarehouseShimentChecks()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 20.06.2019
        // Warenausgang
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Whse. Ship. Status" := true;
        BETFNFashionSetup."Check Whse. Ship Ship. Agent" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableWarehouseShimentChecks()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 20.06.2019
        // Warenausgang
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Whse. Ship. Status" := false;
        BETFNFashionSetup."Check Whse. Ship Ship. Agent" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure DeleteItemJournalLines()
    var
        ItemJournalLine: Record "Item Journal Line";
    begin
        // beterna SKe 29.05.2019
        // Löschen aller Artikelbuchblattzeilen
        ItemJournalLine.Reset();
        ItemJournalLine.DeleteAll();
    end;

    procedure SetNoUnitCostAllowedOnLocation(var Location: Record Location)
    begin
        // beterna SKe 29.05.2019
        // Buchung ohne Einstandspreis erlauben
        Location."BET FN No Check Unit Cost Nec" := true;
        Location.Modify();
    end;

    procedure AllowPostingWithoutUnitCostOnAllLocations()
    var
        Location: Record Location;
    begin
        // beterna SKe 29.05.2019
        // Buchung ohne Einstandspreis auf allen Lagerorten erlauben
        Location.Reset();
        Location.LockTable();
        Location.ModifyAll("BET FN No Check Unit Cost Nec", true);
    end;

    procedure DisableDefaultBinLength()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
        // beterna SKe 29.05.2019
        // Vorgabelänge für Lagerplatzcode deaktivieren
        BETFNBEWarehouseSetup.LockTable();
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

    procedure EnableExpRecDateInPurchOrder()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 29.05.2019
        // Erw. WE-Datum EK-Bestellung
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check PO Exp. Rec. Date" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableExpRecDateInPurchOrder()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 29.05.2019
        // Erw. WE-Datum EK-Bestellung
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check PO Exp. Rec. Date" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableOrderDateInPurchOrder()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 29.05.2019
        // Bestelldatum EK-Bestellung
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check PO Order Date" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableOrderDateInPurchOrder()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 29.05.2019
        // Bestelldatum EK-Bestellung
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check PO Order Date" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableReturnReasonInPurchaseDocs()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Purch Doc. Ret. Reason" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableReturnReasonInPurchaseDocs()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Purch Doc. Ret. Reason" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure SetDefBinLengthToMax()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        Bin: Record Bin;
    begin
        // beterna SKe 07.06.2019
        // Standard Bin-Länge 20 Stellen
        BETFNBEWarehouseSetup.LockTable();
        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup."Field Length Bin Level 1" := MaxStrLen(Bin.Code);
        BETFNBEWarehouseSetup."Field Length Bin Level 2" := 0;
        BETFNBEWarehouseSetup."Field Length Bin Level 3" := 0;
        BETFNBEWarehouseSetup."Field Length Bin Level 4" := 0;
        BETFNBEWarehouseSetup."Field Length Bin Level 5" := 0;
        BETFNBEWarehouseSetup."Field Length Bin Level 6" := 0;
        BETFNBEWarehouseSetup.Modify();
    end;

    procedure InitWarehouseSetup()
    var
        WarehouseSetup: Record "Warehouse Setup";
    begin
        // beterna SKe 14.06.2019
        // Logistik Einrichtung
        WarehouseSetup.LockTable();
        WarehouseSetup.Get();
        WarehouseSetup."Shipment Posting Policy" := WarehouseSetup."Shipment Posting Policy"::"Stop and show the first posting error";
        WarehouseSetup."Receipt Posting Policy" := WarehouseSetup."Receipt Posting Policy"::"Stop and show the first posting error";
        WarehouseSetup.Modify();
    end;

    procedure EnableFashionIC()
    var
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
    begin
        // beterna SKe 27.06.2019
        // [intercompany] Fashion IC aktivieren
        BETFNIntercompanySetup.LockTable();
        BETFNIntercompanySetup.Get();
        BETFNIntercompanySetup."Use Fashion IC" := true;
        BETFNIntercompanySetup.Modify();
    end;

    procedure DisableFashionIC()
    var
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
    begin
        // beterna SKe 27.06.2019
        // [intercompany] Fashion IC deaktivieren
        BETFNIntercompanySetup.LockTable();
        BETFNIntercompanySetup.Get();
        BETFNIntercompanySetup."Use Fashion IC" := false;
        BETFNIntercompanySetup.Modify();
    end;

    procedure EnablePostDirectTransferWithFN()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna CLI 08.07.2019
        // Direkte Umlagerung mit FN aktivieren
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Post direct Transfer with FN" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisablePostDirectTransferWithFN()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna CLI 08.07.2019
        // Direkte Umlagerung mit FN deaktivieren
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Post direct Transfer with FN" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableArchiveDocuments()
    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        // beterna SKe 17.07.2019
        // Belege standardmäßig archivieren
        SalesReceivablesSetup.LockTable();
        SalesReceivablesSetup.Get();
        SalesReceivablesSetup."Archive Quotes" := SalesReceivablesSetup."Archive Quotes"::Always;
        SalesReceivablesSetup."Archive Orders" := true;
        SalesReceivablesSetup."Archive Blanket Orders" := true;
        SalesReceivablesSetup."Archive Return Orders" := true;
        SalesReceivablesSetup.Modify();
    end;

    procedure EnableSalesPricePerShipmentDate()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 06.08.2019
        // Verkaufspreis per Warenausg.-Datum
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Sales Price per Shipment Date" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableSalesPricePerShipmentDate()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 06.08.2019
        // Verkaufspreis per Warenausg.-Datum
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Sales Price per Shipment Date" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableItemVariantMandatoryForBOM()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 08.08.2019
        // Artikelvariantenpflicht in Stückliste
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Item Variant mandatory for BOM" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableItemVariantMandatoryForBOM()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 08.08.2019
        // Artikelvariantenpflicht in Stückliste
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Item Variant mandatory for BOM" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableNonGrossSalesPricenecess()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 23.12.2019
        // Verkaufspreispflicht in Verkaufsbelegen deaktivieren
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Non Gross Sales Price necess." := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableNonGrossSalesPricenecess()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 23.12.2019
        // Verkaufspreispflicht in Verkaufsbelegen deaktivieren
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Non Gross Sales Price necess." := false;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableUniqueBinCode()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
        BETFNBEWarehouseSetup.LockTable();
        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup."Unique Bin Code" := false;
        BETFNBEWarehouseSetup.Modify();
    end;

    procedure EnableUniqueBinCode()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
        BETFNBEWarehouseSetup.LockTable();
        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup."Unique Bin Code" := false;
        BETFNBEWarehouseSetup.Modify();
    end;

    procedure EnableCompleteWhseShipment()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Complete Whse. Shipment" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableCompleteWhseShipment()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Complete Whse. Shipment" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableCompleteWhseReceipts()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Complete Whse. Receipts" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableCompleteWhseReceipts()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Complete Whse. Receipts" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableUseCalendarForSale()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Calendar for Sale" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableUseCalendarForSale()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Calendar for Sale" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableUseCalendarForPurchase()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Calendar for Purchase" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableUseCalendarForPurchase()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Calendar for Purchase" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableUseVendorColourAsInternal()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Vendor Colour as Internal" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableUseVendorColourAsInternal()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.LockTable();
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
        BETFNBEWarehouseSetup.LockTable();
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
        BETFNBEWarehouseSetup.LockTable();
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
        BETFNFashionSetup.LockTable();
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
        BETFNEDISetup.LockTable();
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
        BETFNEDISetup.LockTable();
        BETFNEDISetup.Get();
        BETFNEDISetup."Create Master Data" := false;
        BETFNEDISetup.Modify();
    end;

    /// <summary>
    /// Enable fashion psting codeunits for whse receipt and shipment.
    /// </summary>
    procedure EnableUseFNWhsePostingCODs()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use FN Whse. Posting CODs" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// Disable fashion psting codeunits for whse receipt and shipment.
    /// </summary>
    procedure DisableUseFNWhsePostingCODs()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use FN Whse. Posting CODs" := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// Initialize EDI Setup with default BTE message names.
    /// </summary>
    procedure SetBTEEDIMessageNames()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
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
        // beterna SKe 26.07.2019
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

    procedure GetFashionICSetup(var BETFNIntercompanySetup: Record "BET FN Intercompany Setup")
    var
        NoSetupFoundErr: Label 'No setup found for BE-terna Fashion IC. Please open Page "BET FN Intercompany Setup" to configure BE-terna Fashion IC.';
    begin
        if not BETFNIntercompanySetup.Get() then
            Error(NoSetupFoundErr);
    end;

    procedure GetEDISetup(var BETFNEDISetup: Record "BET FN EDI Setup")
    var
        NoSetupFoundErr: Label 'No setup found for BE-terna Fashion EDI. Please open Page "BE-terna Fashion EDI Setup" to configure BE-terna Fashion EDI.';
    begin
        if not BETFNEDISetup.Get() then
            Error(NoSetupFoundErr);
    end;

    procedure GetPlanningSetup(var BETFNPlanningSetup: Record "BET FN Planning Setup")
    var
        NoSetupFoundErr: Label 'No setup found for Planning. Please open Page "Planning Setup" to configure Planning.';
    begin
        if not BETFNPlanningSetup.Get() then
            Error(NoSetupFoundErr);
    end;

    procedure GetPDMSetup(var BETFNPDMSetup: Record "BET FN PDM Setup")
    var
        NoSetupFoundErr: Label 'No setup found for PDM. Please open Page "PDM Setup" to configure PDM.';
    begin
        if not BETFNPDMSetup.Get() then
            Error(NoSetupFoundErr);
    end;

    procedure GetCommissionSetup(var BETFNCommissionSetup: Record "BET FN Commission Setup")
    var
        NoSetupFoundErr: Label 'No setup found for Commision. Please open Page "Commision Setup" to configure Commision.';
    begin
        if not BETFNCommissionSetup.Get() then
            Error(NoSetupFoundErr);
    end;

    procedure GetIntercompanySetup(var BETFNIntercompanySetup: Record "BET FN Intercompany Setup")
    var
        NoSetupFoundErr: Label 'No setup found for Intercompany. Please open Page "BE-terna Fashion Intercompany Setup" to configure Intercompany.';
    begin
        if not BETFNIntercompanySetup.Get() then
            Error(NoSetupFoundErr);
    end;

    procedure GetWarehouseSetup(var BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup")
    var
        NoSetupFoundErr: Label 'No setup found for Warehouse. Please open Page "BE-Warehouse Setup" to configure Warehouse.';
    begin
        if not BETFNBEWarehouseSetup.Get() then
            Error(NoSetupFoundErr);
    end;

    procedure GetItemRequestSetup(var BETFNItemRequestSetup: Record "BET FN Item Request Setup")
    var
        NoSetupFoundErr: Label 'No setup found for Item Request. Please open Page "Item Request Setup" to configure Item Request.';
    begin
        if not BETFNItemRequestSetup.Get() then
            Error(NoSetupFoundErr);
    end;

    procedure GetQualityCheckSetup(var BETFNQualityCheckSetup: Record "BET FN Quality Check Setup")
    var
        NoSetupFoundErr: Label 'No setup found for Quality Check. Please open Page "Quality Check Setup" to configure Quality Check.';
    begin
        if not BETFNQualityCheckSetup.Get() then
            Error(NoSetupFoundErr);
    end;

    procedure GetProvidingSetup(var BETFNProvidingSetup: Record "BET FN Providing Setup")
    var
        NoSetupFoundErr: Label 'No setup found for Providing. Please open Page "Providing Setup" to configure Providing.';
    begin
        if not BETFNProvidingSetup.Get() then
            Error(NoSetupFoundErr);
    end;

    #region error handling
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

    procedure OpenFashionSetup(ReceivedErr: ErrorInfo)
    var
        BETFNFashionSetupPage: Page "BET FN Fashion Setup";
    begin
        BETFNFashionSetupPage.Run();
    end;

    procedure OpenEDISetup(ReceivedErr: ErrorInfo)
    var
        BETFNEDISetupPage: Page "BET FN EDI Setup";
    begin
        BETFNEDISetupPage.Run();
    end;

    procedure OpenPlanningSetup(ReceivedErr: ErrorInfo)
    var
        BETFNPlanningSetupPage: Page "BET FN Planning Setup";
    begin
        BETFNPlanningSetupPage.Run();
    end;

    procedure OpenCommissionSetup(ReceivedErr: ErrorInfo)
    var
        BETFNCommissionSetup: Page "BET FN Commission Setup";
    begin
        BETFNCommissionSetup.Run();
    end;

    procedure OpenIntercompanySetup(ReceivedErr: ErrorInfo)
    var
        BETFNIntercompanySetup: Page "BET FN Intercompany Setup FN";
    begin
        BETFNIntercompanySetup.Run();
    end;

    procedure OpenWarehouseSetup(ReceivedErr: ErrorInfo)
    var
        BETFNBEWarehouseSetup: Page "BET FN BE Warehouse Setup";
    begin
        BETFNBEWarehouseSetup.Run();
    end;

    procedure OpenItemRequestSetup(ReceivedErr: ErrorInfo)
    var
        BETFNItemRequestSetup: Page "BET FN Item Request Setup";
    begin
        BETFNItemRequestSetup.Run();
    end;

    procedure OpenQualityCheckSetup(ReceivedErr: ErrorInfo)
    var
        BETFNQualityCheckSetup: Page "BET FN Quality Check Setup";
    begin
        BETFNQualityCheckSetup.Run();
    end;

    procedure OpenProvidingSetup(ReceivedErr: ErrorInfo)
    var
        BETFNProvidingSetup: Page "BET FN Providing Setup";
    begin
        BETFNProvidingSetup.Run();
    end;
    #endregion
}

