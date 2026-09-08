/// <summary>
/// Codeunit contains event subscribers for codeunit 90.
/// Modules: [cronus-object-functions] [edi] [component-providing] [commission] [consignment] [intercompany]
/// </summary>
codeunit 5407796 "BET FN C90PurchPostEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforePostPurchaseDoc, '', false, false)]
    local procedure PurchPost_OnBeforePostPurchaseDoc(var PurchaseHeader: Record "Purchase Header")
    var
        BETFNICDSSalesMgt: Codeunit "BET FN ICDS Sales Mgt.";
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // [fn-core] Show error if cronus posting codeunit is used without commit.
        // does not work, since BE-Fashion does not suppress the commit in all cases where it would be necessary. 
        //PurchPostFunctions_LC.ShowNoSuppressCommitError(CommitIsSupressed);

        // [cronus-object-functions] Pflichtfeldprüfung Reklamationsgrund für Einkaufsreklamation, Einkaufsgutschrift.
        PurchPostFunctions_LC.CheckReturnReason_FN(PurchaseHeader);

        // [cronus-object-functions] Prüfen ob alle Artikelzeilen zu einer Lieferung/Rücklieferung gehören.
        PurchPostFunctions_LC.CheckPurchaseInvoiceOrCRMemoItemWithoutShipment_FN(PurchaseHeader);

        // [ic-drop-shipping]
        BETFNICDSSalesMgt.PostSalesReturnBeforePurchaseReturn(PurchaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPostPurchaseDoc, '', false, false)]
    local procedure PurchPost_OnAfterPostPurchaseDoc(var PurchaseHeader: Record "Purchase Header"; PurchRcpHdrNo: Code[20]; RetShptHdrNo: Code[20]; PurchInvHdrNo: Code[20]; PurchCrMemoHdrNo: Code[20])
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
        PurchPostFunctions_LC.SetReceivedNotInvoicedOnPurchRcptHeader(PurchaseHeader."Last Receiving No.", PurchInvHdrNo);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPurchInvHeaderInsert, '', false, false)]
    local procedure PurchPost_OnAfterPurchInvHeaderInsert(var PurchInvHeader: Record "Purch. Inv. Header"; var PurchHeader: Record "Purchase Header")
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // [commission] Provisionsabrechnung.
        CommissionMgt_LC.SetPurchaseCommissionHeaderPosted(PurchInvHeader, PurchHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPurchInvLineInsert, '', false, false)]
    local procedure PurchPost_OnAfterPurchInvLineInsert(var PurchInvLine: Record "Purch. Inv. Line"; PurchInvHeader: Record "Purch. Inv. Header"; PurchLine: Record "Purchase Line"; PurchHeader: Record "Purchase Header")
    var
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
        BETFNConsignmentCleanup: Codeunit "BET FN Consignment Cleanup";
    begin
        // [commission] Provisionsabrechnung.
        BETFNCommissionMgt.CreateCommissionEntryPurchaseInv(PurchInvLine, PurchInvHeader, PurchLine);

        BETFNConsignmentCleanup.HandlePurchasePost(PurchHeader, PurchLine, PurchInvLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPurchCrMemoLineInsert, '', false, false)]
    local procedure PurchPost_OnAfterPurchCrMemoLineInsert(var PurchCrMemoLine: Record "Purch. Cr. Memo Line"; var PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr."; var PurchLine: Record "Purchase Line"; var PurchaseHeader: Record "Purchase Header")
    var
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
        BETFNConsignmentCleanup: Codeunit "BET FN Consignment Cleanup";
    begin
        // [commission] Provisionsabrechnung.
        BETFNCommissionMgt.CreateCommissionEntryPurchaseCrMemo(PurchCrMemoLine, PurchCrMemoHdr, PurchLine);

        BETFNConsignmentCleanup.HandlePurchasePost(PurchaseHeader, PurchLine, PurchCrMemoLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterFinalizePosting, '', false, false)]
    local procedure PurchPost_OnAfterFinalizePosting(var PurchHeader: Record "Purchase Header"; var ReturnShptHeader: Record "Return Shipment Header")
    var
        PurchPostICPostingFunct_LC: Codeunit "BET FN Purch Post IC Post Func";
    begin
        // [intercompany] IC Rücksendung für Einkaufsreklamation erstellen.
        PurchPostICPostingFunct_LC.CreateICReturnShipmentForReturnOrder(PurchHeader, ReturnShptHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforePurchRcptHeaderInsert, '', false, false)]
    local procedure PurchPost_OnBeforePurchRcptHeaderInsert(var PurchRcptHeader: Record "Purch. Rcpt. Header"; var PurchaseHeader: Record "Purchase Header")
    var
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // [cronus-object-functions]Fill fashion fields inInsertReceiptHeader().
        PurchPostFunctions_LC.FillFNFieldsInInsertReceiptHeader(PurchRcptHeader, PurchaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforeReturnShptLineInsert, '', false, false)]
    local procedure PurchPost_OnBeforeReturnShptLineInsert(var ReturnShptLine: Record "Return Shipment Line"; var ReturnShptHeader: Record "Return Shipment Header")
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
    local procedure PurchPost_OnBeforeReturnShptHeaderInsert(var ReturnShptHeader: Record "Return Shipment Header"; var PurchHeader: Record "Purchase Header")
    var
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // [cronus-object-functions] FN Felder füllen in Return Shipment Header InsertReturnShipmentHeader().
        PurchPostFunctions_LC.FillFNFieldsInInsertReturnShipmentHeader(ReturnShptHeader, PurchHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforePurchRcptLineInsert, '', false, false)]
    local procedure PurchPost_OnBeforePurchRcptLineInsert(var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchRcptHeader: Record "Purch. Rcpt. Header"; var PurchLine: Record "Purchase Line"; PostedWhseRcptLine: Record "Posted Whse. Receipt Line")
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
    local procedure PurchPost_OnBeforePostLines(var PurchLine: Record "Purchase Line"; PurchHeader: Record "Purchase Header")
    var
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // [cronus-object-functions] Zeilen ohne "Menge akt. Lieferung" ausschließen.
        PurchPostFunctions_LC.FilterEmptyPurchaseLines(PurchLine, PurchHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterCheckPurchDoc, '', false, false)]
    local procedure PurchPost_OnAfterCheckPurchDoc(var PurchHeader: Record "Purchase Header")
    var
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // [cronus-object-functions] Prüfung Einkaufsart bei Einkaufsrechnungen.
        PurchPostFunctions_LC.CheckPurchaseType(PurchHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforePurchInvLineInsert, '', false, false)]
    local procedure PurchPost_OnBeforePurchInvLineInsert(var PurchInvLine: Record "Purch. Inv. Line")
    var
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // [edi] Update EDI export entries when posting the purchase invoice.
        PurchPostFunctions_LC.UpdateEDIExportEntryForInvoice(PurchInvLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforePurchCrMemoLineInsert, '', false, false)]
    local procedure PurchPost_OnBeforePurchCrMemoLineInsert(var PurchCrMemoLine: Record "Purch. Cr. Memo Line"; var PurchLine: Record "Purchase Line")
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
    local procedure PurchPost_OnAfterInitAssocItemJnlLine(var ItemJournalLine: Record "Item Journal Line"; SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; PurchaseHeader: Record "Purchase Header")
    var
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // [cronus-object-functions] FN Felder füllen in Assoc. Item Jnl Line (Direktlieferung/Drop Shipment).
        PurchPostFunctions_LC.FillFNFieldsInInitAssocItemJnlLine(ItemJournalLine, SalesHeader, SalesLine, PurchaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforePurchLineDeleteAll, '', false, false)]
    local procedure PurchPost_OnBeforePurchLineDeleteAll(var PurchaseLine: Record "Purchase Line")
    var
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // [cronus-object-functions] Löschen der (Drop Shipment) Verknüpfung zur Sales Line.
        PurchPostFunctions_LC.DeleteDropShipmentLinksOnAssocSalesLine(PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforeSalesShptHeaderInsert, '', false, false)]
    local procedure PurchPost_OnBeforeSalesShptHeaderInsert(var SalesShptHeader: Record "Sales Shipment Header"; SalesOrderHeader: Record "Sales Header")
    var
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // [cronus-object-functions] FN Felder füllen in Sales Shipment Header InsertSalesShptHeader().
        PurchPostFunctions_LC.FillFNFieldsInInsertSalesShptHeader(SalesShptHeader, SalesOrderHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforeSalesShptLineInsert, '', false, false)]
    local procedure PurchPost_OnBeforeSalesShptLineInsert(var SalesShptLine: Record "Sales Shipment Line"; SalesShptHeader: Record "Sales Shipment Header"; SalesLine: Record "Sales Line")
    var
        PurchPostFunctions_LC: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // [cronus-object-functions] FN Felder füllen in Sales Shipment Line InsertSalesShptLine().
        PurchPostFunctions_LC.FillFNFieldsInsertSalesShptLine(SalesShptLine, SalesShptHeader, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforeSendICDocument, '', false, false)]
    local procedure PurchPost_OnBeforeSendICDocument(var PurchHeader: Record "Purchase Header"; var ModifyHeader: Boolean; var IsHandled: Boolean)
    var
        PurchPostICPostingFunct_LC: Codeunit "BET FN Purch Post IC Post Func";
    begin
        // [intercompany] Cronus-Standard deaktivieren.
        PurchPostICPostingFunct_LC.DeactivateSendICDocument(PurchHeader, ModifyHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforeUpdateHandledICInboxTransaction, '', false, false)]
    local procedure PurchPost_OnBeforeUpdateHandledICInboxTransaction(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    var
        PurchPostICPostingFunct_LC: Codeunit "BET FN Purch Post IC Post Func";
    begin
        // [intercompany] Cronus-Standard deaktivieren.
        PurchPostICPostingFunct_LC.DeactivateUpdateHandledICInboxTransaction(PurchaseHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnCheckAndUpdateOnBeforeCalcInvDiscount, '', false, false)]
    local procedure PurchPost_OnCheckAndUpdateOnBeforeCalcInvDiscount(var PurchaseHeader: Record "Purchase Header"; WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    var
        PurchPostICPostingFunct_LC: Codeunit "BET FN Purch Post IC Post Func";
    begin
        // [intercompany] IC Prüfungen vor Buchung.
        PurchPostICPostingFunct_LC.CheckICPartnerCode(PurchaseHeader, WarehouseReceiptHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterDeleteAfterPosting, '', false, false)]
    local procedure PurchPost_OnAfterDeleteAfterPosting(PurchHeader: Record "Purchase Header")
    var
        BETFNPullBackMgt: Codeunit "BET FN Pull Back Mgt.";
    begin
        // [scancheck] [pmde] Finish Scan Check if Transfer Header was created from a Pull Back Scan Request
        BETFNPullBackMgt.FinishReturnScan(PurchHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPurchRcptLineInsert, '', false, false)]
    local procedure PurchPost_OnAfterPurchRcptLineInsert(PurchaseLine: Record "Purchase Line"; var PurchRcptLine: Record "Purch. Rcpt. Line")
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
        ItemLedgerDocumentType: Enum "Item Ledger Document Type";
    begin
        // [consignment] fill item ledger entry on EDI Export Entry
        if PurchRcptLine."BET FN Retail Consignment Type" = PurchRcptLine."BET FN Retail Consignment Type"::" " then
            exit;
        if PurchaseLine.IsInventoriableItem() then
            if PurchaseLine."Quantity (Base)" <> 0 then
                BETFNConsignmentMgt.PurchDiffOrderEntryNoOnBETFNEDIExportEntry(ItemLedgerEntry, ItemLedgerDocumentType::"Purchase Receipt", PurchRcptLine."Document No.", PurchRcptLine."Line No.", PurchRcptLine.Quantity);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterReturnShptLineInsert, '', false, false)]
    local procedure PurchPost_OnAfterReturnShptLineInsert(var ReturnShptLine: Record "Return Shipment Line"; PurchLine: Record "Purchase Line")
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
        ItemLedgerDocumentType: Enum "Item Ledger Document Type";
    begin
        // [consignment] fill item ledger entry on EDI Export Entry
        if PurchLine.IsInventoriableItem() then
            if PurchLine."Quantity (Base)" <> 0 then
                BETFNConsignmentMgt.PurchDiffOrderEntryNoOnBETFNEDIExportEntry(ItemLedgerEntry, ItemLedgerDocumentType::"Purchase Return Shipment", ReturnShptLine."Document No.", ReturnShptLine."Line No.", ReturnShptLine.Quantity);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", "OnPostPurchLineOnBeforeInsertInvoiceLine", '', false, false)]
    local procedure PurchPost_OnPostPurchLineOnBeforeInsertInvoiceLine(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line")
    var
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
    begin
        // [consignment] Check if purchase document is a consignment document and prevent manual posting.
        BETFNConsignmentMgt.PreventPostingConsignmentDocuments(PurchaseHeader, PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", "OnPostPurchLineOnBeforeInsertCrMemoLine", '', false, false)]
    local procedure PurchPost_OnPostPurchLineOnBeforeInsertCrMemoLine(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line")
    var
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
    begin
        // [consignment] Check if purchase document is a consignment document and prevent manual posting.
        BETFNConsignmentMgt.PreventPostingConsignmentDocuments(PurchaseHeader, PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforePostCommitPurchaseDoc, '', false, false)]
    local procedure PurchPost_OnBeforePostCommitPurchaseDoc(PreviewMode: Boolean; var CommitIsSupressed: Boolean)
    var
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        if not PreviewMode then
            BETFNSalesPostingFunctions.SuppressCommit(CommitIsSupressed);
    end;
}

