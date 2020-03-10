codeunit 5407797 C_80_SalesPost_EH
{
    // beterna USC 01.02.2018 - OnAfterCheckSalesDoc_FN angelegt
    // beterna USC 01.02.2018 - OnBeforeSalesInvLineInsert_FN angelegt
    //   BEDAV SF 26.02.16 Frachtkosten
    // beterna USC 01.02.2018 - OnAfterSalesCrMemoLineInsert_FN angelegt
    //                        - OnBeforeSalesShptHeaderInsert_FN angelegt
    // beterna MTH 08.03.18 - OnAfterSalesInvLineInsert_FN angelegt
    //                      - OnAfterSalesCrMemoHeaderInsert_FN angelegt
    //                      -> Provisionsfunktionen hinzugefügt
    // beterna SFI 13.08.18 Modify nach AfterInsertEvent
    // beterna SKe 15.04.2019 - OnBeforePostLines_FN(), OnInvoiceSalesShptLine_FN().
    // beterna SKe 17.04.2019 - Anp. OnBeforePostSalesDoc_FN(): Verkaufsaufträge für Umlagerungsdebitoren dürfen nicht mit CU 80 gebucht werden.
    // beterna SKe 24.04.2019 - OnPostItemJnlLineOnBeforeTransferReservToItemJnlLine_FN().
    // beterna SKe 25.04.2019 - OnBeforeTempPrepmtSalesLineInsert_FN().
    // beterna KWE 06.01.2020 - Event aus bc15cu2 übernommen


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnBeforePostSalesDoc', '', false, false)]
    local procedure OnBeforePostSalesDoc_FN(var Sender: Codeunit "Sales-Post"; var SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean; PreviewMode: Boolean)
    var
        CustomerBlockReasonMgt_LC: Codeunit "Customer Block Reason Mgt.";
        TransferCustomerPost_LC: Codeunit "TransferCustomer-Post";
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // Allgemeine FN Prüfungen
        SalesPostFunctions_LC.CheckBeforeSalesPost_FN(SalesHeader);

        // Prüfen, ob Debitor geblockt ist
        CustomerBlockReasonMgt_LC.OnBeforePostSalesDoc_FN(SalesHeader);  // beterna FD 24.03.17

        // Verkaufsaufträge für Umlagerungsdebitoren dürfen nicht mit CU 80 gebucht werden.
        TransferCustomerPost_LC.ThrowErrorOnPostingWithSalesPost(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnAfterPostSalesDoc', '', false, false)]
    local procedure OnAfterPostSalesDoc_FN(var SalesHeader: Record "Sales Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; SalesShptHdrNo: Code[20]; RetRcpHdrNo: Code[20]; SalesInvHdrNo: Code[20]; SalesCrMemoHdrNo: Code[20])
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // EDI-Belege (OUT INVOIC) nach Sales Post exportieren.
        SalesPostFunctions_LC.EDIExportAfterSalesPost_FN(SalesHeader, SalesShptHdrNo, SalesInvHdrNo, SalesCrMemoHdrNo);

        // Webshopbelege (Historie) nach Sales Post erstellen.
        SalesPostFunctions_LC.WebshopOnAfterSalesPost_FN(SalesHeader, SalesInvHdrNo, RetRcpHdrNo, SalesCrMemoHdrNo);

        // "Shipped Not Invoiced" auf Verkaufslieferung setzen
        SalesPostFunctions_LC.SetShippedNotInvoicedOnSalesShptHeader(SalesInvHdrNo);
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnAfterCheckSalesDoc', '', false, false)]
    local procedure OnAfterCheckSalesDoc_FN(SalesHeader: Record "Sales Header")
    var
        WHSPostWhseJnlLineBatch_LC: Codeunit "WHS Post Mgt.";
    begin
        // beterna USC 01.02.2018
        // WHS PSB Lagerplatzprüfung
        WHSPostWhseJnlLineBatch_LC.SalesHeaderCheckBinMandantoryLocation(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnBeforeSalesInvLineInsert', '', false, false)]
    local procedure OnBeforeSalesInvLineInsert_FN(var SalesInvLine: Record "Sales Invoice Line"; SalesInvHeader: Record "Sales Invoice Header"; SalesLine: Record "Sales Line")
    var
        WhseFreightCostMgt_LC: Codeunit "Whse. Freight Cost Mgt.";
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna USC 01.02.2018
        // FN-Felder füllen auf Sales Invoice Line
        SalesPostFunctions_LC.BeforeInsertInvLineFromSalesLine_FN(SalesInvLine, SalesInvHeader, SalesLine);

        // Geb. WA Nebenkosten anlegen/addieren
        WhseFreightCostMgt_LC.UpdateInvQtyInPostedWhseAdditionalCosts(SalesInvLine);  // BEDAV SF 26.02.16
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnAfterSalesInvLineInsert', '', false, false)]
    local procedure OnAfterSalesInvLineInsert_FN(var SalesInvLine: Record "Sales Invoice Line"; SalesInvHeader: Record "Sales Invoice Header"; SalesLine: Record "Sales Line"; ItemLedgShptEntryNo: Integer; WhseShip: Boolean; WhseReceive: Boolean)
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        // Provisionsposten errichten für Verkaufsrechnung
        CommissionMgt_LC.CreateCommissionEntrySalesInv(SalesInvLine, SalesInvHeader, SalesLine); // beterna MTH 12.03.18
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnAfterSalesCrMemoHeaderInsert', '', false, false)]
    local procedure OnAfterSalesCrMemoHeaderInsert_FN(var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesHeader: Record "Sales Header")
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        // Bei Buchung einer Provisionsgutschrift Provisionsposten als gebucht markieren
        CommissionMgt_LC.SetSalesCommissionHeaderPosted(SalesCrMemoHeader, SalesHeader); // beterna MTH 12.03.18
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnBeforeSalesCrMemoLineInsert', '', false, false)]
    local procedure OnBeforeSalesCrMemoLineInsert_FN(var SalesCrMemoLine: Record "Sales Cr.Memo Line"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesLine: Record "Sales Line"; CommitIsSuppressed: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 07.05.2019
        // FN Felder füllen in Sales Invoice Line
        SalesPostFunctions_LC.BeforeInsertCrMemoLineFromSalesLine_FN(SalesCrMemoLine, SalesCrMemoHeader, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnAfterSalesCrMemoLineInsert', '', false, false)]
    local procedure OnAfterSalesCrMemoLineInsert_FN(var SalesCrMemoLine: Record "Sales Cr.Memo Line"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line")
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        // beterna USC 01.02.2018
        // Provisionsposten errichten für Verkaufsgutschrift
        CommissionMgt_LC.CreateCommissionEntrySalesCrMemo(SalesCrMemoLine, SalesCrMemoHeader, SalesLine); // beterna MTH 12.03.18
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnBeforeSalesShptHeaderInsert', '', false, false)]
    local procedure OnBeforeSalesShptHeaderInsert_FN(var SalesShptHeader: Record "Sales Shipment Header"; SalesHeader: Record "Sales Header")
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna USC 01.02.2018
        // Fashion Felder auf Verkauslieferkopf füllen
        SalesPostFunctions_LC.BeforeInsertShptHeaderFromSalesHeader_FN(SalesShptHeader, SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnBeforePostLines', '', false, false)]
    local procedure OnBeforePostLines_FN(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean; PreviewMode: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 15.04.2019
        // Leere Zeilen abfiltern im Verkauf
        SalesPostFunctions_LC.FilterEmptySalesLines(SalesLine, SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnPostItemJnlLineOnBeforeTransferReservToItemJnlLine', '', false, false)]
    local procedure OnPostItemJnlLineOnBeforeTransferReservToItemJnlLine_FN(SalesLine: Record "Sales Line"; ItemJnlLine: Record "Item Journal Line")
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 24.04.2019
        // FN-Felder füllen vor Buchung der ItemJnlLine
        SalesPostFunctions_LC.FillFNFieldsInPostItemJnlLine_FN(ItemJnlLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnBeforePurchRcptLineInsert', '', false, false)]
    local procedure OnBeforePurchRcptLineInsert_FN(var PurchRcptLine: Record "Purch. Rcpt. Line"; PurchRcptHeader: Record "Purch. Rcpt. Header"; PurchOrderLine: Record "Purchase Line"; DropShptPostBuffer: Record "Drop Shpt. Post. Buffer"; CommitIsSuppressed: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 24.04.2019
        // FN-Felder füllen auf Purchase Receipt Line
        SalesPostFunctions_LC.FillFNFieldsInInsertPurchRcptLine_FN(PurchRcptHeader, PurchOrderLine, PurchRcptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnBeforePurchRcptHeaderInsert', '', false, false)]
    local procedure OnBeforePurchRcptHeaderInsert_FN(var PurchRcptHeader: Record "Purch. Rcpt. Header"; PurchaseHeader: Record "Purchase Header"; SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 24.04.2019
        // FN-Felder füllen auf Purchase Receipt Header
        SalesPostFunctions_LC.FillFNFieldsInInsertPurchRcptHeader_FN(PurchaseHeader, SalesHeader, PurchRcptHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnBeforeReturnRcptLineInsert', '', false, false)]
    local procedure OnBeforeReturnRcptLineInsert_FN(var ReturnRcptLine: Record "Return Receipt Line"; ReturnRcptHeader: Record "Return Receipt Header"; SalesLine: Record "Sales Line"; CommitIsSuppressed: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 24.04.2019
        // FN-Felder füllen auf Return Receipt Line
        SalesPostFunctions_LC.FillFNFieldsInInsertReturnReceiptLine_FN(ReturnRcptLine, ReturnRcptHeader, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnBeforeSalesShptLineInsert', '', false, false)]
    local procedure OnBeforeSalesShptLineInsert_FN(var SalesShptLine: Record "Sales Shipment Line"; SalesShptHeader: Record "Sales Shipment Header"; SalesLine: Record "Sales Line"; CommitIsSuppressed: Boolean; PostedWhseShipmentLine: Record "Posted Whse. Shipment Line")
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 24.04.2019
        // FN-Felder füllen auf Sales Shipment Line
        SalesPostFunctions_LC.FillFNFieldsInInsertShipmentLine_FN(SalesShptLine, SalesShptHeader, SalesLine, PostedWhseShipmentLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnBeforeTempPrepmtSalesLineInsert', '', false, false)]
    local procedure OnBeforeTempPrepmtSalesLineInsert_FN(var TempPrepmtSalesLine: Record "Sales Line" temporary; var TempSalesLine: Record "Sales Line" temporary; SalesHeader: Record "Sales Header"; CompleteFunctionality: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 25.04.2019
        // FN-Felder füllen auf Prepayment Sales Line
        SalesPostFunctions_LC.FillFNFieldsInCreatePrepaymentLines_FN(TempPrepmtSalesLine, TempSalesLine, SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnAfterInitAssocItemJnlLine', '', false, false)]
    local procedure OnAfterInitAssocItemJnlLine_FN(var ItemJournalLine: Record "Item Journal Line"; PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; SalesHeader: Record "Sales Header")
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 25.04.2019
        // FN-Felder füllen auf Item Journal Line
        SalesPostFunctions_LC.FillFNFieldsInInitAssocItemJnlLine_FN(ItemJournalLine, PurchaseHeader, PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnAfterFinalizePosting', '', false, false)]
    local procedure OnAfterFinalizePosting_FN(var SalesHeader: Record "Sales Header"; var SalesShipmentHeader: Record "Sales Shipment Header"; var SalesInvoiceHeader: Record "Sales Invoice Header"; var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; var ReturnReceiptHeader: Record "Return Receipt Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; CommitIsSuppressed: Boolean; PreviewMode: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 25.04.2019
        // Erstellung einer Verkaufsgutschrift aus Rücksendung.
        SalesPostFunctions_LC.CheckSalesCrMemoCreation(SalesHeader, ReturnReceiptHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnBeforeDeleteAfterPosting', '', false, false)]
    local procedure OnBeforeDeleteAfterPosting_FN(var SalesHeader: Record "Sales Header"; var SalesInvoiceHeader: Record "Sales Invoice Header"; var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; var SkipDelete: Boolean; CommitIsSuppressed: Boolean)
    // var
    //     SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 29.04.2019
        // Archivieren von Verkaufsauftrag/Verkaufsreklamation beim Löschen der Belege
        // SalesPostFunctions_LC.ArchiveSalesDocumentOnDelete(SalesHeader, SkipDelete); wird durch CRONUS Standard abgebildet.
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnBeforeFinalizePosting', '', false, false)]
    local procedure OnBeforeFinalizePosting_FN(var SalesHeader: Record "Sales Header"; var TempSalesLineGlobal: Record "Sales Line" temporary; var EverythingInvoiced: Boolean; SuppressCommit: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 29.04.2019
        // FN: EverythingInvoiced = false
        SalesPostFunctions_LC.SetEverythingInvoicedBeforeFinalizePosting(EverythingInvoiced);
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnAfterFinalizePostingOnBeforeCommit', '', false, false)]
    local procedure OnAfterFinalizePostingOnBeforeCommit_FN(var SalesHeader: Record "Sales Header"; var SalesShipmentHeader: Record "Sales Shipment Header"; var SalesInvoiceHeader: Record "Sales Invoice Header"; var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; var ReturnReceiptHeader: Record "Return Receipt Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; CommitIsSuppressed: Boolean; PreviewMode: Boolean; WhseShip: Boolean; WhseReceive: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 26.06.2019
        // PARAM WhseShip aus GlobalVarAccess
        if not PreviewMode then
            // IC Outbox Transactions erstellen
            SalesPostFunctions_LC.CreateICOutboxTransaction(SalesHeader, SalesShipmentHeader, SalesInvoiceHeader, SalesCrMemoHeader, WhseShip);
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnAfterCheckAndUpdate', '', false, false)]
    local procedure OnAfterCheckAndUpdate_FN(var SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean; PreviewMode: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 26.06.2019
        // IC: Prüfung auf "IC Source No."/Verarbeitung der IC Inbox
        if not PreviewMode then
            SalesPostFunctions_LC.CheckICSourceNo(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnBeforeSendICDocument', '', false, false)]
    local procedure OnBeforeSendICDocument_FN(var SalesHeader: Record "Sales Header"; var ModifyHeader: Boolean; var IsHandled: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 26.06.2019
        // Cronus-Standard deaktivieren
        SalesPostFunctions_LC.DeactivateSendICDocument(SalesHeader, ModifyHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnBeforeUpdateHandledICInboxTransaction', '', false, false)]
    local procedure OnBeforeUpdateHandledICInboxTransaction_FN(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 26.06.2019
        // Cronus-Standard deaktivieren
        SalesPostFunctions_LC.DeactivateUpdateHandledICInboxTransaction(SalesHeader, IsHandled);
    end;
}

