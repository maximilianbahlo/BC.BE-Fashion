/// <summary>
/// Codeunit contains event subscribers for codeunit 90.
/// Modules: [cronus-object-functions] [edi] [component-providing] [commission] [consignment] [intercompany]
/// </summary>
codeunit 5407796 "BET FN C90PurchPostEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforePostPurchaseDoc, '', false, false)]
    local procedure OnBeforePostPurchaseDoc_FN(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean; CommitIsSupressed: Boolean; var HideProgressWindow: Boolean; var ItemJnlPostLine: Codeunit "Item Jnl.-Post Line"; var IsHandled: Boolean)
    var
        BETFNICDSSalesMgt: Codeunit "BET FN ICDS Sales Mgt.";
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        // [fn-core] Show error if cronus posting codeunit is used without commit.
        // does not work, since BE-Fashion does not suppress the commit in all cases where it would be necessary. 
        //PurchPostFunctions_LC.ShowNoSuppressCommitError(CommitIsSupressed);

        if not BETFNFeatureKeyMgt.IsCronusOverReceiptHandlingEnabled() then
            // [cronus-object-functions] überlieferte Menge auf Einkaufsbestellung aktualisieren.
#pragma warning disable AL0432
            PurchPostFunctions_LC.OvershipQtyCorrection_FN(PurchaseHeader);
#pragma warning restore AL0432

        // [cronus-object-functions] Pflichtfeldprüfung Reklamationsgrund für Einkaufsreklamation, Einkaufsgutschrift.
        PurchPostFunctions_LC.CheckReturnReason_FN(PurchaseHeader);

        // [cronus-object-functions] Prüfen ob alle Artikelzeilen zu einer Lieferung/Rücklieferung gehören.
        PurchPostFunctions_LC.CheckPurchaseInvoiceOrCRMemoItemWithoutShipment_FN(PurchaseHeader);

        // [ic-drop-shipping]
        BETFNICDSSalesMgt.PostSalesReturnBeforePurchaseReturn(PurchaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPostPurchaseDoc, '', false, false)]
    local procedure OnAfterPostPurchaseDoc_FN(var PurchaseHeader: Record "Purchase Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; PurchRcpHdrNo: Code[20]; RetShptHdrNo: Code[20]; PurchInvHdrNo: Code[20]; PurchCrMemoHdrNo: Code[20])
    var
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
        PostComponentProviding_LC: Codeunit "BET FN Posting Comp Prov Mgt";
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // [edi] EDI Export OUT DESADV.
        EDIExportMgt_LC.EDIExportReturnShipment(PurchaseHeader, RetShptHdrNo);

        // [component-providing] Komponentenbeistellung.
        PostComponentProviding_LC.OnAfterPurchRcptLineInsert(PurchaseHeader, PurchRcpHdrNo, RetShptHdrNo, PurchInvHdrNo, PurchCrMemoHdrNo);

        // [cronus-object-functions] Einkaufsgutschrift bei Buchung einer Einkaufsrechnung errichten, falls "Errichte Gutschrift" am Sachkonto definiert ist.
        PurchPostFunctions_LC.CreateAndPostCrMemo_FN(PurchInvHdrNo);

        // [cronus-object-functions] "Received Not Invoiced" auf Einkaufslieferung setzen.
        PurchPostFunctions_LC.SetReceivedtNotInvoicedOnPurchRcptHeader(PurchInvHdrNo);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPurchInvHeaderInsert, '', false, false)]
    local procedure OnAfterPurchInvHeaderInsert_FN(var PurchInvHeader: Record "Purch. Inv. Header"; var PurchHeader: Record "Purchase Header")
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // [commission] Provisionsabrechnung.
        CommissionMgt_LC.SetPurchaseCommissionHeaderPosted(PurchInvHeader, PurchHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPurchInvLineInsert, '', false, false)]
    local procedure OnAfterPurchInvLineInsert_FN(var PurchInvLine: Record "Purch. Inv. Line"; PurchInvHeader: Record "Purch. Inv. Header"; PurchLine: Record "Purchase Line"; ItemLedgShptEntryNo: Integer; WhseShip: Boolean; WhseReceive: Boolean)
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // [commission] Provisionsabrechnung.
        CommissionMgt_LC.CreateCommissionEntryPurchaseInv(PurchInvLine, PurchInvHeader, PurchLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPurchCrMemoLineInsert, '', false, false)]
    local procedure OnAfterPurchCrMemoLineInsert_FN(var PurchCrMemoLine: Record "Purch. Cr. Memo Line"; var PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr."; var PurchLine: Record "Purchase Line")
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // [commission] Provisionsabrechnung.
        CommissionMgt_LC.CreateCommissionEntryPurchaseCrMemo(PurchCrMemoLine, PurchCrMemoHdr, PurchLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterFinalizePosting, '', false, false)]
    local procedure OnAfterFinalizePosting_FN(var PurchHeader: Record "Purchase Header"; var PurchRcptHeader: Record "Purch. Rcpt. Header"; var PurchInvHeader: Record "Purch. Inv. Header"; var PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr."; var ReturnShptHeader: Record "Return Shipment Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line")
    var
        PurchPostICPostingFunct_LC: Codeunit "BET FN Purch Post IC Post Func";
    begin
        // [intercompany] IC Rücksendung für Einkaufsreklamation erstellen.
        PurchPostICPostingFunct_LC.CreateICReturnShipmentForReturnOrder(PurchHeader, ReturnShptHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforePurchRcptHeaderInsert, '', false, false)]
    local procedure OnBeforePurchRcptHeaderInsert_FN(var PurchRcptHeader: Record "Purch. Rcpt. Header"; var PurchaseHeader: Record "Purchase Header")
    var
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // [cronus-object-functions]Fill fashion fields inInsertReceiptHeader().
        PurchPostFunctions_LC.FillFNFieldsInInsertReceiptHeader(PurchRcptHeader, PurchaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforeReturnShptLineInsert, '', false, false)]
    local procedure OnBeforeReturnShptLineInsert_FN(var ReturnShptLine: Record "Return Shipment Line"; var ReturnShptHeader: Record "Return Shipment Header"; var PurchLine: Record "Purchase Line")
    var
        BETFNInvoicedQtyMgt: Codeunit "BET FN Invoiced Qty Mgt";
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // [cronus-object-functions]Fill fashion fields inReturn Shipment Line InsertReturnShipmentLine().
        PurchPostFunctions_LC.FillFNFieldsInInsertReturnShipmentLine(ReturnShptLine, ReturnShptHeader);

        // [invoiced-qty] Bei direkter Fakturierung & Lieferung einer EK-Reklamation auch Quantity in Cr. Memo füllen.
        BETFNInvoicedQtyMgt.SetQtyInCrMemoFieldsForShipAndInvoice(ReturnShptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforeReturnShptHeaderInsert, '', false, false)]
    local procedure OnBeforeReturnShptHeaderInsert_FN(var ReturnShptHeader: Record "Return Shipment Header"; var PurchHeader: Record "Purchase Header")
    var
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // [cronus-object-functions] FN Felder füllen in Return Shipment Header InsertReturnShipmentHeader().
        PurchPostFunctions_LC.FillFNFieldsInInsertReturnShipmentHeader(ReturnShptHeader, PurchHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforePurchRcptLineInsert, '', false, false)]
    local procedure OnBeforePurchRcptLineInsert_FN(var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchRcptHeader: Record "Purch. Rcpt. Header"; var PurchLine: Record "Purchase Line"; PostedWhseRcptLine: Record "Posted Whse. Receipt Line"; CommitIsSupressed: Boolean)
    var
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
        BETFNInvoicedQtyMgt: Codeunit "BET FN Invoiced Qty Mgt";
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // [cronus-object-functions] FN Felder füllen in Purchase Receipt Line (InsertReceiptLine).
        PurchPostFunctions_LC.FillFNFieldsInInsertReceiptLine(PurchRcptLine, PurchRcptHeader, PurchLine, PostedWhseRcptLine);

        // [consignment] EDI Export Posten als verarbeitet markieren bei Buchung der EK-Lieferung.
        ConsignmentMgt_LC.SetProcessedOnEDIExportEntry(PurchRcptLine);

        // [invoiced-qty] Bei direkter Fakturierung & Lieferung einer EK-Reklamation auch Quantity in Invoice füllen.
        BETFNInvoicedQtyMgt.SetQtyInInvoiceForReceiveAndInvoice(PurchRcptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforePostLines, '', false, false)]
    local procedure OnBeforePostLines_FN(var PurchLine: Record "Purchase Line"; PurchHeader: Record "Purchase Header"; PreviewMode: Boolean; CommitIsSupressed: Boolean)
    var
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // [cronus-object-functions] Zeilen ohne "Menge akt. Lieferung" ausschließen.
        PurchPostFunctions_LC.FilterEmptyPurchaseLines(PurchLine, PurchHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterCheckPurchDoc, '', false, false)]
    local procedure OnAfterCheckPurchDoc_FN(var PurchHeader: Record "Purchase Header"; CommitIsSupressed: Boolean; WhseShip: Boolean; WhseReceive: Boolean)
    var
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // [cronus-object-functions] Prüfung Einkaufsart bei Einkaufsrechnungen.
        PurchPostFunctions_LC.CheckPurchaseType(PurchHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforeDeleteAfterPosting, '', false, false)]
    local procedure OnBeforeDeleteAfterPosting_FN(var PurchaseHeader: Record "Purchase Header"; var PurchInvHeader: Record "Purch. Inv. Header"; var PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr."; var SkipDelete: Boolean; CommitIsSupressed: Boolean)
    var
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // [cronus-object-functions] Archivieren von Einkaufsbestellung/Einkaufsreklamation beim Löschen der Belege.
        PurchPostFunctions_LC.ArchivePurchaseDocumentOnDelete(PurchaseHeader, SkipDelete);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforePurchInvLineInsert, '', false, false)]
    local procedure OnBeforePurchInvLineInsert_FN(var PurchInvLine: Record "Purch. Inv. Line"; var PurchInvHeader: Record "Purch. Inv. Header"; var PurchaseLine: Record "Purchase Line"; CommitIsSupressed: Boolean)
    var
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // [cronus-object-functions] FN Felder füllen in Purchase Invoice Line.
        PurchPostFunctions_LC.FillFNPurchInvLineFieldsInPostPurchLine(PurchInvLine, PurchaseLine);

        // [edi] Update EDI export entries when posting the purchase invoice.
        PurchPostFunctions_LC.UpdateEDIExportEntryForInvoice(PurchInvLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforePurchCrMemoLineInsert, '', false, false)]
    local procedure OnBeforePurchCrMemoLineInsert_FN(var PurchCrMemoLine: Record "Purch. Cr. Memo Line"; var PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr."; var PurchLine: Record "Purchase Line"; CommitIsSupressed: Boolean)
    var
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // [cronus-object-functions] FN Felder füllen in Purchase Cr. Memo Line.
        PurchPostFunctions_LC.FillFNPurchCrMemoLineFieldsInPostPurchLine(PurchCrMemoLine, PurchLine);

        // [edi] EDI Exportposten aktualisieren bei Buchung der Einkaufsgutschrift.
        EDIExportMgt_LC.UpdateEDIExportEntryForCrMemo(PurchCrMemoLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterInitAssocItemJnlLine, '', false, false)]
    local procedure OnAfterInitAssocItemJnlLine_FN(var ItemJournalLine: Record "Item Journal Line"; SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; PurchaseHeader: Record "Purchase Header")
    var
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // [cronus-object-functions] FN Felder füllen in Assoc. Item Jnl Line (Direktlieferung/Drop Shipment).
        PurchPostFunctions_LC.FillFNFieldsInInitAssocItemJnlLine(ItemJournalLine, SalesHeader, SalesLine, PurchaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforePurchLineDeleteAll, '', false, false)]
    local procedure OnBeforePurchLineDeleteAll_FN(var PurchaseLine: Record "Purchase Line"; CommitIsSupressed: Boolean)
    var
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // [cronus-object-functions] Löschen der (Drop Shipment) Verknüpfung zur Sales Line.
        PurchPostFunctions_LC.DeleteDropShipmentLinksOnAssocSalesLine(PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforeSalesShptHeaderInsert, '', false, false)]
    local procedure OnBeforeSalesShptHeaderInsert_FN(var SalesShptHeader: Record "Sales Shipment Header"; SalesOrderHeader: Record "Sales Header"; CommitIsSupressed: Boolean)
    var
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // [cronus-object-functions] FN Felder füllen in Sales Shipment Header InsertSalesShptHeader().
        PurchPostFunctions_LC.FillFNFieldsInInsertSalesShptHeader(SalesShptHeader, SalesOrderHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforeSalesShptLineInsert, '', false, false)]
    local procedure OnBeforeSalesShptLineInsert_FN(var SalesShptLine: Record "Sales Shipment Line"; SalesShptHeader: Record "Sales Shipment Header"; SalesLine: Record "Sales Line"; CommitIsSupressed: Boolean; DropShptPostBuffer: Record "Drop Shpt. Post. Buffer")
    var
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // [cronus-object-functions] FN Felder füllen in Sales Shipment Line InsertSalesShptLine().
        PurchPostFunctions_LC.FillFNFieldsInsertSalesShptLine(SalesShptLine, SalesShptHeader, SalesLine);
    end;

    [Obsolete('#30848 Pending removal - field will be replaced wih field Over-Receipt Quantity.')]
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforePostUpdateOrderLineModifyTempLine, '', false, false)]
    local procedure OnBeforePostUpdateOrderLineModifyTempLine_FN(var TempPurchaseLine: Record "Purchase Line" temporary; WhseShip: Boolean; WhseReceive: Boolean; PurchHeader: Record "Purchase Header"; CommitIsSuppressed: Boolean)
    var
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        // [cronus-object-functions] FN Felder füllen in Purchase Line Update bei Buchung.
        if not BETFNFeatureKeyMgt.IsCronusOverReceiptHandlingEnabled() then
#pragma warning disable AL0432
            PurchPostFunctions_LC.FillFNFieldsInPostUpdateOrderLine(TempPurchaseLine, WhseShip, WhseReceive, PurchHeader);
#pragma warning restore AL0432
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforeSendICDocument, '', false, false)]
    local procedure OnBeforeSendICDocument_FN(var PurchHeader: Record "Purchase Header"; var ModifyHeader: Boolean; var IsHandled: Boolean)
    var
        PurchPostICPostingFunct_LC: Codeunit "BET FN Purch Post IC Post Func";
    begin
        // [intercompany] Cronus-Standard deaktivieren.
        PurchPostICPostingFunct_LC.DeactivateSendICDocument(PurchHeader, ModifyHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforeUpdateHandledICInboxTransaction, '', false, false)]
    local procedure OnBeforeUpdateHandledICInboxTransaction_FN(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    var
        PurchPostICPostingFunct_LC: Codeunit "BET FN Purch Post IC Post Func";
    begin
        // [intercompany] Cronus-Standard deaktivieren.
        PurchPostICPostingFunct_LC.DeactivateUpdateHandledICInboxTransaction(PurchaseHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnCheckAndUpdateOnBeforeCalcInvDiscount, '', false, false)]
    local procedure OnCheckAndUpdateOnBeforeCalcInvDiscount_FN(var PurchaseHeader: Record "Purchase Header"; WarehouseReceiptHeader: Record "Warehouse Receipt Header"; WarehouseShipmentHeader: Record "Warehouse Shipment Header"; WhseReceive: Boolean; WhseShip: Boolean; var RefreshNeeded: Boolean)
    var
        PurchPostICPostingFunct_LC: Codeunit "BET FN Purch Post IC Post Func";
    begin
        // [intercompany] IC Prüfungen vor Buchung.
        PurchPostICPostingFunct_LC.CheckICPartnerCode(PurchaseHeader, WarehouseReceiptHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPostPurchaseDocDropShipment, '', false, false)]
    local procedure OnAfterPostPurchaseDocDropShipment_FN(SalesShptNo: Code[20]; CommitIsSupressed: Boolean)
    var
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        SalesShipmentHeader: Record "Sales Shipment Header";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
    begin
        // [edi] Create OUT DESADV after posting Drop Shipment
        if SalesShipmentHeader.Get(SalesShptNo) then
            BETFNEDIExportMgt.CreateEdiExportHandlerEntryEx(Database::"Sales Shipment Header", 0, SalesShptNo, BETFNEDIExportHandler."EDI Document Type"::"OUT DESADV", BETFNEDIExportHandler, BETFNEDIExportHandler.Status::Create, false, Enum::"BET FN EDI OUT Processing Type"::" ");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterDeleteAfterPosting, '', false, false)]
    local procedure OnAfterDeleteAfterPosting(PurchHeader: Record "Purchase Header"; PurchInvHeader: Record "Purch. Inv. Header"; PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr."; CommitIsSupressed: Boolean);
    var
        BETFNPullBackMgt: Codeunit "BET FN Pull Back Mgt.";
    begin
        // [scancheck] [pmde] Finish Scan Check if Transfer Header was created from a Pull Back Scan Request
        BETFNPullBackMgt.FinishReturnScan(PurchHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPurchRcptLineInsert, '', false, false)]
    local procedure OnAfterPurchRcptLineInsert(PurchaseLine: Record "Purchase Line"; var PurchRcptLine: Record "Purch. Rcpt. Line"; ItemLedgShptEntryNo: Integer; WhseShip: Boolean; WhseReceive: Boolean; CommitIsSupressed: Boolean; PurchInvHeader: Record "Purch. Inv. Header"; var TempTrackingSpecification: Record "Tracking Specification" temporary; PurchRcptHeader: Record "Purch. Rcpt. Header"; TempWhseRcptHeader: Record "Warehouse Receipt Header"; xPurchLine: Record "Purchase Line"; var TempPurchLineGlobal: Record "Purchase Line" temporary);
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
        ItemLedgerDocumentType: Enum "Item Ledger Document Type";
    begin
        // [consignment] fill item ledger entry on EDI Export Entry
        if PurchRcptLine.Type = PurchRcptLine.Type::Item then
            BETFNConsignmentMgt.PurchDiffOrderEntryNoOnBETFNEDIExportEntry(ItemLedgerEntry, ItemLedgerDocumentType::"Purchase Receipt", PurchRcptLine."Document No.", PurchRcptLine."Line No.", PurchRcptLine.Quantity);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterReturnShptLineInsert, '', false, false)]
    local procedure OnAfterReturnShptLineInsert(var ReturnShptLine: Record "Return Shipment Line"; ReturnShptHeader: Record "Return Shipment Header"; PurchLine: Record "Purchase Line"; ItemLedgShptEntryNo: Integer; WhseShip: Boolean; WhseReceive: Boolean; CommitIsSupressed: Boolean; var TempWhseShptHeader: Record "Warehouse Shipment Header" temporary; PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr."; xPurchLine: Record "Purchase Line")
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
        ItemLedgerDocumentType: Enum "Item Ledger Document Type";
    begin
        // [consignment] fill item ledger entry on EDI Export Entry
        if ReturnShptLine.Type = ReturnShptLine.Type::Item then
            BETFNConsignmentMgt.PurchDiffOrderEntryNoOnBETFNEDIExportEntry(ItemLedgerEntry, ItemLedgerDocumentType::"Purchase Return Shipment", ReturnShptLine."Document No.", ReturnShptLine."Line No.", ReturnShptLine.Quantity);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforeCheckAssociatedSalesOrderLine, '', false, false)]
    local procedure OnBeforeCheckAssociatedSalesOrderLine(PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    var
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
    begin
        BETFNICDropShippingMgt.CheckIgnoreInvoiceSequence(PurchaseLine."Location Code", IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", "OnPostPurchLineOnBeforeInsertInvoiceLine", '', false, false)]
    local procedure OnPostPurchLineOnBeforeInsertInvoiceLine(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean; var PurchInvLine: Record "Purch. Inv. Line");
    var
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
    begin
        // [consignment] Check if purchase document is a consignment document and prevent manual posting.
        BETFNConsignmentMgt.PreventPostingConsignmentDocuments(PurchaseHeader, PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", "OnPostPurchLineOnBeforeInsertCrMemoLine", '', false, false)]
    local procedure OnPostPurchLineOnBeforeInsertCrMemoLine(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean; var PurchCrMemoLine: Record "Purch. Cr. Memo Line"; xPurchaseLine: Record "Purchase Line");
    var
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
    begin
        // [consignment] Check if purchase document is a consignment document and prevent manual posting.
        BETFNConsignmentMgt.PreventPostingConsignmentDocuments(PurchaseHeader, PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforePostCommitPurchaseDoc, '', false, false)]
    local procedure OnBeforePostCommitPurchaseDoc(var PurchaseHeader: Record "Purchase Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; PreviewMode: Boolean; ModifyHeader: Boolean; var CommitIsSupressed: Boolean; var TempPurchLineGlobal: Record "Purchase Line" temporary)
    var
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        if not PreviewMode then
            BETFNSalesPostingFunctions.SuppressCommit(CommitIsSupressed);
    end;
}

