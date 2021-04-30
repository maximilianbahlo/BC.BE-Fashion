/// <summary>
/// COD wird genutzt zur Aktivierung, Initialisierung, Deaktivierung von Fashion Tests in CRONUS-Standardfunktionen.
/// COD wird nicht (!) genutzt zur Testdatenerstellung -> Codeunit "BET FN Create FN Demo Data"
/// </summary>
codeunit 92025 "BET FN Initialize BE-Fashion"
{

    trigger OnRun()
    begin
    end;

    /// <summary>
    /// Grundlegende Fashion Einrichtung aktivieren
    /// </summary>
    procedure EnableFNChecksForTestingWithConfirm()
    var
        EnableDefValuesQst: Label 'Set Fashion Setup to default values?';
        OverwriteExistSetupQst: Label 'Overwrite existing setup?';
    begin
        if Confirm(EnableDefValuesQst, false) then
            if Confirm(OverwriteExistSetupQst) then
                EnableDefaultFNChecks();
    end;

    /// <summary>
    /// Grundlegende Fashion Einrichtung deaktivieren
    /// </summary>
    procedure DisableFNChecksForTestingWithConfirm()
    var
        DisableDefValuesQst: Label 'Deactivate default values in Fashion Setup?';
        OverwriteExistSetupQst: Label 'Overwrite existing setup?';
    begin
        if Confirm(DisableDefValuesQst, false) then
            if Confirm(OverwriteExistSetupQst) then
                DisableDefaultFNChecks();
    end;

    /// <summary>
    /// Standard Fashionchecks aktivieren
    /// </summary>
    procedure EnableDefaultFNChecks()
    begin
        // Lagerortpflicht
        EnableLocationMandatory();

        // Verkaufsauftrag
        EnableSalesOrderReleaseChecks();
        EnableCentralWhseAsDefaultLocationInSalesOrder();
        EnableUnitPriceCheckInSalesDocument();

        // Artikelhierarchie
        EnableItemHierarchy();

        // FN Artikelvariante
        EnableFNItemVariant();

        // Warenausgang
        EnableInitQtyToShipInWhseShipment();
        EnableWarehouseShimentChecks();
        EnableCompleteWhseShipment();

        // Wareneingang
        EnableCompleteWhseReceipts();

        // Reklagrund in Verkaufsgutschrif & -reklamation
        EnableReturnReasonInSalesDocs();

        // Reklagrund in Einkaufsgutschrif & -reklamation
        EnableReturnReasonInPurchaseDocs();

        // Buchungsgruppen
        DisablePostWithEmptVATBusPosGrAllowed(); // Buchung ohne Buchungsgruppe verbieten

        // Marke
        EnableBrandCheck();

        // EK-Bestellung
        EnableExpRecDateInPurchOrder();
        EnableOrderDateInPurchOrder();
        EnablePurchOrderReleaseChecks();

        // BE.Warehouse Setup
        // Vorgabelänge für Lagerplatzcode deaktivieren
        DisableDefaultBinLength();

        // Warehouse Setup
        InitWarehouseSetup();

        // Fashion IC
        EnableFashionIC();

        // Direkte Umlagerung mit FN aktivieren
        EnablePostDirectTransferWithFN();

        // Artikelvariantenpflicht in Stückliste
        EnableItemVariantMandatoryForBOM();

        // Verkaufspreispflicht in Verkaufsbelegen aktivieren
        DisableNonGrossSalesPricenecess();
    end;

    /// <summary>
    /// Standard Fashionchecks deaktivieren
    /// </summary>
    procedure DisableDefaultFNChecks()
    begin
        // Lagerortpflicht
        DisableLocationMandatory();

        // Verkaufsauftrag
        DisableSalesOrderReleaseChecks();
        DisableCentralWhseAsDefaultLocationInSalesOrder();
        DisableUnitPriceCheckInSalesDocument();

        // Artikelhierarchie
        DisableItemHierarchy();

        // FN Artikelvariante
        DisableFNItemVariant();

        // Warenausgang
        DisableInitQtyToShipInWhseShipment();
        DisableWarehouseShimentChecks();
        DisableCompleteWhseShipment();

        // Wareneingang
        DisableCompleteWhseReceipts();

        // Reklagrund in Verkaufsgutschrif & -reklamation
        DisableReturnReasonInSalesDocs();

        // Reklagrund in Einkaufsgutschrif & -reklamation
        DisableReturnReasonInPurchaseDocs();

        // Buchungsgruppen
        EnablePostWithEmptVATBusPosGrAllowed(); // Buchung ohne Buchungsgruppe erlauben

        // Marke
        DisableBrandCheck();

        // Buchen ohne Einstandspreis erlauben
        AllowPostingWithoutUnitCostOnAllLocations();

        // Vorgabelänge für Lagerplatzcode deaktivieren
        DisableDefaultBinLength();

        // EK-Bestellung
        DisableExpRecDateInPurchOrder();
        DisableOrderDateInPurchOrder();
        DisablePurchOrderReleaseChecks();

        // Fashion IC
        DisableFashionIC();

        // Direkte Umlagerung mit FN deaktivieren
        DisablePostDirectTransferWithFN();

        // Artikelvariantenpflicht in Stückliste
        DisableItemVariantMandatoryForBOM();

        // Verkaufspreispflicht in Verkaufsbelegen aktivieren
        EnableNonGrossSalesPricenecess();
    end;

    procedure EnableLocationMandatory()
    var
        InventorySetup: Record "Inventory Setup";
    begin
        // beterna SKe 27.05.2019
        // Lagerortpflicht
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
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Order Type (Variable) Pur." := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableCentralWhseAsDefaultLocationInSalesOrder()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Centr. Whse. Def. Loc. In SO" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableCentralWhseAsDefaultLocationInSalesOrder()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Centr. Whse. Def. Loc. In SO" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableItemHierarchy()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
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
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use FN Item Variant" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableFNItemVariant()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use FN Item Variant" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableInitQtyToShipInWhseShipment()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Init. Whse. Qty. to Ship" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableInitQtyToShipInWhseShipment()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Init. Whse. Qty. to Ship" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableReturnReasonInSalesDocs()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Sales Doc. Ret. Reason" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableReturnReasonInSalesDocs()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Sales Doc. Ret. Reason" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableUnitPriceCheckInSalesDocument()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Sales Doc. Unit Price" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableUnitPriceCheckInSalesDocument()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Sales Doc. Unit Price" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnablePostWithEmptVATBusPosGrAllowed()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.Get();
        BETFNFashionSetup.PostWithEmptVATBusPosGrAllowed := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisablePostWithEmptVATBusPosGrAllowed()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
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

    local procedure AllowPostingWithoutUnitCostOnAllLocations()
    var
        Location: Record Location;
    begin
        // beterna SKe 29.05.2019
        // Buchung ohne Einstandspreis auf allen Lagerorten erlauben
        Location.Reset();
        Location.ModifyAll("BET FN No Check Unit Cost Nec", true);
    end;

    procedure DisableDefaultBinLength()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
        // beterna SKe 29.05.2019
        // Vorgabelänge für Lagerplatzcode deaktivieren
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
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check PO Order Date" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableReturnReasonInPurchaseDocs()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Purch Doc. Ret. Reason" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableReturnReasonInPurchaseDocs()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Purch Doc. Ret. Reason" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure DeleteWhseDocs()
    var
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
    begin
        // beterna SKe 04.06.2019
        // Lagerbelege löschen
        // WA
        WarehouseShipmentHeader.DeleteAll();
        WarehouseShipmentLine.DeleteAll();

        // WE
        WarehouseReceiptHeader.DeleteAll();
        WarehouseReceiptLine.DeleteAll();
    end;

    procedure SetDefBinLengthToMax()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        Bin: Record Bin;
    begin
        // beterna SKe 07.06.2019
        // Standard Bin-Länge 20 Stellen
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
        // Fashion IC aktivieren
        BETFNIntercompanySetup.Get();
        BETFNIntercompanySetup."Use Fashion IC" := true;
        BETFNIntercompanySetup.Modify();
    end;

    procedure DisableFashionIC()
    var
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
    begin
        // beterna SKe 27.06.2019
        // Fashion IC deaktivieren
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
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Non Gross Sales Price necess." := false;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableUniqueBinCode()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup."Unique Bin Code" := false;
        BETFNBEWarehouseSetup.Modify();
    end;

    procedure EnableUniqueBinCode()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup."Unique Bin Code" := false;
        BETFNBEWarehouseSetup.Modify();
    end;

    procedure EnableCompleteWhseShipment()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Complete Whse. Shipment" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableCompleteWhseShipment()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Complete Whse. Shipment" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableCompleteWhseReceipts()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Complete Whse. Receipts" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableCompleteWhseReceipts()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Complete Whse. Receipts" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableUseCalendarForSale()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Calendar for Sale" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableUseCalendarForSale()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Calendar for Sale" := false;
        BETFNFashionSetup.Modify();
    end;

    procedure EnableUseCalendarForPurchase()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Calendar for Purchase" := true;
        BETFNFashionSetup.Modify();
    end;

    procedure DisableUseCalendarForPurchase()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Calendar for Purchase" := false;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// Nachgelagerte FN Whse Buchung aktivieren
    /// </summary>
    procedure EnableFNWhseEntryPosting()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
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
        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup."Fashion Whse. Entry Posting" := false;
        BETFNBEWarehouseSetup.Modify();
    end;

}

