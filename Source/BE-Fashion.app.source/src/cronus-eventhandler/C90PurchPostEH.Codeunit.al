codeunit 5407796 C_90_PurchPost_EH
{
    // beterna USC 02.02.2018 - diverse Auslagerungen aus C90
    // beterna MTH 08.03.17 Provisionsfunktionen
    // beterna MTH 23.07.18 KBS
    // beterna CLI 15.10.2018 - Auslagerung aus C90
    // beterna CLI 17.10.2018 - #1225 Auslagerung Fkt. CheckPurchaseInvoiceOrCRMemoItemWithoutShipment_FN aus T38 in C5079402
    // beterna SKe 08.04.2019 - OnBeforePurchRcptLineInsert_FN() angelegt (EPIC #12679).


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePostPurchaseDoc', '', false, false)]
    local procedure OnBeforePostPurchaseDoc_FN(var PurchaseHeader: Record "Purchase Header")
    var
        PurchPostFunctions_LC: Codeunit "Purch-Post Functions";
    begin
        // Überlieferte Menge auf Einkaufsbestellung aktualisieren
        PurchPostFunctions_LC.OvershipQtyCorrection_FN(PurchaseHeader);

        // Pflichtfeldprüfung Reklamationsgrund für Einkaufsreklamation, Einkaufsgutschrift
        PurchPostFunctions_LC.CheckReturnReason_FN(PurchaseHeader);

        // Prüfen ob alle Artikelzeilen zu einer Lieferung/Rücklieferung gehören
        PurchPostFunctions_LC.CheckPurchaseInvoiceOrCRMemoItemWithoutShipment_FN(PurchaseHeader); // BEDAV FL 23.02.16
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnAfterPostPurchaseDoc', '', false, false)]
    local procedure OnAfterPostPurchaseDoc_FN(var PurchaseHeader: Record "Purchase Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; PurchRcpHdrNo: Code[20]; RetShptHdrNo: Code[20]; PurchInvHdrNo: Code[20]; PurchCrMemoHdrNo: Code[20])
    var
        PostComponentProviding_LC: Codeunit "Post Component Providing Mgt.";
        PurchPostFunctions_LC: Codeunit "Purch-Post Functions";
    begin
        // EDI Export OUT DESADV
        PurchPostFunctions_LC.EDIExportReturnShipment_FN(PurchaseHeader, RetShptHdrNo);

        // Komponentenbeistellung (KBS)
        PostComponentProviding_LC.OnAfterPurchRcptLineInsert(PurchaseHeader, PurchRcpHdrNo, RetShptHdrNo, PurchInvHdrNo, PurchCrMemoHdrNo); // beterna MTH 23.07.18

        // Einkaufsgutschrift bei Buchung einer Einkaufsrechnung errichten, falls "Errichte Gutschrift" am Sachkonto definiert ist
        PurchPostFunctions_LC.CreateAndPostCrMemo_FN(PurchInvHdrNo);

        // "Received Not Invoiced" auf Einkaufslieferung setzen
        PurchPostFunctions_LC.SetReceivedtNotInvoicedOnPurchRcptHeader(PurchInvHdrNo);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnAfterPurchInvHeaderInsert', '', false, false)]
    local procedure OnAfterPurchInvHeaderInsert_FN(var PurchInvHeader: Record "Purch. Inv. Header"; var PurchHeader: Record "Purchase Header")
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        // FN PROV Provisionsabrechnung
        CommissionMgt_LC.SetPurchaseCommissionHeaderPosted(PurchInvHeader, PurchHeader); // beterna MTH 12.03.18
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnAfterPurchInvLineInsert', '', false, false)]
    local procedure OnAfterPurchInvLineInsert_FN(var PurchInvLine: Record "Purch. Inv. Line"; PurchInvHeader: Record "Purch. Inv. Header"; PurchLine: Record "Purchase Line"; ItemLedgShptEntryNo: Integer; WhseShip: Boolean; WhseReceive: Boolean)
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        // FN PROV Provisionsabrechnung
        CommissionMgt_LC.CreateCommissionEntryPurchaseInv(PurchInvLine, PurchInvHeader, PurchLine); // beterna MTH 12.03.18
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnAfterPurchCrMemoLineInsert', '', false, false)]
    local procedure OnAfterPurchCrMemoLineInsert_FN(var PurchCrMemoLine: Record "Purch. Cr. Memo Line"; var PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr."; var PurchLine: Record "Purchase Line")
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        // FN PROV Provisionsabrechnung
        CommissionMgt_LC.CreateCommissionEntryPurchaseCrMemo(PurchCrMemoLine, PurchCrMemoHdr, PurchLine); // beterna MTH 12.03.18
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnAfterFinalizePosting', '', false, false)]
    local procedure OnAfterFinalizePosting_FN(var PurchHeader: Record "Purchase Header"; var PurchRcptHeader: Record "Purch. Rcpt. Header"; var PurchInvHeader: Record "Purch. Inv. Header"; var PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr."; var ReturnShptHeader: Record "Return Shipment Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line")
    var
        PurchPostFunctions_LC: Codeunit "Purch-Post Functions";
    begin
        // IC Rücksendung für Einkaufsreklamation erstellen
        PurchPostFunctions_LC.CreateICReturnShipmentForReturnOrder(PurchHeader, ReturnShptHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePurchRcptHeaderInsert', '', false, false)]
    local procedure OnBeforePurchRcptHeaderInsert_FN(var PurchRcptHeader: Record "Purch. Rcpt. Header"; var PurchaseHeader: Record "Purchase Header")
    var
        PurchPostFunctions_LC: Codeunit "Purch-Post Functions";
    begin
        // FN-Felder füllen in InsertReceiptHeader().
        PurchPostFunctions_LC.FillFNFieldsInInsertReceiptHeader(PurchRcptHeader, PurchaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforeReturnShptLineInsert', '', false, false)]
    local procedure OnBeforeReturnShptLineInsert_FN(var ReturnShptLine: Record "Return Shipment Line"; var ReturnShptHeader: Record "Return Shipment Header"; var PurchLine: Record "Purchase Line")
    var
        PurchPostFunctions_LC: Codeunit "Purch-Post Functions";
    begin
        // FN-Felder füllen in Return Shipment Line InsertReturnShipmentLine()
        PurchPostFunctions_LC.FillFNFieldsInInsertReturnShipmentLine(ReturnShptLine, ReturnShptHeader);  // beterna USC 02.02.2018
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforeReturnShptHeaderInsert', '', false, false)]
    local procedure OnBeforeReturnShptHeaderInsert_FN(var ReturnShptHeader: Record "Return Shipment Header"; var PurchHeader: Record "Purchase Header")
    var
        PurchPostFunctions_LC: Codeunit "Purch-Post Functions";
    begin
        // beterna CLI 15.10.2018
        // FN Felder füllen in Return Shipment Header InsertReturnShipmentHeader()
        PurchPostFunctions_LC.FillFNFieldsInInsertReturnShipmentHeader(ReturnShptHeader, PurchHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePurchRcptLineInsert', '', false, false)]
    local procedure OnBeforePurchRcptLineInsert_FN(var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchRcptHeader: Record "Purch. Rcpt. Header"; var PurchLine: Record "Purchase Line"; PostedWhseRcptLine: Record "Posted Whse. Receipt Line"; CommitIsSupressed: Boolean)
    var
        ConsignmentMgt_LC: Codeunit "Consignment Mgt.";
        PurchPostFunctions_LC: Codeunit "Purch-Post Functions";
    begin
        // beterna SKe 08.04.2019
        // FN Felder füllen in Purchase Receipt Line (InsertReceiptLine)
        PurchPostFunctions_LC.FillFNFieldsInInsertReceiptLine(PurchRcptLine, PurchRcptHeader, PurchLine, PostedWhseRcptLine);

        // EDI Export Posten als verarbeitet markieren bei Buchung der EK-Lieferung
        ConsignmentMgt_LC.SetProcessedOnEDIExportEntry(PurchRcptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePostLines', '', false, false)]
    local procedure OnBeforePostLines_FN(var PurchLine: Record "Purchase Line"; PurchHeader: Record "Purchase Header"; PreviewMode: Boolean; CommitIsSupressed: Boolean)
    var
        PurchPostFunctions_LC: Codeunit "Purch-Post Functions";
    begin
        // beterna SKe 06.05.2019
        // Zeilen ohne "Menge akt. Lieferung" ausschließen
        PurchPostFunctions_LC.FilterEmptyPurchaseLines(PurchLine, PurchHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnAfterCheckPurchDoc', '', false, false)]
    local procedure OnAfterCheckPurchDoc_FN(var PurchHeader: Record "Purchase Header"; CommitIsSupressed: Boolean; WhseShip: Boolean; WhseReceive: Boolean)
    var
        PurchPostFunctions_LC: Codeunit "Purch-Post Functions";
    begin
        // beterna SKe 06.05.2019
        // Prüfung Einkaufsart
        PurchPostFunctions_LC.CheckPurchaseType(PurchHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforeDeleteAfterPosting', '', false, false)]
    local procedure OnBeforeDeleteAfterPosting_FN(var PurchaseHeader: Record "Purchase Header"; var PurchInvHeader: Record "Purch. Inv. Header"; var PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr."; var SkipDelete: Boolean; CommitIsSupressed: Boolean)
    var
        PurchPostFunctions_LC: Codeunit "Purch-Post Functions";
    begin
        // beterna SKe 06.05.2019
        // Archivieren von Einkaufsbestellung/Einkaufsreklamation beim Löschen der Belege
        PurchPostFunctions_LC.ArchivePurchaseDocumentOnDelete(PurchaseHeader, SkipDelete);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePurchInvLineInsert', '', false, false)]
    local procedure OnBeforePurchInvLineInsert_FN(var PurchInvLine: Record "Purch. Inv. Line"; var PurchInvHeader: Record "Purch. Inv. Header"; var PurchaseLine: Record "Purchase Line"; CommitIsSupressed: Boolean)
    var
        PurchPostFunctions_LC: Codeunit "Purch-Post Functions";
    begin
        // beterna SKe 08.05.2019
        // FN Felder füllen in Purchase Invoice Line
        PurchPostFunctions_LC.FillFNPurchInvLineFieldsInPostPurchLine(PurchInvLine, PurchaseLine);

        // EDI Exportposten aktualisieren bei Buchung der Einkaufsrechnung
        PurchPostFunctions_LC.UpdateEDIExportEntryForInvoice(PurchInvLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePurchCrMemoLineInsert', '', false, false)]
    local procedure OnBeforePurchCrMemoLineInsert_FN(var PurchCrMemoLine: Record "Purch. Cr. Memo Line"; var PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr."; var PurchLine: Record "Purchase Line"; CommitIsSupressed: Boolean)
    var
        PurchPostFunctions_LC: Codeunit "Purch-Post Functions";
    begin
        // beterna SKe 08.05.2019
        // FN Felder füllen in Purchase Cr. Memo Line
        PurchPostFunctions_LC.FillFNPurchCrMemoLineFieldsInPostPurchLine(PurchCrMemoLine, PurchLine);

        // EDI Exportposten aktualisieren bei Buchung der Einkaufsgutschrift
        PurchPostFunctions_LC.UpdateEDIExportEntryForCrMemo(PurchCrMemoLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnAfterInitAssocItemJnlLine', '', false, false)]
    local procedure OnAfterInitAssocItemJnlLine_FN(var ItemJournalLine: Record "Item Journal Line"; SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; PurchaseHeader: Record "Purchase Header")
    var
        PurchPostFunctions_LC: Codeunit "Purch-Post Functions";
    begin
        // beterna SKe 08.05.2019
        // FN Felder füllen in Assoc. Item Jnl Line (Direktlieferung/Drop Shipment)
        PurchPostFunctions_LC.FillFNFieldsInInitAssocItemJnlLine(ItemJournalLine, SalesHeader, SalesLine, PurchaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePurchLineDeleteAll', '', false, false)]
    local procedure OnBeforePurchLineDeleteAll_FN(var PurchaseLine: Record "Purchase Line"; CommitIsSupressed: Boolean)
    var
        PurchPostFunctions_LC: Codeunit "Purch-Post Functions";
    begin
        // beterna SKe 09.05.2019
        // Löschen der (Drop Shipment) Verknüpfung zur Sales Line
        PurchPostFunctions_LC.DeleteDropShipmentLinksOnAssocSalesLine(PurchaseLine);
    end;

    local procedure OnBeforeSalesShptHeaderInsert_FN(var SalesShptHeader_PT: Record "Sales Shipment Header"; SalesOrderHeader_PT: Record "Sales Header")
    var
        PurchPostFunctions_LC: Codeunit "Purch-Post Functions";
    begin
        // betrna SKe 09.05.2019
        // FN Felder füllen in Sales Shipment Header InsertSalesShptHeader()
        PurchPostFunctions_LC.FillFNFieldsInInsertSalesShptHeader(SalesShptHeader_PT, SalesOrderHeader_PT);
    end;

    local procedure OnBeforeSalesShptLineInsert_FN(var SalesShptLine_PT: Record "Sales Shipment Line"; SalesShptHeader_PT: Record "Sales Shipment Header"; SalesLine_PT: Record "Sales Line")
    var
        PurchPostFunctions_LC: Codeunit "Purch-Post Functions";
    begin
        // betrna SKe 09.05.2019
        // FN Felder füllen in Sales Shipment Line InsertSalesShptLine()
        PurchPostFunctions_LC.FillFNFieldsInsertSalesShptLine(SalesShptLine_PT, SalesShptHeader_PT, SalesLine_PT);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePostUpdateOrderLineModifyTempLine', '', false, false)]
    local procedure OnBeforePostUpdateOrderLineModifyTempLine_FN(var TempPurchaseLine: Record "Purchase Line" temporary; WhseShip: Boolean; WhseReceive: Boolean; PurchHeader: Record "Purchase Header"; CommitIsSuppressed: Boolean)
    var
        PurchPostFunctions_LC: Codeunit "Purch-Post Functions";
    begin
        // beternaSKe 09.05.2019
        // FN Felder füllen in Purchase Line Update bei Buchung
        PurchPostFunctions_LC.FillFNFieldsInPostUpdateOrderLine(TempPurchaseLine, WhseShip, WhseReceive, PurchHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforeSendICDocument', '', false, false)]
    local procedure OnBeforeSendICDocument_FN(var PurchHeader: Record "Purchase Header"; var ModifyHeader: Boolean; var IsHandled: Boolean)
    var
        PurchPostFunctions_LC: Codeunit "Purch-Post Functions";
    begin
        // beterna SKe 01.07.2019
        // Cronus-Standard deaktivieren
        PurchPostFunctions_LC.DeactivateSendICDocument(PurchHeader, ModifyHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforeUpdateHandledICInboxTransaction', '', false, false)]
    local procedure OnBeforeUpdateHandledICInboxTransaction_FN(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    var
        PurchPostFunctions_LC: Codeunit "Purch-Post Functions";
    begin
        // beterna SKe 01.07.2019
        // Cronus-Standard deaktivieren
        PurchPostFunctions_LC.DeactivateUpdateHandledICInboxTransaction(PurchaseHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnCheckAndUpdateOnBeforeCalcInvDiscount', '', false, false)]
    local procedure OnCheckAndUpdateOnBeforeCalcInvDiscount_FN(var PurchaseHeader: Record "Purchase Header"; WarehouseReceiptHeader: Record "Warehouse Receipt Header"; WarehouseShipmentHeader: Record "Warehouse Shipment Header"; WhseReceive: Boolean; WhseShip: Boolean; var RefreshNeeded: Boolean)
    var
        PurchPostFunctions_LC: Codeunit "Purch-Post Functions";
    begin
        // beterna SKe 01.07.2019
        PurchPostFunctions_LC.CheckICPartnerCode(PurchaseHeader, WarehouseReceiptHeader);
    end;
}

