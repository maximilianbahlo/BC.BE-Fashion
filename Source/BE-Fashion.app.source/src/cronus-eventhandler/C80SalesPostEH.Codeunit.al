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

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforePostSalesDoc', '', false, false)]
    local procedure OnBeforePostSalesDoc_FN(var Sender: Codeunit "Sales-Post"; var SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean; PreviewMode: Boolean)
    var
        CustomerBlockReasonMgt_LC: Codeunit "Customer Block Reason Mgt.";
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // Allgemeine FN Prüfungen
        SalesPostFunctions_LC.CheckBeforeSalesPost_FN(SalesHeader);

        // Prüfen, ob Debitor geblockt ist
        CustomerBlockReasonMgt_LC.OnBeforePostSalesDoc_FN(SalesHeader);  // beterna FD 24.03.17

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterPostSalesDoc', '', false, false)]
    local procedure OnAfterPostSalesDoc_FN(var SalesHeader: Record "Sales Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; SalesShptHdrNo: Code[20]; RetRcpHdrNo: Code[20]; SalesInvHdrNo: Code[20]; SalesCrMemoHdrNo: Code[20])
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
        TransferCustomerMgt_LC: Codeunit "Transfer Customer Mgt.";
    begin
        // EDI-Belege (OUT INVOIC) nach Sales Post exportieren.
        SalesPostFunctions_LC.EDIExportAfterSalesPost_FN(SalesHeader, SalesShptHdrNo, SalesInvHdrNo, SalesCrMemoHdrNo);

        // Webshopbelege (Historie) nach Sales Post erstellen.
        SalesPostFunctions_LC.WebshopOnAfterSalesPost_FN(SalesHeader, SalesInvHdrNo, RetRcpHdrNo, SalesCrMemoHdrNo);

        // "Shipped Not Invoiced" auf Verkaufslieferung setzen
        SalesPostFunctions_LC.SetShippedNotInvoicedOnSalesShptHeader(SalesInvHdrNo);

        // Innercompanybelege für Umlagerungsdebitoren buchen
        TransferCustomerMgt_LC.PostInnerCompanyDocuments(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterCheckSalesDoc', '', false, false)]
    local procedure OnAfterCheckSalesDoc_FN(SalesHeader: Record "Sales Header")
    var
        WHSPostWhseJnlLineBatch_LC: Codeunit "WHS Post Mgt.";
    begin
        // beterna USC 01.02.2018
        // WHS PSB Lagerplatzprüfung
        WHSPostWhseJnlLineBatch_LC.SalesHeaderCheckBinMandantoryLocation(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeSalesInvLineInsert', '', false, false)]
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

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterSalesInvLineInsert', '', false, false)]
    local procedure OnAfterSalesInvLineInsert_FN(var SalesInvLine: Record "Sales Invoice Line"; SalesInvHeader: Record "Sales Invoice Header"; SalesLine: Record "Sales Line"; ItemLedgShptEntryNo: Integer; WhseShip: Boolean; WhseReceive: Boolean)
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        // Provisionsposten errichten für Verkaufsrechnung
        CommissionMgt_LC.CreateCommissionEntrySalesInv(SalesInvLine, SalesInvHeader, SalesLine); // beterna MTH 12.03.18
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterSalesCrMemoHeaderInsert', '', false, false)]
    local procedure OnAfterSalesCrMemoHeaderInsert_FN(var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesHeader: Record "Sales Header")
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        // Bei Buchung einer Provisionsgutschrift Provisionsposten als gebucht markieren
        CommissionMgt_LC.SetSalesCommissionHeaderPosted(SalesCrMemoHeader, SalesHeader); // beterna MTH 12.03.18
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeSalesCrMemoLineInsert', '', false, false)]
    local procedure OnBeforeSalesCrMemoLineInsert_FN(var SalesCrMemoLine: Record "Sales Cr.Memo Line"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesLine: Record "Sales Line"; CommitIsSuppressed: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 07.05.2019
        // FN Felder füllen in Sales Invoice Line
        SalesPostFunctions_LC.BeforeInsertCrMemoLineFromSalesLine_FN(SalesCrMemoLine, SalesCrMemoHeader, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterSalesCrMemoLineInsert', '', false, false)]
    local procedure OnAfterSalesCrMemoLineInsert_FN(var SalesCrMemoLine: Record "Sales Cr.Memo Line"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line")
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        // beterna USC 01.02.2018
        // Provisionsposten errichten für Verkaufsgutschrift
        CommissionMgt_LC.CreateCommissionEntrySalesCrMemo(SalesCrMemoLine, SalesCrMemoHeader, SalesLine); // beterna MTH 12.03.18
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeSalesShptHeaderInsert', '', false, false)]
    local procedure OnBeforeSalesShptHeaderInsert_FN(var SalesShptHeader: Record "Sales Shipment Header"; SalesHeader: Record "Sales Header")
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna USC 01.02.2018
        // Fashion Felder auf Verkauslieferkopf füllen
        SalesPostFunctions_LC.BeforeInsertShptHeaderFromSalesHeader_FN(SalesShptHeader, SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforePostLines', '', false, false)]
    local procedure OnBeforePostLines_FN(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean; PreviewMode: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 15.04.2019
        // Leere Zeilen abfiltern im Verkauf
        SalesPostFunctions_LC.FilterEmptySalesLines(SalesLine, SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnPostItemJnlLineOnBeforeTransferReservToItemJnlLine', '', false, false)]
    local procedure OnPostItemJnlLineOnBeforeTransferReservToItemJnlLine_FN(SalesLine: Record "Sales Line"; ItemJnlLine: Record "Item Journal Line")
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 24.04.2019
        // FN-Felder füllen vor Buchung der ItemJnlLine
        SalesPostFunctions_LC.FillFNFieldsInPostItemJnlLine_FN(ItemJnlLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforePurchRcptLineInsert', '', false, false)]
    local procedure OnBeforePurchRcptLineInsert_FN(var PurchRcptLine: Record "Purch. Rcpt. Line"; PurchRcptHeader: Record "Purch. Rcpt. Header"; PurchOrderLine: Record "Purchase Line"; DropShptPostBuffer: Record "Drop Shpt. Post. Buffer"; CommitIsSuppressed: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 24.04.2019
        // FN-Felder füllen auf Purchase Receipt Line
        SalesPostFunctions_LC.FillFNFieldsInInsertPurchRcptLine_FN(PurchRcptHeader, PurchOrderLine, PurchRcptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforePurchRcptHeaderInsert', '', false, false)]
    local procedure OnBeforePurchRcptHeaderInsert_FN(var PurchRcptHeader: Record "Purch. Rcpt. Header"; PurchaseHeader: Record "Purchase Header"; SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 24.04.2019
        // FN-Felder füllen auf Purchase Receipt Header
        SalesPostFunctions_LC.FillFNFieldsInInsertPurchRcptHeader_FN(PurchaseHeader, SalesHeader, PurchRcptHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeReturnRcptLineInsert', '', false, false)]
    local procedure OnBeforeReturnRcptLineInsert_FN(var ReturnRcptLine: Record "Return Receipt Line"; ReturnRcptHeader: Record "Return Receipt Header"; SalesLine: Record "Sales Line"; CommitIsSuppressed: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 24.04.2019
        // FN-Felder füllen auf Return Receipt Line
        SalesPostFunctions_LC.FillFNFieldsInInsertReturnReceiptLine_FN(ReturnRcptLine, ReturnRcptHeader, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeSalesShptLineInsert', '', false, false)]
    local procedure OnBeforeSalesShptLineInsert_FN(var SalesShptLine: Record "Sales Shipment Line"; SalesShptHeader: Record "Sales Shipment Header"; SalesLine: Record "Sales Line"; CommitIsSuppressed: Boolean; PostedWhseShipmentLine: Record "Posted Whse. Shipment Line")
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 24.04.2019
        // FN-Felder füllen auf Sales Shipment Line
        SalesPostFunctions_LC.FillFNFieldsInInsertShipmentLine_FN(SalesShptLine, SalesShptHeader, SalesLine, PostedWhseShipmentLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeTempPrepmtSalesLineInsert', '', false, false)]
    local procedure OnBeforeTempPrepmtSalesLineInsert_FN(var TempPrepmtSalesLine: Record "Sales Line" temporary; var TempSalesLine: Record "Sales Line" temporary; SalesHeader: Record "Sales Header"; CompleteFunctionality: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 25.04.2019
        // FN-Felder füllen auf Prepayment Sales Line
        SalesPostFunctions_LC.FillFNFieldsInCreatePrepaymentLines_FN(TempPrepmtSalesLine, TempSalesLine, SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterInitAssocItemJnlLine', '', false, false)]
    local procedure OnAfterInitAssocItemJnlLine_FN(var ItemJournalLine: Record "Item Journal Line"; PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; SalesHeader: Record "Sales Header")
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 25.04.2019
        // FN-Felder füllen auf Item Journal Line
        SalesPostFunctions_LC.FillFNFieldsInInitAssocItemJnlLine_FN(ItemJournalLine, PurchaseHeader, PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterFinalizePosting', '', false, false)]
    local procedure OnAfterFinalizePosting_FN(var SalesHeader: Record "Sales Header"; var SalesShipmentHeader: Record "Sales Shipment Header"; var SalesInvoiceHeader: Record "Sales Invoice Header"; var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; var ReturnReceiptHeader: Record "Return Receipt Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; CommitIsSuppressed: Boolean; PreviewMode: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 25.04.2019
        // Erstellung einer Verkaufsgutschrift aus Rücksendung.
        SalesPostFunctions_LC.CheckSalesCrMemoCreation(SalesHeader, ReturnReceiptHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeDeleteAfterPosting', '', false, false)]
    local procedure OnBeforeDeleteAfterPosting_FN(var SalesHeader: Record "Sales Header"; var SalesInvoiceHeader: Record "Sales Invoice Header"; var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; var SkipDelete: Boolean; CommitIsSuppressed: Boolean)
    // var
    //     SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 29.04.2019
        // Archivieren von Verkaufsauftrag/Verkaufsreklamation beim Löschen der Belege
        // SalesPostFunctions_LC.ArchiveSalesDocumentOnDelete(SalesHeader, SkipDelete); wird durch CRONUS Standard abgebildet.
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeFinalizePosting', '', false, false)]
    local procedure OnBeforeFinalizePosting_FN(var SalesHeader: Record "Sales Header"; var TempSalesLineGlobal: Record "Sales Line" temporary; var EverythingInvoiced: Boolean; SuppressCommit: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 29.04.2019
        // FN: EverythingInvoiced = false
        SalesPostFunctions_LC.SetEverythingInvoicedBeforeFinalizePosting(EverythingInvoiced);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterFinalizePostingOnBeforeCommit', '', false, false)]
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

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterCheckAndUpdate', '', false, false)]
    local procedure OnAfterCheckAndUpdate_FN(var SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean; PreviewMode: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 26.06.2019
        // IC: Prüfung auf "IC Source No."/Verarbeitung der IC Inbox
        if not PreviewMode then
            SalesPostFunctions_LC.CheckICSourceNo(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeSendICDocument', '', false, false)]
    local procedure OnBeforeSendICDocument_FN(var SalesHeader: Record "Sales Header"; var ModifyHeader: Boolean; var IsHandled: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 26.06.2019
        // Cronus-Standard deaktivieren
        SalesPostFunctions_LC.DeactivateSendICDocument(SalesHeader, ModifyHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeUpdateHandledICInboxTransaction', '', false, false)]
    local procedure OnBeforeUpdateHandledICInboxTransaction_FN(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 26.06.2019
        // Cronus-Standard deaktivieren
        SalesPostFunctions_LC.DeactivateUpdateHandledICInboxTransaction(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforePostItemJnlLine', '', false, false)]
    local procedure OnBeforePostItemJnlLine_FN(var Sender: Codeunit "Sales-Post"; SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var QtyToBeShipped: Decimal; var QtyToBeShippedBase: Decimal; var QtyToBeInvoiced: Decimal; var QtyToBeInvoicedBase: Decimal; var ItemLedgShptEntryNo: Integer; var ItemChargeNo: Code[20]; var TrackingSpecification: Record "Tracking Specification"; var IsATO: Boolean; CommitIsSuppressed: Boolean; var IsHandled: Boolean)
    var
        TransferCustomerMgt_LC: Codeunit "Transfer Customer Mgt.";
    begin
        // Buchungsfunktion Umlagerungsdebitor
        TransferCustomerMgt_LC.PostTransfer(SalesHeader, SalesLine, QtyToBeShipped, QtyToBeShippedBase, QtyToBeInvoiced, QtyToBeInvoicedBase, ItemLedgShptEntryNo, ItemChargeNo, TrackingSpecification, IsATO, CommitIsSuppressed, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnCheckAndUpdateOnAfterSetPostingFlags', '', false, false)]
    local procedure OnCheckAndUpdateOnAfterSetPostingFlags_FN(var SalesHeader: Record "Sales Header"; var TempSalesLineGlobal: Record "Sales Line" temporary)
    var
        TransferCustomerMgt_LC: Codeunit "Transfer Customer Mgt.";
    begin
        // Abeichende posting flags für Auftrag für Umlagerungsdebitor setzen
        TransferCustomerMgt_LC.SetPostingFlags(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforePostGLAndCustomer', '', false, false)]
    local procedure OnBeforePostGLAndCustomer_FN(var SalesHeader: Record "Sales Header"; var TempInvoicePostBuffer: Record "Invoice Post. Buffer" temporary; var CustLedgerEntry: Record "Cust. Ledger Entry"; CommitIsSuppressed: Boolean; PreviewMode: Boolean; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; var IsHandled: Boolean)
    var
        TransferCustomerMgt_LC: Codeunit "Transfer Customer Mgt.";
    begin
        // Buchung für Umlagerungsdebitor deaktivieren
        TransferCustomerMgt_LC.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeCreatePrepaymentLines', '', false, false)]
    local procedure OnBeforeCreatePrepaymentLines_FN(SalesHeader: Record "Sales Header"; var TempPrepmtSalesLine: Record "Sales Line" temporary; CompleteFunctionality: Boolean; var IsHandled: Boolean)
    var
        TransferCustomerMgt_LC: Codeunit "Transfer Customer Mgt.";
    begin
        // Buchung für Umlagerungsdebitor deaktivieren
        TransferCustomerMgt_LC.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnPostSalesLineOnBeforeInsertInvoiceLine', '', false, false)]
    local procedure OnPostSalesLineOnBeforeInsertInvoiceLine_FN(SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        TransferCustomerMgt_LC: Codeunit "Transfer Customer Mgt.";
    begin
        // Buchung für Umlagerungsdebitor deaktivieren
        TransferCustomerMgt_LC.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnPostSalesLineOnBeforeInsertCrMemoLine', '', false, false)]
    local procedure OnPostSalesLineOnBeforeInsertCrMemoLine_FN(SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        TransferCustomerMgt_LC: Codeunit "Transfer Customer Mgt.";
    begin
        // Buchung für Umlagerungsdebitor deaktivieren
        TransferCustomerMgt_LC.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeUpdatePostingNo', '', false, false)]
    local procedure OnBeforeUpdatePostingNo_FN(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean; var ModifyHeader: Boolean; var IsHandled: Boolean)
    var
        TransferCustomerMgt_LC: Codeunit "Transfer Customer Mgt.";
    begin
        // Buchung für Umlagerungsdebitor deaktivieren
        TransferCustomerMgt_LC.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnPostSalesLineOnAfterTestUpdatedSalesLine', '', false, false)]
    local procedure OnPostSalesLineOnAfterTestUpdatedSalesLine_FN(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var EverythingInvoiced: Boolean)
    var
        TransferCustomerMgt_LC: Codeunit "Transfer Customer Mgt.";
    begin
        TransferCustomerMgt_LC.SetQtyToInvoice(SalesHeader, SalesLine, EverythingInvoiced);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnInsertPostedHeadersOnBeforeInsertInvoiceHeader', '', false, false)]
    local procedure OnInsertPostedHeadersOnBeforeInsertInvoiceHeader_FN(SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        TransferCustomerMgt_LC: Codeunit "Transfer Customer Mgt.";
    begin
        TransferCustomerMgt_LC.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnPostUpdateOrderLineOnBeforeInitTempSalesLineQuantities', '', false, false)]
    local procedure OnPostUpdateOrderLineOnBeforeInitTempSalesLineQuantities_FN(var SalesHeader: Record "Sales Header"; var TempSalesLine: Record "Sales Line" temporary)
    var
        TransferCustomerMgt_LC: Codeunit "Transfer Customer Mgt.";
    begin
        TransferCustomerMgt_LC.SetInvoicedQty(SalesHeader, TempSalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnPostUpdateOrderLineOnBeforeUpdateInvoicedValues_FN', '', false, false)]
    local procedure OnPostUpdateOrderLineOnBeforeUpdateInvoicedValues_FN(SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line" temporary; var IsHandled: Boolean)
    var
        TransferCustomerMgt_LC: Codeunit "Transfer Customer Mgt.";
    begin
        TransferCustomerMgt_LC.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;
}

