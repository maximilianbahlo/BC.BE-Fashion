/// <summary>
/// Codeunit contains event subscribers for code-unit 80 "Sales-Post".
/// Modules: [customer-block] [edi] [transfer-customer] [general-whs] [freight-costs] [commission] [intercompany] [consignment]
/// </summary>
codeunit 5407797 "BET FN C80SalesPostEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforePostSalesDoc, '', false, false)]
    local procedure SalesPost_OnBeforePostSalesDoc(var SalesHeader: Record "Sales Header")
    var
        BETFNConsgtReturnMgt: Codeunit "BET FN Consgt. Return Mgt";
        BETFNCustomerBlockReasonMgt: Codeunit "BET FN Customer Block Rsn Mgt";
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // [fn-core] Show error if cronus posting codeunit is used without commit.
        // does not work, since BE-Fashion does not suppress the commit in all cases where it would be necessary.        
        //if not PreviewMode then
        //    BETFNSalesPostFunctions.ShowNoSuppressCommitError(CommitIsSuppressed);

        // [cronus-object-functions] General FN checks.
        BETFNSalesPostFunctions.CheckBeforeSalesPost_FN(SalesHeader);

        // [customer-block] Check whether the customer is blocked.
        BETFNCustomerBlockReasonMgt.CheckCustomerBlockedOnBeforePostSalesDoc(SalesHeader);

        // [consignment]
        BETFNConsgtReturnMgt.ClearBuffer();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforePostCommitSalesDoc, '', false, false)]
    local procedure SalesPost_OnBeforePostCommitSalesDoc(PreviewMode: Boolean; var CommitIsSuppressed: Boolean)
    var
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        if not PreviewMode then
            BETFNSalesPostFunctions.SuppressCommit(CommitIsSuppressed);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterPostSalesDoc, '', false, false)]
    local procedure SalesPost_OnAfterPostSalesDoc(var SalesHeader: Record "Sales Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; SalesShptHdrNo: Code[20]; RetRcpHdrNo: Code[20]; SalesInvHdrNo: Code[20]; SalesCrMemoHdrNo: Code[20])
    var
        BETFNConsgtReturnMgt: Codeunit "BET FN Consgt. Return Mgt";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        BETFNICDSFNICMgt: Codeunit "BET FN ICDS FN IC Mgt.";
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
        BETFNShadowStockMgt: Codeunit "BET FN Shadow Stock Mgt.";
    begin
        // [edi] Export EDI documents (OUT INVOIC) to Sales Post.
        BETFNEDIExportMgt.EDIExportAfterSalesPost_FN(SalesHeader, SalesShptHdrNo, SalesInvHdrNo, SalesCrMemoHdrNo);

        // [cronus-object-functions] Set "Shipped Not Invoiced" to sales shipment.
        BETFNSalesPostFunctions.SetShippedNotInvoicedOnSalesShptHeader(SalesHeader."Last Shipping No.", SalesInvHdrNo);

        // [transfer-customer] Post innercompany documents for transfer customers.
        BETFNTransferCustomerMgt.PostInnerCompanyDocuments(SalesHeader);

        // [cronus-object-functions] Post innercompany documents for stock transfer customers.
        BETFNSalesPostFunctions.SetReturnedNotCreditedOnReturnReceiptHeader(RetRcpHdrNo, SalesCrMemoHdrNo);

        // [consignment]
        BETFNConsgtReturnMgt.PostShipmentAndReceive();

        // [ic-drop-shipping] Create IC-Transaction for return receipt
        BETFNICDSFNICMgt.CreateICOutboxTransactionFromReturnReceipt(RetRcpHdrNo);

        // [shadow-stock]
        BETFNShadowStockMgt.SalesPostOnAfterPostSalesDoc(SalesHeader, GenJnlPostLine, SalesShptHdrNo, RetRcpHdrNo, SalesInvHdrNo, SalesCrMemoHdrNo);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeSalesInvLineInsert, '', false, false)]
    local procedure SalesPost_OnBeforeSalesInvLineInsert(var SalesInvLine: Record "Sales Invoice Line"; SalesInvHeader: Record "Sales Invoice Header"; SalesLine: Record "Sales Line")
    var
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
        BETFNWhseFreightCostMgt: Codeunit "BET FN Warehouse Frt Cst Mgt";
    begin
        // [transfer-customer] Fill fashion fields in Sales Invoice Line.
        BETFNSalesPostFunctions.BeforeInsertInvLineFromSalesLine_FN(SalesInvLine, SalesInvHeader, SalesLine);

        // [freight-costs] Create/add additional costs for posted warehouse receipt.
        BETFNWhseFreightCostMgt.UpdateInvQtyInPostedWhseAdditionalCosts(SalesInvLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterSalesInvLineInsert, '', false, false)]
    local procedure SalesPost_OnAfterSalesInvLineInsert(var SalesInvLine: Record "Sales Invoice Line"; SalesInvHeader: Record "Sales Invoice Header"; SalesLine: Record "Sales Line")
    var
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
    begin
        // [commission] Create commission entries for sales invoice.
        BETFNCommissionMgt.CreateCommissionEntrySalesInv(SalesInvLine, SalesInvHeader, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterSalesCrMemoHeaderInsert, '', false, false)]
    local procedure SalesPost_OnAfterSalesCrMemoHeaderInsert(var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesHeader: Record "Sales Header")
    var
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
    begin
        // [commission] When posting a commission credit memo, mark the commission entry item as posted.
        BETFNCommissionMgt.SetSalesCommissionHeaderPosted(SalesCrMemoHeader, SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeSalesCrMemoLineInsert, '', false, false)]
    local procedure SalesPost_OnBeforeSalesCrMemoLineInsert(var SalesCrMemoLine: Record "Sales Cr.Memo Line"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesLine: Record "Sales Line")
    var
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] Fill FN fields in Sales Invoice Line.
        BETFNSalesPostFunctions.BeforeInsertCrMemoLineFromSalesLine_FN(SalesCrMemoLine, SalesCrMemoHeader, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterSalesCrMemoLineInsert, '', false, false)]
    local procedure SalesPost_OnAfterSalesCrMemoLineInsert(var SalesCrMemoLine: Record "Sales Cr.Memo Line"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesLine: Record "Sales Line")
    var
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
    begin
        // [commission] Create commission entries for sales credit memo.
        BETFNCommissionMgt.CreateCommissionEntrySalesCrMemo(SalesCrMemoLine, SalesCrMemoHeader, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeSalesShptHeaderInsert, '', false, false)]
    local procedure SalesPost_OnBeforeSalesShptHeaderInsert(var SalesShptHeader: Record "Sales Shipment Header"; SalesHeader: Record "Sales Header")
    var
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] Fill fashion fields on sales shipment header.
        BETFNSalesPostFunctions.BeforeInsertShptHeaderFromSalesHeader_FN(SalesShptHeader, SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforePostLines, '', false, false)]
    local procedure SalesPost_OnBeforePostLines(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header")
    var
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] Filter out empty lines in sales.
        BETFNSalesPostFunctions.FilterEmptySalesLines(SalesLine, SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforePurchRcptLineInsert, '', false, false)]
    local procedure SalesPost_OnBeforePurchRcptLineInsert(var PurchRcptLine: Record "Purch. Rcpt. Line"; PurchRcptHeader: Record "Purch. Rcpt. Header"; PurchOrderLine: Record "Purchase Line")
    var
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] Fill fashion fields in Purchase Receipt Line.
        BETFNSalesPostFunctions.FillFNFieldsInInsertPurchRcptLine_FN(PurchRcptHeader, PurchOrderLine, PurchRcptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforePurchRcptHeaderInsert, '', false, false)]
    local procedure SalesPost_OnBeforePurchRcptHeaderInsert(var PurchRcptHeader: Record "Purch. Rcpt. Header"; PurchaseHeader: Record "Purchase Header"; SalesHeader: Record "Sales Header")
    var
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] Fill fashion fields inPurchase Receipt Header.
        BETFNSalesPostFunctions.FillFNFieldsInInsertPurchRcptHeader_FN(PurchaseHeader, SalesHeader, PurchRcptHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeReturnRcptLineInsert, '', false, false)]
    local procedure SalesPost_OnBeforeReturnRcptLineInsert(var ReturnRcptLine: Record "Return Receipt Line"; ReturnRcptHeader: Record "Return Receipt Header"; SalesLine: Record "Sales Line")
    var
        BETFNInvoicedQtyMgt: Codeunit "BET FN Invoiced Qty Mgt";
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] FN-Felder füllen auf Return Receipt Line.
        BETFNSalesPostFunctions.FillFNFieldsInInsertReturnReceiptLine_FN(ReturnRcptLine, ReturnRcptHeader, SalesLine);

        // [invoiced-qty] For direct invoicing & delivery of a sales return order, also fill "Quantity in Invoice".
        BETFNInvoicedQtyMgt.SetQtyInCrMemoFieldsForShipAndInvoice(ReturnRcptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeReturnRcptHeaderInsert, '', false, false)]
    local procedure SalesPost_OnBeforeReturnRcptHeaderInsert(var ReturnRcptHeader: Record "Return Receipt Header")
    var
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        BETFNSalesPostFunctions.SetReturnedNotCreditedNotInsertedYet(ReturnRcptHeader, true);
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeSalesShptLineInsert, '', false, false)]
    local procedure SalesPost_OnBeforeSalesShptLineInsert(var SalesShptLine: Record "Sales Shipment Line"; SalesShptHeader: Record "Sales Shipment Header"; SalesLine: Record "Sales Line"; PostedWhseShipmentLine: Record "Posted Whse. Shipment Line")
    var
        BETFNInvoicedQtyMgt: Codeunit "BET FN Invoiced Qty Mgt";
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] FN-Felder füllen auf Sales Shipment Line.
        BETFNSalesPostFunctions.FillFNFieldsInInsertShipmentLine_FN(SalesShptLine, SalesShptHeader, SalesLine, PostedWhseShipmentLine);

        // [invoiced-qty] For direct invoicing & delivery of a sales order, also fill "Quantity in Invoice".
        BETFNInvoicedQtyMgt.SetQtyInInvoiceFieldsForShipAndInvoice(SalesShptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeTempPrepmtSalesLineInsert, '', false, false)]
    local procedure SalesPost_OnBeforeTempPrepmtSalesLineInsert(var TempPrepmtSalesLine: Record "Sales Line" temporary; var TempSalesLine: Record "Sales Line" temporary; SalesHeader: Record "Sales Header")
    var
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] FN-Felder füllen auf Prepayment Sales Line.
        BETFNSalesPostFunctions.FillFNFieldsInCreatePrepaymentLines_FN(TempPrepmtSalesLine, TempSalesLine, SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterInitAssocItemJnlLine, '', false, false)]
    local procedure SalesPost_OnAfterInitAssocItemJnlLine(var ItemJournalLine: Record "Item Journal Line"; PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line")
    var
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] FN-Felder füllen auf Item Journal Line.
        BETFNSalesPostFunctions.FillFNFieldsInInitAssocItemJnlLine_FN(ItemJournalLine, PurchaseHeader, PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterFinalizePosting, '', false, false)]
    local procedure SalesPost_OnAfterFinalizePosting(var SalesHeader: Record "Sales Header"; var ReturnReceiptHeader: Record "Return Receipt Header")
    var
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] Creating a sales credit memo from return shipment.
        BETFNSalesPostFunctions.CheckSalesCrMemoCreation(SalesHeader, ReturnReceiptHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeFinalizePosting, '', false, false)]
    local procedure SalesPost_OnBeforeFinalizePosting(var EverythingInvoiced: Boolean)
    var
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] FN: EverythingInvoiced = false.
        BETFNSalesPostFunctions.SetEverythingInvoicedBeforeFinalizePosting(EverythingInvoiced);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterFinalizePostingOnBeforeCommit, '', false, false)]
    local procedure SalesPost_OnAfterFinalizePostingOnBeforeCommit(var SalesHeader: Record "Sales Header"; var SalesShipmentHeader: Record "Sales Shipment Header"; var SalesInvoiceHeader: Record "Sales Invoice Header"; var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; var PreviewMode: Boolean; WhseShip: Boolean)
    var
        BETFNSalesPostICPostingFunct: Codeunit "BET FN Sales Post IC Post Func";
    begin
        if not PreviewMode then
            // [intercompany] Create IC Outbox Transactions.
            BETFNSalesPostICPostingFunct.CreateICOutboxTransaction(SalesHeader, SalesShipmentHeader, SalesInvoiceHeader, SalesCrMemoHeader, WhseShip);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterCheckAndUpdate, '', false, false)]
    local procedure SalesPost_OnAfterCheckAndUpdate(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean)
    var
        BETFNSalesPostICPostingFunct: Codeunit "BET FN Sales Post IC Post Func";
    begin
        if not PreviewMode then
            // [intercompany] Check if "IC Source No." exists and process IC Inbox.
            BETFNSalesPostICPostingFunct.CheckICSourceNo(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeSendICDocument, '', false, false)]
    local procedure SalesPost_OnBeforeSendICDocument(var SalesHeader: Record "Sales Header"; var ModifyHeader: Boolean; var IsHandled: Boolean)
    var
        BETFNSalesPostICPostingFunct: Codeunit "BET FN Sales Post IC Post Func";
    begin
        // [intercompany] Disable Cronus-Standard.
        BETFNSalesPostICPostingFunct.DeactivateSendICDocument(SalesHeader, ModifyHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeUpdateHandledICInboxTransaction, '', false, false)]
    local procedure SalesPost_OnBeforeUpdateHandledICInboxTransaction(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        BETFNSalesPostICPostingFunct: Codeunit "BET FN Sales Post IC Post Func";
    begin
        // [intercompany] Disable Cronus-Standard.
        BETFNSalesPostICPostingFunct.DeactivateUpdateHandledICInboxTransaction(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforePostItemJnlLine, '', false, false)]
    local procedure SalesPost_OnBeforePostItemJnlLine(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var QtyToBeShipped: Decimal; var QtyToBeShippedBase: Decimal; var QtyToBeInvoiced: Decimal; var QtyToBeInvoicedBase: Decimal; var ItemLedgShptEntryNo: Integer; var ItemChargeNo: Code[20]; var TrackingSpecification: Record "Tracking Specification"; var IsATO: Boolean; CommitIsSuppressed: Boolean; var IsHandled: Boolean)
    var
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Posting function transfer customer.
        BETFNTransferCustomerMgt.PostTransferProcess(SalesHeader, SalesLine, QtyToBeShipped, QtyToBeShippedBase, QtyToBeInvoiced, QtyToBeInvoicedBase, ItemLedgShptEntryNo, ItemChargeNo, TrackingSpecification, IsATO, CommitIsSuppressed, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnCheckAndUpdateOnAfterSetPostingFlags, '', false, false)]
    local procedure SalesPost_OnCheckAndUpdateOnAfterSetPostingFlags(var SalesHeader: Record "Sales Header")
    var
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Set different posting flags for order for transfer customer.
        BETFNTransferCustomerMgt.SetPostingFlags(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforePostInvoice, '', false, false)]
    local procedure SalesPost_OnBeforePostInvoice(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Deactivate posting for transfer customer.
        BETFNTransferCustomerMgt.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeCreatePrepaymentLines, '', false, false)]
    local procedure SalesPost_OnBeforeCreatePrepaymentLines(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Deactivate posting for transfer customer.
        BETFNTransferCustomerMgt.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnPostSalesLineOnBeforeInsertInvoiceLine, '', false, false)]
    local procedure SalesPost_OnPostSalesLineOnBeforeInsertInvoiceLine(SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Deactivate posting for transfer customer.
        BETFNTransferCustomerMgt.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnPostSalesLineOnBeforeInsertCrMemoLine, '', false, false)]
    local procedure SalesPost_OnPostSalesLineOnBeforeInsertCrMemoLine(SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Deactivate posting for transfer customer.
        BETFNTransferCustomerMgt.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeUpdatePostingNo, '', false, false)]
    local procedure SalesPost_OnBeforeUpdatePostingNo(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Deactivate posting for transfer customer.
        BETFNTransferCustomerMgt.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnPostSalesLineOnAfterTestUpdatedSalesLine, '', false, false)]
    local procedure SalesPost_OnPostSalesLineOnAfterTestUpdatedSalesLine(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var EverythingInvoiced: Boolean)
    var
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Set "Qty. to Invoice" on SalesLine.
        BETFNTransferCustomerMgt.SetQtyToInvoice(SalesHeader, SalesLine, EverythingInvoiced);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnInsertPostedHeadersOnBeforeInsertInvoiceHeader, '', false, false)]
    local procedure SalesPost_OnInsertPostedHeadersOnBeforeInsertInvoiceHeader(SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Deactivate posting for transfer customer.
        BETFNTransferCustomerMgt.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnPostUpdateOrderLineOnBeforeInitTempSalesLineQuantities, '', false, false)]
    local procedure SalesPost_OnPostUpdateOrderLineOnBeforeInitTempSalesLineQuantities(var SalesHeader: Record "Sales Header"; var TempSalesLine: Record "Sales Line" temporary)
    var
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Set "Quantity Invoiced" on SalesLine.
        BETFNTransferCustomerMgt.SetInvoicedQty(SalesHeader, TempSalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnPostUpdateOrderLineOnBeforeUpdateInvoicedValues, '', false, false)]
    local procedure SalesPost_OnPostUpdateOrderLineOnBeforeUpdateInvoicedValues(SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Deactivate posting for transfer customer.
        BETFNTransferCustomerMgt.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnPostItemJnlLineOnAfterPrepareItemJnlLine, '', false, false)]
    local procedure SalesPost_OnPostItemJnlLineOnAfterPrepareItemJnlLine(var ItemJournalLine: Record "Item Journal Line"; SalesLine: Record "Sales Line")
    var
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // Fill FN fields before posting the ItemJnlLine
        BETFNSalesPostingFunctions.FillFNFieldsInPostItemJnlLine_FN(ItemJournalLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnUpdateInvoicedQtyOnShipmentLineOnBeforeModifySalesShptLine, '', false, false)]
    local procedure SalesPost_OnUpdateInvoicedQtyOnShipmentLineOnBeforeModifySalesShptLine(var SalesShptLine: Record "Sales Shipment Line")
    var
        BETFNInvoicedQtyMgt: Codeunit "BET FN Invoiced Qty Mgt";
    begin
        BETFNInvoicedQtyMgt.SetQtyInInvoiceFieldsForShipAndInvoice(SalesShptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforePostSalesLines, '', false, false)]
    local procedure SalesPost_OnBeforePostSalesLines
#pragma warning disable AL0432
(var SalesHeader: Record "Sales Header"; var TempSalesLineGlobal: Record "Sales Line" temporary)
#pragma warning restore AL0432
    var
        BETFNShadowStockMgt: Codeunit "BET FN Shadow Stock Mgt.";
    begin
        // [shadow-stock]
        BETFNShadowStockMgt.PostNegAdjFromReturnOrder(SalesHeader, TempSalesLineGlobal);
    end;
}

