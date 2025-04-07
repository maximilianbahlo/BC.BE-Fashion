/// <summary>
/// Codeunit contains event subscribers for codeunit 80 "Sales-Post".
/// Modules: [customer-block] [edi] [transfer-customer] [general-whs] [freight-costs] [commission] [intercompany] [consignment]
/// </summary>
codeunit 5407797 "BET FN C80SalesPostEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforePostSalesDoc, '', false, false)]
    local procedure OnBeforePostSalesDoc_FN(var Sender: Codeunit "Sales-Post"; var SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean; PreviewMode: Boolean)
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
    local procedure OnBeforePostCommitSalesDoc(var SalesHeader: Record "Sales Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; PreviewMode: Boolean; var ModifyHeader: Boolean; var CommitIsSuppressed: Boolean; var TempSalesLineGlobal: Record "Sales Line" temporary)
    var
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        if not PreviewMode then
            BETFNSalesPostFunctions.SuppressCommit(CommitIsSuppressed);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterPostSalesDoc, '', false, false)]
    local procedure OnAfterPostSalesDoc_FN(var SalesHeader: Record "Sales Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; SalesShptHdrNo: Code[20]; RetRcpHdrNo: Code[20]; SalesInvHdrNo: Code[20]; SalesCrMemoHdrNo: Code[20])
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

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterCheckSalesDoc, '', false, false)]
    local procedure OnAfterCheckSalesDoc_FN(SalesHeader: Record "Sales Header")
    var
        BETFNWHSPostWhseJnlLineBatch: Codeunit "BET FN Whse Posting Mgt";
    begin
        // [general-whs] WHS PSB bin check.
        BETFNWHSPostWhseJnlLineBatch.SalesHeaderCheckBinMandantoryLocation(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeSalesInvLineInsert, '', false, false)]
    local procedure OnBeforeSalesInvLineInsert_FN(var SalesInvLine: Record "Sales Invoice Line"; SalesInvHeader: Record "Sales Invoice Header"; SalesLine: Record "Sales Line")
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
    local procedure OnAfterSalesInvLineInsert_FN(var SalesInvLine: Record "Sales Invoice Line"; SalesInvHeader: Record "Sales Invoice Header"; SalesLine: Record "Sales Line"; ItemLedgShptEntryNo: Integer; WhseShip: Boolean; WhseReceive: Boolean)
    var
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
    begin
        // [commission] Create commission entries for sales invoice.
        BETFNCommissionMgt.CreateCommissionEntrySalesInv(SalesInvLine, SalesInvHeader, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterSalesCrMemoHeaderInsert, '', false, false)]
    local procedure OnAfterSalesCrMemoHeaderInsert_FN(var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesHeader: Record "Sales Header")
    var
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
    begin
        // [commission] When posting a commission credit memo, mark the commission entry item as posted.
        BETFNCommissionMgt.SetSalesCommissionHeaderPosted(SalesCrMemoHeader, SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeSalesCrMemoLineInsert, '', false, false)]
    local procedure OnBeforeSalesCrMemoLineInsert_FN(var SalesCrMemoLine: Record "Sales Cr.Memo Line"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesLine: Record "Sales Line"; CommitIsSuppressed: Boolean)
    var
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] Fill FN fields in Sales Invoice Line.
        BETFNSalesPostFunctions.BeforeInsertCrMemoLineFromSalesLine_FN(SalesCrMemoLine, SalesCrMemoHeader, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterSalesCrMemoLineInsert, '', false, false)]
    local procedure OnAfterSalesCrMemoLineInsert_FN(var SalesCrMemoLine: Record "Sales Cr.Memo Line"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line")
    var
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
    begin
        // [commission] Create commission entries for sales credit memo.
        BETFNCommissionMgt.CreateCommissionEntrySalesCrMemo(SalesCrMemoLine, SalesCrMemoHeader, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeSalesShptHeaderInsert, '', false, false)]
    local procedure OnBeforeSalesShptHeaderInsert_FN(var SalesShptHeader: Record "Sales Shipment Header"; SalesHeader: Record "Sales Header")
    var
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] Fill fashion fields on sales shipment header.
        BETFNSalesPostFunctions.BeforeInsertShptHeaderFromSalesHeader_FN(SalesShptHeader, SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforePostLines, '', false, false)]
    local procedure OnBeforePostLines_FN(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean; PreviewMode: Boolean)
    var
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] Filter out empty lines in sales.
        BETFNSalesPostFunctions.FilterEmptySalesLines(SalesLine, SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforePurchRcptLineInsert, '', false, false)]
    local procedure OnBeforePurchRcptLineInsert_FN(var PurchRcptLine: Record "Purch. Rcpt. Line"; PurchRcptHeader: Record "Purch. Rcpt. Header"; PurchOrderLine: Record "Purchase Line"; DropShptPostBuffer: Record "Drop Shpt. Post. Buffer"; CommitIsSuppressed: Boolean)
    var
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] Fill fashion fields in Purchase Receipt Line.
        BETFNSalesPostFunctions.FillFNFieldsInInsertPurchRcptLine_FN(PurchRcptHeader, PurchOrderLine, PurchRcptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforePurchRcptHeaderInsert, '', false, false)]
    local procedure OnBeforePurchRcptHeaderInsert_FN(var PurchRcptHeader: Record "Purch. Rcpt. Header"; PurchaseHeader: Record "Purchase Header"; SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean)
    var
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] Fill fashion fields inPurchase Receipt Header.
        BETFNSalesPostFunctions.FillFNFieldsInInsertPurchRcptHeader_FN(PurchaseHeader, SalesHeader, PurchRcptHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeReturnRcptLineInsert, '', false, false)]
    local procedure OnBeforeReturnRcptLineInsert_FN(var ReturnRcptLine: Record "Return Receipt Line"; ReturnRcptHeader: Record "Return Receipt Header"; SalesLine: Record "Sales Line"; CommitIsSuppressed: Boolean)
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
    local procedure OnBeforeReturnRcptHeaderInsert(var ReturnRcptHeader: Record "Return Receipt Header"; SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean; var TempWhseRcptHeader: Record "Warehouse Receipt Header"; WhseReceive: Boolean; var TempWhseShptHeader: Record "Warehouse Shipment Header"; WhseShip: Boolean);
    var
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        BETFNSalesPostFunctions.SetReturnedNotCreditedNotInsertedYet(ReturnRcptHeader, true);
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeSalesShptLineInsert, '', false, false)]
    local procedure OnBeforeSalesShptLineInsert_FN(var SalesShptLine: Record "Sales Shipment Line"; SalesShptHeader: Record "Sales Shipment Header"; SalesLine: Record "Sales Line"; CommitIsSuppressed: Boolean; PostedWhseShipmentLine: Record "Posted Whse. Shipment Line")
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
    local procedure OnBeforeTempPrepmtSalesLineInsert_FN(var TempPrepmtSalesLine: Record "Sales Line" temporary; var TempSalesLine: Record "Sales Line" temporary; SalesHeader: Record "Sales Header"; CompleteFunctionality: Boolean)
    var
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] FN-Felder füllen auf Prepayment Sales Line.
        BETFNSalesPostFunctions.FillFNFieldsInCreatePrepaymentLines_FN(TempPrepmtSalesLine, TempSalesLine, SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterInitAssocItemJnlLine, '', false, false)]
    local procedure OnAfterInitAssocItemJnlLine_FN(var ItemJournalLine: Record "Item Journal Line"; PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; SalesHeader: Record "Sales Header")
    var
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] FN-Felder füllen auf Item Journal Line.
        BETFNSalesPostFunctions.FillFNFieldsInInitAssocItemJnlLine_FN(ItemJournalLine, PurchaseHeader, PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterFinalizePosting, '', false, false)]
    local procedure OnAfterFinalizePosting_FN(var SalesHeader: Record "Sales Header"; var SalesShipmentHeader: Record "Sales Shipment Header"; var SalesInvoiceHeader: Record "Sales Invoice Header"; var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; var ReturnReceiptHeader: Record "Return Receipt Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; CommitIsSuppressed: Boolean; PreviewMode: Boolean)
    var
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] Creating a sales credit memo from return shipment.
        BETFNSalesPostFunctions.CheckSalesCrMemoCreation(SalesHeader, ReturnReceiptHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeFinalizePosting, '', false, false)]
    local procedure OnBeforeFinalizePosting_FN(var SalesHeader: Record "Sales Header"; var TempSalesLineGlobal: Record "Sales Line" temporary; var EverythingInvoiced: Boolean; SuppressCommit: Boolean)
    var
        BETFNSalesPostFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // [cronus-object-functions] FN: EverythingInvoiced = false.
        BETFNSalesPostFunctions.SetEverythingInvoicedBeforeFinalizePosting(EverythingInvoiced);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterFinalizePostingOnBeforeCommit, '', false, false)]
    local procedure OnAfterFinalizePostingOnBeforeCommit_FN(var SalesHeader: Record "Sales Header"; var SalesShipmentHeader: Record "Sales Shipment Header"; var SalesInvoiceHeader: Record "Sales Invoice Header"; var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; var ReturnReceiptHeader: Record "Return Receipt Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; CommitIsSuppressed: Boolean; PreviewMode: Boolean; WhseShip: Boolean; WhseReceive: Boolean)
    var
        BETFNSalesPostICPostingFunct: Codeunit "BET FN Sales Post IC Post Func";
    begin
        if not PreviewMode then
            // [intercompany] Create IC Outbox Transactions.
            BETFNSalesPostICPostingFunct.CreateICOutboxTransaction(SalesHeader, SalesShipmentHeader, SalesInvoiceHeader, SalesCrMemoHeader, WhseShip);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterCheckAndUpdate, '', false, false)]
    local procedure OnAfterCheckAndUpdate_FN(var SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean; PreviewMode: Boolean)
    var
        BETFNSalesPostICPostingFunct: Codeunit "BET FN Sales Post IC Post Func";
    begin
        if not PreviewMode then
            // [intercompany] Check if "IC Source No." exists and process IC Inbox.
            BETFNSalesPostICPostingFunct.CheckICSourceNo(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeSendICDocument, '', false, false)]
    local procedure OnBeforeSendICDocument_FN(var SalesHeader: Record "Sales Header"; var ModifyHeader: Boolean; var IsHandled: Boolean)
    var
        BETFNSalesPostICPostingFunct: Codeunit "BET FN Sales Post IC Post Func";
    begin
        // [intercompany] Disable Cronus-Standard.
        BETFNSalesPostICPostingFunct.DeactivateSendICDocument(SalesHeader, ModifyHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeUpdateHandledICInboxTransaction, '', false, false)]
    local procedure OnBeforeUpdateHandledICInboxTransaction_FN(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        BETFNSalesPostICPostingFunct: Codeunit "BET FN Sales Post IC Post Func";
    begin
        // [intercompany] Disable Cronus-Standard.
        BETFNSalesPostICPostingFunct.DeactivateUpdateHandledICInboxTransaction(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforePostItemJnlLine, '', false, false)]
    local procedure OnBeforePostItemJnlLine_FN(var Sender: Codeunit "Sales-Post"; SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var QtyToBeShipped: Decimal; var QtyToBeShippedBase: Decimal; var QtyToBeInvoiced: Decimal; var QtyToBeInvoicedBase: Decimal; var ItemLedgShptEntryNo: Integer; var ItemChargeNo: Code[20]; var TrackingSpecification: Record "Tracking Specification"; var IsATO: Boolean; CommitIsSuppressed: Boolean; var IsHandled: Boolean)
    var
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Posting function transfer customer.
        BETFNTransferCustomerMgt.PostTransferProcess(SalesHeader, SalesLine, QtyToBeShipped, QtyToBeShippedBase, QtyToBeInvoiced, QtyToBeInvoicedBase, ItemLedgShptEntryNo, ItemChargeNo, TrackingSpecification, IsATO, CommitIsSuppressed, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnCheckAndUpdateOnAfterSetPostingFlags, '', false, false)]
    local procedure OnCheckAndUpdateOnAfterSetPostingFlags_FN(var SalesHeader: Record "Sales Header"; var TempSalesLineGlobal: Record "Sales Line" temporary)
    var
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Set different posting flags for order for transfer customer.
        BETFNTransferCustomerMgt.SetPostingFlags(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforePostInvoice, '', false, false)]
    local procedure OnBeforePostGLAndCustomer_FN(var SalesHeader: Record "Sales Header"; var CustLedgerEntry: Record "Cust. Ledger Entry"; CommitIsSuppressed: Boolean; PreviewMode: Boolean; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; var IsHandled: Boolean)
    var
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Deactivate posting for transfer customer.
        BETFNTransferCustomerMgt.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeCreatePrepaymentLines, '', false, false)]
    local procedure OnBeforeCreatePrepaymentLines_FN(SalesHeader: Record "Sales Header"; var TempPrepmtSalesLine: Record "Sales Line" temporary; CompleteFunctionality: Boolean; var IsHandled: Boolean)
    var
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Deactivate posting for transfer customer.
        BETFNTransferCustomerMgt.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnPostSalesLineOnBeforeInsertInvoiceLine, '', false, false)]
    local procedure OnPostSalesLineOnBeforeInsertInvoiceLine_FN(SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Deactivate posting for transfer customer.
        BETFNTransferCustomerMgt.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnPostSalesLineOnBeforeInsertCrMemoLine, '', false, false)]
    local procedure OnPostSalesLineOnBeforeInsertCrMemoLine_FN(SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Deactivate posting for transfer customer.
        BETFNTransferCustomerMgt.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeUpdatePostingNo, '', false, false)]
    local procedure OnBeforeUpdatePostingNo_FN(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean; var ModifyHeader: Boolean; var IsHandled: Boolean)
    var
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Deactivate posting for transfer customer.
        BETFNTransferCustomerMgt.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnPostSalesLineOnAfterTestUpdatedSalesLine, '', false, false)]
    local procedure OnPostSalesLineOnAfterTestUpdatedSalesLine_FN(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var EverythingInvoiced: Boolean)
    var
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Set "Qty. to Invoice" on SalesLine.
        BETFNTransferCustomerMgt.SetQtyToInvoice(SalesHeader, SalesLine, EverythingInvoiced);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnInsertPostedHeadersOnBeforeInsertInvoiceHeader, '', false, false)]
    local procedure OnInsertPostedHeadersOnBeforeInsertInvoiceHeader_FN(SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Deactivate posting for transfer customer.
        BETFNTransferCustomerMgt.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnPostUpdateOrderLineOnBeforeInitTempSalesLineQuantities, '', false, false)]
    local procedure OnPostUpdateOrderLineOnBeforeInitTempSalesLineQuantities_FN(var SalesHeader: Record "Sales Header"; var TempSalesLine: Record "Sales Line" temporary)
    var
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Set "Quantity Invoiced" on SalesLine.
        BETFNTransferCustomerMgt.SetInvoicedQty(SalesHeader, TempSalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnPostUpdateOrderLineOnBeforeUpdateInvoicedValues, '', false, false)]
    local procedure OnPostUpdateOrderLineOnBeforeUpdateInvoicedValues_FN(SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line" temporary; var IsHandled: Boolean)
    var
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Deactivate posting for transfer customer.
        BETFNTransferCustomerMgt.DisableForTransferCustomer(SalesHeader, IsHandled);
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnPostItemJnlLineOnAfterPrepareItemJnlLine, '', false, false)]
    local procedure OnPostItemJnlLineOnAfterPrepareItemJnlLine_FN(var ItemJournalLine: Record "Item Journal Line"; SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header")
    var
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // Fill FN fields before posting the ItemJnlLine
        BETFNSalesPostingFunctions.FillFNFieldsInPostItemJnlLine_FN(ItemJournalLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnUpdateInvoicedQtyOnShipmentLineOnBeforeModifySalesShptLine, '', false, false)]
    local procedure OnUpdateInvoicedQtyOnShipmentLineOnBeforeModifySalesShptLine(var SalesShptLine: Record "Sales Shipment Line"; QtyToBeInvoiced: Decimal; QtyToBeInvoicedBase: Decimal)
    var
        BETFNInvoicedQtyMgt: Codeunit "BET FN Invoiced Qty Mgt";
    begin
        BETFNInvoicedQtyMgt.SetQtyInInvoiceFieldsForShipAndInvoice(SalesShptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforePostSalesLines, '', false, false)]
    local procedure OnBeforePostSalesLines
#pragma warning disable AL0432
(var SalesHeader: Record "Sales Header"; var TempSalesLineGlobal: Record "Sales Line" temporary; var TempVATAmountLine: Record "VAT Amount Line" temporary; var EverythingInvoiced: Boolean)
#pragma warning restore AL0432
    var
        BETFNShadowStockMgt: Codeunit "BET FN Shadow Stock Mgt.";
    begin
        // [shadow-stock]
        BETFNShadowStockMgt.PostNegAdjFromReturnOrder(SalesHeader, TempSalesLineGlobal);
    end;
}

