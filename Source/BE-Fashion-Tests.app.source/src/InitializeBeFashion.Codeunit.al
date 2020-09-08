codeunit 92025 "Initialize Be-Fashion"
{
    // COD wird genutzt zur Aktivierung, Initialisierung, Deaktivierung von Fashion Tests in CRONUS-Standardfunktionen.
    // COD wird nicht (!) genutzt zur Testdatenerstellung -> CreateFashionDemoData.Codeunit.al
    // beterna SKe 27.05.2019 - erstellt.
    // beterna CLI 08.07.2019 - erweitert um Prüfung "Post Direct Transfer with FN"

    trigger OnRun()
    begin
    end;

    procedure EnableFNChecksForTestingWithConfirm()
    var
        EnableDefValuesQst: Label 'Set Fashion Setup to default values?';
        OverwriteExistSetupQst: Label 'Overwrite existing setup?';
    begin
        // beterna SKe 29.05.2019
        // Grundlegende Fashion Einrichtung aktivieren
        if Confirm(EnableDefValuesQst, false) then
            if Confirm(OverwriteExistSetupQst) then
                EnableDefaultFNChecks();
    end;

    procedure DisableFNChecksForTestingWithConfirm()
    var
        DisableDefValuesQst: Label 'Deactivate default values in Fashion Setup?';
        OverwriteExistSetupQst: Label 'Overwrite existing setup?';
    begin
        // beterna SKe 29.05.2019
        // Grundlegende Fashion Einrichtung deaktivieren
        if Confirm(DisableDefValuesQst, false) then
            if Confirm(OverwriteExistSetupQst) then
                DisableDefaultFNChecks();
    end;

    procedure EnableDefaultFNChecks()
    begin
        // beterna SKe 27.05.2019
        // Standard Fashionchecks aktivieren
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

        // Warenausgang
        EnableWarehouseShimentChecks();

        // Fashion IC
        EnableFashionIC();

        // Direkte Umlagerung mit FN aktivieren
        EnablePostDirectTransferWithFN();

        // Artikelvariantenpflicht in Stückliste
        EnableItemVariantMandatoryForBOM();

        // Verkaufspreispflicht in Verkaufsbelegen aktivieren
        DisableNonGrossSalesPricenecess();
    end;

    procedure DisableDefaultFNChecks()
    begin
        // beterna SKe 27.05.2019
        // Standard Fashionchecks deaktivieren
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

        // Warenausgang
        DisableWarehouseShimentChecks();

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
        InventorySetup_LT: Record "Inventory Setup";
    begin
        // beterna SKe 27.05.2019
        // Lagerortpflicht
        InventorySetup_LT.Get();
        InventorySetup_LT."Location Mandatory" := true;
        InventorySetup_LT.Modify();
    end;

    procedure DisableLocationMandatory()
    var
        InventorySetup_LT: Record "Inventory Setup";
    begin
        // beterna SKe 27.05.2019
        // Lagerortpflicht
        InventorySetup_LT.Get();
        InventorySetup_LT."Location Mandatory" := false;
        InventorySetup_LT.Modify();
    end;

    procedure EnableSalesOrderReleaseChecks()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        // Verkaufsauftrag
        FashionSetup_LT.Get();
        FashionSetup_LT."Use Order Type (Variable) Sal." := true;
        FashionSetup_LT.Modify();
    end;

    procedure DisableSalesOrderReleaseChecks()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        // Verkaufsauftrag
        FashionSetup_LT.Get();
        FashionSetup_LT."Use Order Type (Variable) Sal." := false;
        FashionSetup_LT.Modify();
    end;

    procedure EnablePurchOrderReleaseChecks()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        // Einkaufsbestellung
        FashionSetup_LT.Get();
        FashionSetup_LT."Use Order Type (Variable) Pur." := true;
        FashionSetup_LT.Modify();
    end;

    procedure DisablePurchOrderReleaseChecks()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 05.07.2019
        // Einkaufsbestellung
        FashionSetup_LT.Get();
        FashionSetup_LT."Use Order Type (Variable) Pur." := false;
        FashionSetup_LT.Modify();
    end;

    procedure EnableCentralWhseAsDefaultLocationInSalesOrder()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup_LT.Get();
        FashionSetup_LT."Centr. Whse. Def. Loc. In SO" := true;
        FashionSetup_LT.Modify();
    end;

    procedure DisableCentralWhseAsDefaultLocationInSalesOrder()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup_LT.Get();
        FashionSetup_LT."Centr. Whse. Def. Loc. In SO" := false;
        FashionSetup_LT.Modify();
    end;

    procedure EnableItemHierarchy()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup_LT.Get();
        FashionSetup_LT."Division used" := true;
        FashionSetup_LT."Main Waregroups used" := true;
        FashionSetup_LT."Use Item Category" := true;
        FashionSetup_LT.Modify();
    end;

    procedure DisableItemHierarchy()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup_LT.Get();
        FashionSetup_LT."Division used" := false;
        FashionSetup_LT."Main Waregroups used" := false;
        FashionSetup_LT."Use Item Category" := false;
        FashionSetup_LT.Modify();
    end;

    procedure EnableFNItemVariant()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup_LT.Get();
        FashionSetup_LT."Use FN Item Variant" := true;
        FashionSetup_LT.Modify();
    end;

    procedure DisableFNItemVariant()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup_LT.Get();
        FashionSetup_LT."Use FN Item Variant" := false;
        FashionSetup_LT.Modify();
    end;

    procedure EnableInitQtyToShipInWhseShipment()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup_LT.Get();
        FashionSetup_LT."Init. Whse. Qty. to Ship" := true;
        FashionSetup_LT.Modify();
    end;

    procedure DisableInitQtyToShipInWhseShipment()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup_LT.Get();
        FashionSetup_LT."Init. Whse. Qty. to Ship" := false;
        FashionSetup_LT.Modify();
    end;

    procedure EnableReturnReasonInSalesDocs()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup_LT.Get();
        FashionSetup_LT."Check Sales Doc. Ret. Reason" := true;
        FashionSetup_LT.Modify();
    end;

    procedure DisableReturnReasonInSalesDocs()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup_LT.Get();
        FashionSetup_LT."Check Sales Doc. Ret. Reason" := false;
        FashionSetup_LT.Modify();
    end;

    procedure EnableUnitPriceCheckInSalesDocument()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup_LT.Get();
        FashionSetup_LT."Check Sales Doc. Unit Price" := true;
        FashionSetup_LT.Modify();
    end;

    procedure DisableUnitPriceCheckInSalesDocument()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup_LT.Get();
        FashionSetup_LT."Check Sales Doc. Unit Price" := false;
        FashionSetup_LT.Modify();
    end;

    procedure EnablePostWithEmptVATBusPosGrAllowed()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup_LT.Get();
        FashionSetup_LT.PostWithEmptVATBusPosGrAllowed := true;
        FashionSetup_LT.Modify();
    end;

    procedure DisablePostWithEmptVATBusPosGrAllowed()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup_LT.Get();
        FashionSetup_LT.PostWithEmptVATBusPosGrAllowed := false;
        FashionSetup_LT.Modify();
    end;

    procedure EnableBrandCheck()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        // Marken
        FashionSetup_LT.Get();
        FashionSetup_LT."Brands used" := true;
        FashionSetup_LT.Modify();
    end;

    procedure DisableBrandCheck()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        // Marken
        FashionSetup_LT.Get();
        FashionSetup_LT."Brands used" := false;
        FashionSetup_LT.Modify();
    end;

    procedure EnableWarehouseShimentChecks()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 20.06.2019
        // Warenausgang
        FashionSetup_LT.Get();
        FashionSetup_LT."Check Whse. Ship. Status" := true;
        FashionSetup_LT."Check Whse. Ship Ship. Agent" := true;
        FashionSetup_LT.Modify();
    end;

    procedure DisableWarehouseShimentChecks()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 20.06.2019
        // Warenausgang
        FashionSetup_LT.Get();
        FashionSetup_LT."Check Whse. Ship. Status" := false;
        FashionSetup_LT."Check Whse. Ship Ship. Agent" := false;
        FashionSetup_LT.Modify();
    end;

    procedure DeleteItemJournalLines()
    var
        ItemJournalLine_LT: Record "Item Journal Line";
    begin
        // beterna SKe 29.05.2019
        // Löschen aller Artikelbuchblattzeilen
        ItemJournalLine_LT.Reset();
        ItemJournalLine_LT.DeleteAll();
    end;

    procedure SetNoUnitCostAllowedOnLocation(var Location_PT: Record Location)
    begin
        // beterna SKe 29.05.2019
        // Buchung ohne Einstandspreis erlauben
        Location_PT."No Check Unit Cost necessary" := true;
        Location_PT.Modify();
    end;

    local procedure AllowPostingWithoutUnitCostOnAllLocations()
    var
        Location_LT: Record Location;
    begin
        // beterna SKe 29.05.2019
        // Buchung ohne Einstandspreis auf allen Lagerorten erlauben
        Location_LT.Reset();
        Location_LT.ModifyAll("No Check Unit Cost necessary", true);
    end;

    procedure DisableDefaultBinLength()
    var
        BEWarehouseSetup_LT: Record "BE.Warehouse Setup";
    begin
        // beterna SKe 29.05.2019
        // Vorgabelänge für Lagerplatzcode deaktivieren
        if BEWarehouseSetup_LT.Get() then begin
            BEWarehouseSetup_LT."Field Length Bin Level 1" := 0;
            BEWarehouseSetup_LT."Field Length Bin Level 2" := 0;
            BEWarehouseSetup_LT."Field Length Bin Level 3" := 0;
            BEWarehouseSetup_LT."Field Length Bin Level 4" := 0;
            BEWarehouseSetup_LT."Field Length Bin Level 5" := 0;
            BEWarehouseSetup_LT."Field Length Bin Level 6" := 0;
            BEWarehouseSetup_LT.Modify();
        end;
    end;

    procedure EnableExpRecDateInPurchOrder()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 29.05.2019
        // Erw. WE-Datum EK-Bestellung
        FashionSetup_LT.Get();
        FashionSetup_LT."Check PO Exp. Rec. Date" := true;
        FashionSetup_LT.Modify();
    end;

    procedure DisableExpRecDateInPurchOrder()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 29.05.2019
        // Erw. WE-Datum EK-Bestellung
        FashionSetup_LT.Get();
        FashionSetup_LT."Check PO Exp. Rec. Date" := false;
        FashionSetup_LT.Modify();
    end;

    procedure EnableOrderDateInPurchOrder()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 29.05.2019
        // Bestelldatum EK-Bestellung
        FashionSetup_LT.Get();
        FashionSetup_LT."Check PO Order Date" := true;
        FashionSetup_LT.Modify();
    end;

    procedure DisableOrderDateInPurchOrder()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 29.05.2019
        // Bestelldatum EK-Bestellung
        FashionSetup_LT.Get();
        FashionSetup_LT."Check PO Order Date" := false;
        FashionSetup_LT.Modify();
    end;

    procedure EnableReturnReasonInPurchaseDocs()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup_LT.Get();
        FashionSetup_LT."Check Purch Doc. Ret. Reason" := true;
        FashionSetup_LT.Modify();
    end;

    procedure DisableReturnReasonInPurchaseDocs()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 27.05.2019
        FashionSetup_LT.Get();
        FashionSetup_LT."Check Purch Doc. Ret. Reason" := false;
        FashionSetup_LT.Modify();
    end;

    procedure DeleteWhseDocs()
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
    begin
        // beterna SKe 04.06.2019
        // Lagerbelege löschen
        // WA
        WarehouseShipmentHeader_LT.DeleteAll();
        WarehouseShipmentLine_LT.DeleteAll();

        // WE
        WarehouseReceiptHeader_LT.DeleteAll();
        WarehouseReceiptLine_LT.DeleteAll();
    end;


    procedure SetDefBinLengthToMax()
    var
        BEWarehouseSetup_LT: Record "BE.Warehouse Setup";
        Bin_LT: Record Bin;
    begin
        // beterna SKe 07.06.2019
        // Standard Bin-Länge 20 Stellen
        BEWarehouseSetup_LT.Get();
        BEWarehouseSetup_LT."Field Length Bin Level 1" := MaxStrLen(Bin_LT.Code);
        BEWarehouseSetup_LT."Field Length Bin Level 2" := 0;
        BEWarehouseSetup_LT."Field Length Bin Level 3" := 0;
        BEWarehouseSetup_LT."Field Length Bin Level 4" := 0;
        BEWarehouseSetup_LT."Field Length Bin Level 5" := 0;
        BEWarehouseSetup_LT."Field Length Bin Level 6" := 0;
        BEWarehouseSetup_LT.Modify();
    end;


    procedure InitWarehouseSetup()
    var
        WhseSetup_LT: Record "Warehouse Setup";
    begin
        // beterna SKe 14.06.2019
        // Logistik Einrichtung
        WhseSetup_LT.Get();
        WhseSetup_LT."Shipment Posting Policy" := WhseSetup_LT."Shipment Posting Policy"::"Stop and show the first posting error";
        WhseSetup_LT."Receipt Posting Policy" := WhseSetup_LT."Receipt Posting Policy"::"Stop and show the first posting error";
        WhseSetup_LT.Modify();
    end;


    procedure EnableFashionIC()
    var
        ICSetup_LT: Record "IC Setup";
    begin
        // beterna SKe 27.06.2019
        // Fashion IC aktivieren
        ICSetup_LT.Get();
        ICSetup_LT."Use Fashion IC" := true;
        ICSetup_LT.Modify();
    end;


    procedure DisableFashionIC()
    var
        ICSetup_LT: Record "IC Setup";
    begin
        // beterna SKe 27.06.2019
        // Fashion IC deaktivieren
        ICSetup_LT.Get();
        ICSetup_LT."Use Fashion IC" := false;
        ICSetup_LT.Modify();
    end;


    procedure EnablePostDirectTransferWithFN()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna CLI 08.07.2019
        // Direkte Umlagerung mit FN aktivieren
        FashionSetup_LT.Get();
        FashionSetup_LT."Post direct Transfer with FN" := true;
        FashionSetup_LT.Modify();
    end;


    procedure DisablePostDirectTransferWithFN()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna CLI 08.07.2019
        // Direkte Umlagerung mit FN deaktivieren
        FashionSetup_LT.Get();
        FashionSetup_LT."Post direct Transfer with FN" := false;
        FashionSetup_LT.Modify();
    end;

    procedure EnableArchiveDocuments()
    var
        SalesReceivablesSetup_LT: Record "Sales & Receivables Setup";
    begin
        // beterna SKe 17.07.2019
        // Belege standardmäßig archivieren
        SalesReceivablesSetup_LT.Get();
        SalesReceivablesSetup_LT."Archive Quotes" := SalesReceivablesSetup_LT."Archive Quotes"::Always;
        SalesReceivablesSetup_LT."Archive Orders" := true;
        SalesReceivablesSetup_LT."Archive Blanket Orders" := true;
        SalesReceivablesSetup_LT."Archive Return Orders" := true;
        SalesReceivablesSetup_LT.Modify();
    end;


    procedure EnableSalesPricePerShipmentDate()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 06.08.2019
        // Verkaufspreis per Warenausg.-Datum
        FashionSetup_LT.Get();
        FashionSetup_LT."Sales Price per Shipment Date" := true;
        FashionSetup_LT.Modify();
    end;


    procedure DisableSalesPricePerShipmentDate()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 06.08.2019
        // Verkaufspreis per Warenausg.-Datum
        FashionSetup_LT.Get();
        FashionSetup_LT."Sales Price per Shipment Date" := false;
        FashionSetup_LT.Modify();
    end;


    procedure EnableItemVariantMandatoryForBOM()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 08.08.2019
        // Artikelvariantenpflicht in Stückliste
        FashionSetup_LT.Get();
        FashionSetup_LT."Item Variant mandatory for BOM" := true;
        FashionSetup_LT.Modify();
    end;


    procedure DisableItemVariantMandatoryForBOM()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 08.08.2019
        // Artikelvariantenpflicht in Stückliste
        FashionSetup_LT.Get();
        FashionSetup_LT."Item Variant mandatory for BOM" := false;
        FashionSetup_LT.Modify();
    end;

    procedure EnableNonGrossSalesPricenecess()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 23.12.2019
        // Verkaufspreispflicht in Verkaufsbelegen deaktivieren
        FashionSetup_LT.Get();
        FashionSetup_LT."Non Gross Sales Price necess." := true;
        FashionSetup_LT.Modify();
    end;

    procedure DisableNonGrossSalesPricenecess()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 23.12.2019
        // Verkaufspreispflicht in Verkaufsbelegen deaktivieren
        FashionSetup_LT.Get();
        FashionSetup_LT."Non Gross Sales Price necess." := false;
        FashionSetup_LT.Modify();
    end;

    procedure DisableUniqueBinCode()
    var
        BEWarehouseSetup_LT: Record "BE.Warehouse Setup";
    begin
        BEWarehouseSetup_LT.Get();
        BEWarehouseSetup_LT."Unique Bin Code" := false;
        BEWarehouseSetup_LT.Modify();
    end;

    procedure EnableUniqueBinCode()
    var
        BEWarehouseSetup_LT: Record "BE.Warehouse Setup";
    begin
        BEWarehouseSetup_LT.Get();
        BEWarehouseSetup_LT."Unique Bin Code" := false;
        BEWarehouseSetup_LT.Modify();
    end;
}

