/// <summary>
/// Codeunit contains event subscribers for codeunit 80 "Sales-Post".
/// Modules: [customer-block] [edi] [be-commerce] [transfer-customer] [general-whs] [freight-costs] [commission] [intercompany]
/// </summary>
codeunit 5407797 "BET FN C80SalesPostEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforePostSalesDoc', '', false, false)]
    local procedure OnBeforePostSalesDoc_FN(var Sender: Codeunit "Sales-Post"; var SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean; PreviewMode: Boolean)
    var
        CustomerBlockReasonMgt_LC: Codeunit "BET FN Customer Block Rsn Mgt";
        SalesPostFunctions_LC: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] Allgemeine FN Prüfungen.
        SalesPostFunctions_LC.CheckBeforeSalesPost_FN(SalesHeader);

        // [customer-block] Prüfen, ob Debitor geblockt ist.
        CustomerBlockReasonMgt_LC.CheckCustomerBlockedOnBeforePostSalesDoc(SalesHeader);

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterPostSalesDoc', '', false, false)]
    local procedure OnAfterPostSalesDoc_FN(var SalesHeader: Record "Sales Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; SalesShptHdrNo: Code[20]; RetRcpHdrNo: Code[20]; SalesInvHdrNo: Code[20]; SalesCrMemoHdrNo: Code[20])
    var
        SalesPostFunctions_LC: Codeunit "BET FN Sales Posting Functions";
        TransferCustomerMgt_LC: Codeunit "BET FN Transfer Customer Mgt";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        // [edi] EDI-Belege (OUT INVOIC) nach Sales Post exportieren.
        EDIExportMgt_LC.EDIExportAfterSalesPost_FN(SalesHeader, SalesShptHdrNo, SalesInvHdrNo, SalesCrMemoHdrNo);

        // [be-commerce] Webshopbelege (Historie) nach Sales Post erstellen.
        WebshopMgt_LC.CreateHistoricalDocuments(SalesHeader, SalesInvHdrNo, RetRcpHdrNo, SalesCrMemoHdrNo);

        // [cronus-object-functions] "Shipped Not Invoiced" auf Verkaufslieferung setzen.
        SalesPostFunctions_LC.SetShippedNotInvoicedOnSalesShptHeader(SalesShptHdrNo, SalesInvHdrNo);

        // [transfer-customer] Innercompanybelege für Umlagerungsdebitoren buchen.
        TransferCustomerMgt_LC.PostInnerCompanyDocuments(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterCheckSalesDoc', '', false, false)]
    local procedure OnAfterCheckSalesDoc_FN(SalesHeader: Record "Sales Header")
    var
        WHSPostWhseJnlLineBatch_LC: Codeunit "BET FN Whse Posting Mgt";
    begin
        // [general-whs] WHS PSB Lagerplatzprüfung.
        WHSPostWhseJnlLineBatch_LC.SalesHeaderCheckBinMandantoryLocation(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeSalesInvLineInsert', '', false, false)]
    local procedure OnBeforeSalesInvLineInsert_FN(var SalesInvLine: Record "Sales Invoice Line"; SalesInvHeader: Record "Sales Invoice Header"; SalesLine: Record "Sales Line")
    var
        WhseFreightCostMgt_LC: Codeunit "BET FN Warehouse Frt Cst Mgt";
        SalesPostFunctions_LC: Codeunit "BET FN Sales Posting Functions";
    begin
        // [transfer-customer] FN-Felder füllen auf Sales Invoice Line
        SalesPostFunctions_LC.BeforeInsertInvLineFromSalesLine_FN(SalesInvLine, SalesInvHeader, SalesLine);

        // [freight-costs] Geb. WA Nebenkosten anlegen/addieren.
        WhseFreightCostMgt_LC.UpdateInvQtyInPostedWhseAdditionalCosts(SalesInvLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterSalesInvLineInsert', '', false, false)]
    local procedure OnAfterSalesInvLineInsert_FN(var SalesInvLine: Record "Sales Invoice Line"; SalesInvHeader: Record "Sales Invoice Header"; SalesLine: Record "Sales Line"; ItemLedgShptEntryNo: Integer; WhseShip: Boolean; WhseReceive: Boolean)
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // [commission] Provisionsposten errichten für Verkaufsrechnung.
        CommissionMgt_LC.CreateCommissionEntrySalesInv(SalesInvLine, SalesInvHeader, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterSalesCrMemoHeaderInsert', '', false, false)]
    local procedure OnAfterSalesCrMemoHeaderInsert_FN(var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesHeader: Record "Sales Header")
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // [commission] Bei Buchung einer Provisionsgutschrift Provisionsposten als gebucht markieren.
        CommissionMgt_LC.SetSalesCommissionHeaderPosted(SalesCrMemoHeader, SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeSalesCrMemoLineInsert', '', false, false)]
    local procedure OnBeforeSalesCrMemoLineInsert_FN(var SalesCrMemoLine: Record "Sales Cr.Memo Line"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesLine: Record "Sales Line"; CommitIsSuppressed: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] FN Felder füllen in Sales Invoice Line.
        SalesPostFunctions_LC.BeforeInsertCrMemoLineFromSalesLine_FN(SalesCrMemoLine, SalesCrMemoHeader, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterSalesCrMemoLineInsert', '', false, false)]
    local procedure OnAfterSalesCrMemoLineInsert_FN(var SalesCrMemoLine: Record "Sales Cr.Memo Line"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line")
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // [commission] Provisionsposten errichten für Verkaufsgutschrift.
        CommissionMgt_LC.CreateCommissionEntrySalesCrMemo(SalesCrMemoLine, SalesCrMemoHeader, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeSalesShptHeaderInsert', '', false, false)]
    local procedure OnBeforeSalesShptHeaderInsert_FN(var SalesShptHeader: Record "Sales Shipment Header"; SalesHeader: Record "Sales Header")
    var
        SalesPostFunctions_LC: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] Fashion Felder auf Verkauslieferkopf füllen.
        SalesPostFunctions_LC.BeforeInsertShptHeaderFromSalesHeader_FN(SalesShptHeader, SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforePostLines', '', false, false)]
    local procedure OnBeforePostLines_FN(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean; PreviewMode: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] Leere Zeilen abfiltern im Verkauf.
        SalesPostFunctions_LC.FilterEmptySalesLines(SalesLine, SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnPostItemJnlLineOnBeforeTransferReservToItemJnlLine', '', false, false)]
    local procedure OnPostItemJnlLineOnBeforeTransferReservToItemJnlLine_FN(SalesLine: Record "Sales Line"; ItemJnlLine: Record "Item Journal Line")
    var
        SalesPostFunctions_LC: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] FN-Felder füllen vor Buchung der ItemJnlLine.
        SalesPostFunctions_LC.FillFNFieldsInPostItemJnlLine_FN(ItemJnlLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforePurchRcptLineInsert', '', false, false)]
    local procedure OnBeforePurchRcptLineInsert_FN(var PurchRcptLine: Record "Purch. Rcpt. Line"; PurchRcptHeader: Record "Purch. Rcpt. Header"; PurchOrderLine: Record "Purchase Line"; DropShptPostBuffer: Record "Drop Shpt. Post. Buffer"; CommitIsSuppressed: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] FN-Felder füllen auf Purchase Receipt Line.
        SalesPostFunctions_LC.FillFNFieldsInInsertPurchRcptLine_FN(PurchRcptHeader, PurchOrderLine, PurchRcptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforePurchRcptHeaderInsert', '', false, false)]
    local procedure OnBeforePurchRcptHeaderInsert_FN(var PurchRcptHeader: Record "Purch. Rcpt. Header"; PurchaseHeader: Record "Purchase Header"; SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] FN-Felder füllen auf Purchase Receipt Header.
        SalesPostFunctions_LC.FillFNFieldsInInsertPurchRcptHeader_FN(PurchaseHeader, SalesHeader, PurchRcptHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeReturnRcptLineInsert', '', false, false)]
    local procedure OnBeforeReturnRcptLineInsert_FN(var ReturnRcptLine: Record "Return Receipt Line"; ReturnRcptHeader: Record "Return Receipt Header"; SalesLine: Record "Sales Line"; CommitIsSuppressed: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "BET FN Sales Posting Functions";
        BETFNInvoicedQtyMgt: Codeunit "BET FN Invoiced Qty Mgt";
    begin
        // [cronus-object-functions] FN-Felder füllen auf Return Receipt Line.
        SalesPostFunctions_LC.FillFNFieldsInInsertReturnReceiptLine_FN(ReturnRcptLine, ReturnRcptHeader, SalesLine);

        // [invoiced-qty] Bei direkter Fakturierung & Lieferung einer VK-Reklamation auch Quantity in Invoice füllen.
        BETFNInvoicedQtyMgt.SetQtyInCrMemoFieldsForShipAndInvoice(ReturnRcptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeSalesShptLineInsert', '', false, false)]
    local procedure OnBeforeSalesShptLineInsert_FN(var SalesShptLine: Record "Sales Shipment Line"; SalesShptHeader: Record "Sales Shipment Header"; SalesLine: Record "Sales Line"; CommitIsSuppressed: Boolean; PostedWhseShipmentLine: Record "Posted Whse. Shipment Line")
    var
        SalesPostFunctions_LC: Codeunit "BET FN Sales Posting Functions";
        BETFNSalesShipmentLnFuncs: Codeunit "BET FN Sales Shipment Ln Funcs";
        BETFNInvoicedQtyMgt: Codeunit "BET FN Invoiced Qty Mgt";
    begin
        // [cronus-object-functions] FN-Felder füllen auf Sales Shipment Line.
        SalesPostFunctions_LC.FillFNFieldsInInsertShipmentLine_FN(SalesShptLine, SalesShptHeader, SalesLine, PostedWhseShipmentLine);

        // [invoiced-qty] Bei direkter Fakturierung & Liefrung eines VK-Auftrages auch Quantity in Invoice füllen.
        BETFNInvoicedQtyMgt.SetQtyInInvoiceFieldsForShipAndInvoice(SalesShptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeTempPrepmtSalesLineInsert', '', false, false)]
    local procedure OnBeforeTempPrepmtSalesLineInsert_FN(var TempPrepmtSalesLine: Record "Sales Line" temporary; var TempSalesLine: Record "Sales Line" temporary; SalesHeader: Record "Sales Header"; CompleteFunctionality: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] FN-Felder füllen auf Prepayment Sales Line.
        SalesPostFunctions_LC.FillFNFieldsInCreatePrepaymentLines_FN(TempPrepmtSalesLine, TempSalesLine, SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterInitAssocItemJnlLine', '', false, false)]
    local procedure OnAfterInitAssocItemJnlLine_FN(var ItemJournalLine: Record "Item Journal Line"; PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; SalesHeader: Record "Sales Header")
    var
        SalesPostFunctions_LC: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] FN-Felder füllen auf Item Journal Line.
        SalesPostFunctions_LC.FillFNFieldsInInitAssocItemJnlLine_FN(ItemJournalLine, PurchaseHeader, PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterFinalizePosting', '', false, false)]
    local procedure OnAfterFinalizePosting_FN(var SalesHeader: Record "Sales Header"; var SalesShipmentHeader: Record "Sales Shipment Header"; var SalesInvoiceHeader: Record "Sales Invoice Header"; var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; var ReturnReceiptHeader: Record "Return Receipt Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; CommitIsSuppressed: Boolean; PreviewMode: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] Erstellung einer Verkaufsgutschrift aus Rücksendung.
        SalesPostFunctions_LC.CheckSalesCrMemoCreation(SalesHeader, ReturnReceiptHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeFinalizePosting', '', false, false)]
    local procedure OnBeforeFinalizePosting_FN(var SalesHeader: Record "Sales Header"; var TempSalesLineGlobal: Record "Sales Line" temporary; var EverythingInvoiced: Boolean; SuppressCommit: Boolean)
    var
        SalesPostFunctions_LC: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] FN: EverythingInvoiced = false.
        SalesPostFunctions_LC.SetEverythingInvoicedBeforeFinalizePosting(EverythingInvoiced);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterFinalizePostingOnBeforeCommit', '', false, false)]
    local procedure OnAfterFinalizePostingOnBeforeCommit_FN(var SalesHeader: Record "Sales Header"; var SalesShipmentHeader: Record "Sales Shipment Header"; var SalesInvoiceHeader: Record "Sales Invoice Header"; var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; var ReturnReceiptHeader: Record "Return Receipt Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; CommitIsSuppressed: Boolean; PreviewMode: Boolean; WhseShip: Boolean; WhseReceive: Boolean)
    var
        SalesPostICPostingFunct_LC: Codeunit "BET FN Sales Post IC Post Func";
    begin
        if not PreviewMode then begin
            // [intercompany] IC Outbox Transactions erstellen.
            SalesPostICPostingFunct_LC.CreateICOutboxTransaction(SalesHeader, SalesShipmentHeader, SalesInvoiceHeader, SalesCrMemoHeader, WhseShip);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterCheckAndUpdate', '', false, false)]
    local procedure OnAfterCheckAndUpdate_FN(var SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean; PreviewMode: Boolean)
    var
        SalesPostICPostingFunct_LC: Codeunit "BET FN Sales Post IC Post Func";
    begin
        if not PreviewMode then begin
            // [intercompany] IC: Prüfung auf "IC Source No."/Verarbeitung der IC Inbox.
            SalesPostICPostingFunct_LC.CheckICSourceNo(SalesHeader);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeSendICDocument', '', false, false)]
    local procedure OnBeforeSendICDocument_FN(var SalesHeader: Record "Sales Header"; var ModifyHeader: Boolean; var IsHandled: Boolean)
    var
        SalesPostICPostingFunct_LC: Codeunit "BET FN Sales Post IC Post Func";
    begin
        // [intercompany] Cronus-Standard deaktivieren.
        SalesPostICPostingFunct_LC.DeactivateSendICDocument(SalesHeader, ModifyHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeUpdateHandledICInboxTransaction', '', false, false)]
    local procedure OnBeforeUpdateHandledICInboxTransaction_FN(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        SalesPostICPostingFunct_LC: Codeunit "BET FN Sales Post IC Post Func";
    begin
        // [intercompany] Cronus-Standard deaktivieren.
        SalesPostICPostingFunct_LC.DeactivateUpdateHandledICInboxTransaction(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforePostItemJnlLine', '', false, false)]
    local procedure OnBeforePostItemJnlLine_FN(var Sender: Codeunit "Sales-Post"; SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var QtyToBeShipped: Decimal; var QtyToBeShippedBase: Decimal; var QtyToBeInvoiced: Decimal; var QtyToBeInvoicedBase: Decimal; var ItemLedgShptEntryNo: Integer; var ItemChargeNo: Code[20]; var TrackingSpecification: Record "Tracking Specification"; var IsATO: Boolean; CommitIsSuppressed: Boolean; var IsHandled: Boolean)
    var
        TransferCustomerMgt_LC: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Buchungsfunktion Umlagerungsdebitor.
        TransferCustomerMgt_LC.PostTransfer(SalesHeader, SalesLine, QtyToBeShipped, QtyToBeShippedBase, QtyToBeInvoiced, QtyToBeInvoicedBase, ItemLedgShptEntryNo, ItemChargeNo, TrackingSpecification, IsATO, CommitIsSuppressed, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnCheckAndUpdateOnAfterSetPostingFlags', '', false, false)]
    local procedure OnCheckAndUpdateOnAfterSetPostingFlags_FN(var SalesHeader: Record "Sales Header"; var TempSalesLineGlobal: Record "Sales Line" temporary)
    var
        TransferCustomerMgt_LC: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Abeichende posting flags für Auftrag für Umlagerungsdebitor setzen.
        TransferCustomerMgt_LC.SetPostingFlags(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforePostGLAndCustomer', '', false, false)]
    local procedure OnBeforePostGLAndCustomer_FN(var SalesHeader: Record "Sales Header"; var TempInvoicePostBuffer: Record "Invoice Post. Buffer" temporary; var CustLedgerEntry: Record "Cust. Ledger Entry"; CommitIsSuppressed: Boolean; PreviewMode: Boolean; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; var IsHandled: Boolean)
    var
        TransferCustomerMgt_LC: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Buchung für Umlagerungsdebitor deaktivieren.
        TransferCustomerMgt_LC.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeCreatePrepaymentLines', '', false, false)]
    local procedure OnBeforeCreatePrepaymentLines_FN(SalesHeader: Record "Sales Header"; var TempPrepmtSalesLine: Record "Sales Line" temporary; CompleteFunctionality: Boolean; var IsHandled: Boolean)
    var
        TransferCustomerMgt_LC: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Buchung für Umlagerungsdebitor deaktivieren.
        TransferCustomerMgt_LC.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnPostSalesLineOnBeforeInsertInvoiceLine', '', false, false)]
    local procedure OnPostSalesLineOnBeforeInsertInvoiceLine_FN(SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        TransferCustomerMgt_LC: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Buchung für Umlagerungsdebitor deaktivieren.
        TransferCustomerMgt_LC.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnPostSalesLineOnBeforeInsertCrMemoLine', '', false, false)]
    local procedure OnPostSalesLineOnBeforeInsertCrMemoLine_FN(SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        TransferCustomerMgt_LC: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Buchung für Umlagerungsdebitor deaktivieren.
        TransferCustomerMgt_LC.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeUpdatePostingNo', '', false, false)]
    local procedure OnBeforeUpdatePostingNo_FN(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean; var ModifyHeader: Boolean; var IsHandled: Boolean)
    var
        TransferCustomerMgt_LC: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Buchung für Umlagerungsdebitor deaktivieren.
        TransferCustomerMgt_LC.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnPostSalesLineOnAfterTestUpdatedSalesLine', '', false, false)]
    local procedure OnPostSalesLineOnAfterTestUpdatedSalesLine_FN(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var EverythingInvoiced: Boolean)
    var
        TransferCustomerMgt_LC: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Set "Qty. to Invoice" on SalesLine.
        TransferCustomerMgt_LC.SetQtyToInvoice(SalesHeader, SalesLine, EverythingInvoiced);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnInsertPostedHeadersOnBeforeInsertInvoiceHeader', '', false, false)]
    local procedure OnInsertPostedHeadersOnBeforeInsertInvoiceHeader_FN(SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        TransferCustomerMgt_LC: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Buchung für Umlagerungsdebitor deaktivieren.
        TransferCustomerMgt_LC.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnPostUpdateOrderLineOnBeforeInitTempSalesLineQuantities', '', false, false)]
    local procedure OnPostUpdateOrderLineOnBeforeInitTempSalesLineQuantities_FN(var SalesHeader: Record "Sales Header"; var TempSalesLine: Record "Sales Line" temporary)
    var
        TransferCustomerMgt_LC: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Set "Quantity Invoiced" on SalesLine.
        TransferCustomerMgt_LC.SetInvoicedQty(SalesHeader, TempSalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnPostUpdateOrderLineOnBeforeUpdateInvoicedValues', '', false, false)]
    local procedure OnPostUpdateOrderLineOnBeforeUpdateInvoicedValues_FN(SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line" temporary; var IsHandled: Boolean)
    var
        TransferCustomerMgt_LC: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Buchung für Umlagerungsdebitor deaktivieren.
        TransferCustomerMgt_LC.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

}

