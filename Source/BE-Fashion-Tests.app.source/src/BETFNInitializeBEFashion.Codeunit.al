/// <summary>
/// COD wird genutzt zur Aktivierung, Initialisierung, Deaktivierung von Fashion Tests in CRONUS-Standardfunktionen.
/// COD wird nicht (!) genutzt zur Testdatenerstellung -> Codeunit "BET FN Create FN Demo Data"
/// </summary>
codeunit 92025 "BET FN Initialize BE-Fashion"
{

    trigger OnRun()
    begin
    end;

    var
        LibraryWarehouse: Codeunit "Library - Warehouse";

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
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        // Verkaufsauftrag
        FashionSetup.Get();
        FashionSetup."Use Order Type (Variable) Sal." := true;
        FashionSetup.Modify();
    end;

    procedure DisableSalesOrderReleaseChecks()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        // Verkaufsauftrag
        FashionSetup.Get();
        FashionSetup."Use Order Type (Variable) Sal." := false;
        FashionSetup.Modify();
    end;

    procedure EnablePurchOrderReleaseChecks()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        // Einkaufsbestellung
        FashionSetup.Get();
        FashionSetup."Use Order Type (Variable) Pur." := true;
        FashionSetup.Modify();
    end;

    procedure DisablePurchOrderReleaseChecks()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 05.07.2019
        // Einkaufsbestellung
        FashionSetup.Get();
        FashionSetup."Use Order Type (Variable) Pur." := false;
        FashionSetup.Modify();
    end;

    procedure EnableCentralWhseAsDefaultLocationInSalesOrder()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup.Get();
        FashionSetup."Centr. Whse. Def. Loc. In SO" := true;
        FashionSetup.Modify();
    end;

    procedure DisableCentralWhseAsDefaultLocationInSalesOrder()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup.Get();
        FashionSetup."Centr. Whse. Def. Loc. In SO" := false;
        FashionSetup.Modify();
    end;

    procedure EnableItemHierarchy()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup.Get();
        FashionSetup."Division used" := true;
        FashionSetup."Main Waregroups used" := true;
        FashionSetup."Use Item Category" := true;
        FashionSetup.Modify();
    end;

    procedure DisableItemHierarchy()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup.Get();
        FashionSetup."Division used" := false;
        FashionSetup."Main Waregroups used" := false;
        FashionSetup."Use Item Category" := false;
        FashionSetup.Modify();
    end;

    procedure EnableFNItemVariant()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup.Get();
        FashionSetup."Use FN Item Variant" := true;
        FashionSetup.Modify();
    end;

    procedure DisableFNItemVariant()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup.Get();
        FashionSetup."Use FN Item Variant" := false;
        FashionSetup.Modify();
    end;

    procedure EnableInitQtyToShipInWhseShipment()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup.Get();
        FashionSetup."Init. Whse. Qty. to Ship" := true;
        FashionSetup.Modify();
    end;

    procedure DisableInitQtyToShipInWhseShipment()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup.Get();
        FashionSetup."Init. Whse. Qty. to Ship" := false;
        FashionSetup.Modify();
    end;

    procedure EnableReturnReasonInSalesDocs()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup.Get();
        FashionSetup."Check Sales Doc. Ret. Reason" := true;
        FashionSetup.Modify();
    end;

    procedure DisableReturnReasonInSalesDocs()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup.Get();
        FashionSetup."Check Sales Doc. Ret. Reason" := false;
        FashionSetup.Modify();
    end;

    procedure EnableUnitPriceCheckInSalesDocument()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup.Get();
        FashionSetup."Check Sales Doc. Unit Price" := true;
        FashionSetup.Modify();
    end;

    procedure DisableUnitPriceCheckInSalesDocument()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup.Get();
        FashionSetup."Check Sales Doc. Unit Price" := false;
        FashionSetup.Modify();
    end;

    procedure EnablePostWithEmptVATBusPosGrAllowed()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup.Get();
        FashionSetup.PostWithEmptVATBusPosGrAllowed := true;
        FashionSetup.Modify();
    end;

    procedure DisablePostWithEmptVATBusPosGrAllowed()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup.Get();
        FashionSetup.PostWithEmptVATBusPosGrAllowed := false;
        FashionSetup.Modify();
    end;

    procedure EnableBrandCheck()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        // Marken
        FashionSetup.Get();
        FashionSetup."Brands used" := true;
        FashionSetup.Modify();
    end;

    procedure DisableBrandCheck()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        // Marken
        FashionSetup.Get();
        FashionSetup."Brands used" := false;
        FashionSetup.Modify();
    end;

    procedure EnableWarehouseShimentChecks()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 20.06.2019
        // Warenausgang
        FashionSetup.Get();
        FashionSetup."Check Whse. Ship. Status" := true;
        FashionSetup."Check Whse. Ship Ship. Agent" := true;
        FashionSetup.Modify();
    end;

    procedure DisableWarehouseShimentChecks()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 20.06.2019
        // Warenausgang
        FashionSetup.Get();
        FashionSetup."Check Whse. Ship. Status" := false;
        FashionSetup."Check Whse. Ship Ship. Agent" := false;
        FashionSetup.Modify();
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
        BEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
        // beterna SKe 29.05.2019
        // Vorgabelänge für Lagerplatzcode deaktivieren
        if BEWarehouseSetup.Get() then begin
            BEWarehouseSetup."Field Length Bin Level 1" := 0;
            BEWarehouseSetup."Field Length Bin Level 2" := 0;
            BEWarehouseSetup."Field Length Bin Level 3" := 0;
            BEWarehouseSetup."Field Length Bin Level 4" := 0;
            BEWarehouseSetup."Field Length Bin Level 5" := 0;
            BEWarehouseSetup."Field Length Bin Level 6" := 0;
            BEWarehouseSetup.Modify();
        end;
    end;

    /// <summary>
    /// Create warehouse journal template and batch name for be-warehouse setup.
    /// </summary>
    procedure InitMDEWhseJournal(LocationCode: Code[10])
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        WarehouseJournalTemplate: Record "Warehouse Journal Template";
        WarehouseJournalBatch: Record "Warehouse Journal Batch";
    begin
        // beterna SKe 29.05.2019
        // Vorgabelänge für Lagerplatzcode deaktivieren
        BETFNBEWarehouseSetup.Get();
        LibraryWarehouse.CreateWhseJournalTemplate(WarehouseJournalTemplate, WarehouseJournalTemplate.Type::Item);
        LibraryWarehouse.CreateWhseJournalBatch(WarehouseJournalBatch, WarehouseJournalTemplate.Name, LocationCode);
        BETFNBEWarehouseSetup."MDE Whse. J. Template" := WarehouseJournalTemplate.Name;
        BETFNBEWarehouseSetup."MDE Whse. J. Batch Name" := WarehouseJournalBatch.Name;
        BETFNBEWarehouseSetup.Modify();
    end;

    procedure EnableExpRecDateInPurchOrder()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 29.05.2019
        // Erw. WE-Datum EK-Bestellung
        FashionSetup.Get();
        FashionSetup."Check PO Exp. Rec. Date" := true;
        FashionSetup.Modify();
    end;

    procedure DisableExpRecDateInPurchOrder()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 29.05.2019
        // Erw. WE-Datum EK-Bestellung
        FashionSetup.Get();
        FashionSetup."Check PO Exp. Rec. Date" := false;
        FashionSetup.Modify();
    end;

    procedure EnableOrderDateInPurchOrder()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 29.05.2019
        // Bestelldatum EK-Bestellung
        FashionSetup.Get();
        FashionSetup."Check PO Order Date" := true;
        FashionSetup.Modify();
    end;

    procedure DisableOrderDateInPurchOrder()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 29.05.2019
        // Bestelldatum EK-Bestellung
        FashionSetup.Get();
        FashionSetup."Check PO Order Date" := false;
        FashionSetup.Modify();
    end;

    procedure EnableReturnReasonInPurchaseDocs()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup.Get();
        FashionSetup."Check Purch Doc. Ret. Reason" := true;
        FashionSetup.Modify();
    end;

    procedure DisableReturnReasonInPurchaseDocs()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup.Get();
        FashionSetup."Check Purch Doc. Ret. Reason" := false;
        FashionSetup.Modify();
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
        BEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        Bin: Record Bin;
    begin
        // beterna SKe 07.06.2019
        // Standard Bin-Länge 20 Stellen
        BEWarehouseSetup.Get();
        BEWarehouseSetup."Field Length Bin Level 1" := MaxStrLen(Bin.Code);
        BEWarehouseSetup."Field Length Bin Level 2" := 0;
        BEWarehouseSetup."Field Length Bin Level 3" := 0;
        BEWarehouseSetup."Field Length Bin Level 4" := 0;
        BEWarehouseSetup."Field Length Bin Level 5" := 0;
        BEWarehouseSetup."Field Length Bin Level 6" := 0;
        BEWarehouseSetup.Modify();
    end;


    procedure InitWarehouseSetup()
    var
        WhseSetup: Record "Warehouse Setup";
    begin
        // beterna SKe 14.06.2019
        // Logistik Einrichtung
        WhseSetup.Get();
        WhseSetup."Shipment Posting Policy" := WhseSetup."Shipment Posting Policy"::"Stop and show the first posting error";
        WhseSetup."Receipt Posting Policy" := WhseSetup."Receipt Posting Policy"::"Stop and show the first posting error";
        WhseSetup.Modify();
    end;


    procedure EnableFashionIC()
    var
        ICSetup: Record "BET FN Intercompany Setup";
    begin
        // beterna SKe 27.06.2019
        // Fashion IC aktivieren
        ICSetup.Get();
        ICSetup."Use Fashion IC" := true;
        ICSetup.Modify();
    end;


    procedure DisableFashionIC()
    var
        ICSetup: Record "BET FN Intercompany Setup";
    begin
        // beterna SKe 27.06.2019
        // Fashion IC deaktivieren
        ICSetup.Get();
        ICSetup."Use Fashion IC" := false;
        ICSetup.Modify();
    end;


    procedure EnablePostDirectTransferWithFN()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna CLI 08.07.2019
        // Direkte Umlagerung mit FN aktivieren
        FashionSetup.Get();
        FashionSetup."Post direct Transfer with FN" := true;
        FashionSetup.Modify();
    end;


    procedure DisablePostDirectTransferWithFN()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna CLI 08.07.2019
        // Direkte Umlagerung mit FN deaktivieren
        FashionSetup.Get();
        FashionSetup."Post direct Transfer with FN" := false;
        FashionSetup.Modify();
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
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 06.08.2019
        // Verkaufspreis per Warenausg.-Datum
        FashionSetup.Get();
        FashionSetup."Sales Price per Shipment Date" := true;
        FashionSetup.Modify();
    end;


    procedure DisableSalesPricePerShipmentDate()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 06.08.2019
        // Verkaufspreis per Warenausg.-Datum
        FashionSetup.Get();
        FashionSetup."Sales Price per Shipment Date" := false;
        FashionSetup.Modify();
    end;


    procedure EnableItemVariantMandatoryForBOM()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 08.08.2019
        // Artikelvariantenpflicht in Stückliste
        FashionSetup.Get();
        FashionSetup."Item Variant mandatory for BOM" := true;
        FashionSetup.Modify();
    end;


    procedure DisableItemVariantMandatoryForBOM()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 08.08.2019
        // Artikelvariantenpflicht in Stückliste
        FashionSetup.Get();
        FashionSetup."Item Variant mandatory for BOM" := false;
        FashionSetup.Modify();
    end;

    procedure EnableNonGrossSalesPricenecess()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 23.12.2019
        // Verkaufspreispflicht in Verkaufsbelegen deaktivieren
        FashionSetup.Get();
        FashionSetup."Non Gross Sales Price necess." := true;
        FashionSetup.Modify();
    end;

    procedure DisableNonGrossSalesPricenecess()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 23.12.2019
        // Verkaufspreispflicht in Verkaufsbelegen deaktivieren
        FashionSetup.Get();
        FashionSetup."Non Gross Sales Price necess." := false;
        FashionSetup.Modify();
    end;

    procedure DisableUniqueBinCode()
    var
        BEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
        BEWarehouseSetup.Get();
        BEWarehouseSetup."Unique Bin Code" := false;
        BEWarehouseSetup.Modify();
    end;

    procedure EnableUniqueBinCode()
    var
        BEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
        BEWarehouseSetup.Get();
        BEWarehouseSetup."Unique Bin Code" := false;
        BEWarehouseSetup.Modify();
    end;

    procedure EnableCompleteWhseShipment()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        FashionSetup.Get();
        FashionSetup."Complete Whse. Shipment" := true;
        FashionSetup.Modify();
    end;

    procedure DisableCompleteWhseShipment()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        FashionSetup.Get();
        FashionSetup."Complete Whse. Shipment" := false;
        FashionSetup.Modify();
    end;

    procedure EnableCompleteWhseReceipts()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        FashionSetup.Get();
        FashionSetup."Complete Whse. Receipts" := true;
        FashionSetup.Modify();
    end;

    procedure DisableCompleteWhseReceipts()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        FashionSetup.Get();
        FashionSetup."Complete Whse. Receipts" := false;
        FashionSetup.Modify();
    end;

    procedure EnableUseCalendarForSale()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        FashionSetup_LT.Get();
        FashionSetup_LT."Use Calendar for Sale" := true;
        FashionSetup_LT.Modify();
    end;

    procedure DisableUseCalendarForSale()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        FashionSetup_LT.Get();
        FashionSetup_LT."Use Calendar for Sale" := false;
        FashionSetup_LT.Modify();
    end;

    procedure EnableUseCalendarForPurchase()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        FashionSetup_LT.Get();
        FashionSetup_LT."Use Calendar for Purchase" := true;
        FashionSetup_LT.Modify();
    end;

    procedure DisableUseCalendarForPurchase()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        FashionSetup_LT.Get();
        FashionSetup_LT."Use Calendar for Purchase" := false;
        FashionSetup_LT.Modify();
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

