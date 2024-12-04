/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079444 "BET FN Purchase Posting Funcs"
{


    /// <summary>
    /// Run Codeunit "Purch.-Post" without commits
    /// </summary>
    /// <param name="PurchaseHeader">record to be posted.</param>
    procedure CallPurchPostWithSupressedCommit(var PurchaseHeader: Record "Purchase Header")
    var
        PurchPost: Codeunit "Purch.-Post";
    begin
        // beterna CLI 13.05.19
        // Buchung CU 90 ohne COMMIT.
        // is done automatically by event subscriber of C90, no suppress commit here        
        PurchPost.Run(PurchaseHeader);
    end;

    /// <summary>
    /// SetSupressCommitPurchPost.
    /// </summary>
    /// <param name="PurchPost">VAR Codeunit "Purch.-Post".</param>
    [Obsolete('This is now done automatically by an event subscriber of C90. Procedure will be removed.', '24.5')]
    procedure SetSupressCommitPurchPost(var PurchPost: Codeunit "Purch.-Post")
    begin
        PurchPost.SetSuppressCommit(true);
    end;

    /// <summary>
    /// FilterEmptyPurchaseLines.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    procedure FilterEmptyPurchaseLines(var PurchaseLine_PT: Record "Purchase Line"; PurchaseHeader_PT: Record "Purchase Header")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 06.05.2019
        // ausgelagert aus COD90
        // TODO DAN: Macht die Abfrage tatsächlich Sinn oder lässt sich das an anderer Stelle besser lösen?
        //          Sobald eine Textzeile da ist, wird der Filter ohnehin nicht beachtet
        FashionSetup_LT.Get();
        if (PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Order)
          and PurchaseHeader_PT.Receive and (not PurchaseHeader_PT.Ship) and (not PurchaseHeader_PT.Invoice)
          and FashionSetup_LT."Filter empty lines (Purchase)"
          and (not TextLinesExisting_FN(PurchaseHeader_PT))
        then
            PurchaseLine_PT.SetFilter("Qty. to Receive", '<>%1', 0);
    end;

    /// <summary>
    /// TextLinesExisting_FN.
    /// </summary>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure TextLinesExisting_FN(PurchaseHeader_PT: Record "Purchase Header"): Boolean
    var
        PurchaseLine_LT: Record "Purchase Line";
    begin
        // beterna SKe 06.05.2019
        // ausgelagert aus COD90
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::" ");
        exit(not PurchaseLine_LT.IsEmpty());
    end;

    /// <summary>
    /// CheckPurchaseType.
    /// </summary>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    procedure CheckPurchaseType(PurchaseHeader_PT: Record "Purchase Header")
    begin
        // beterna SKe 06.05.2019
        // Prüfung Einkaufsart
        if PurchaseHeader_PT.Invoice then
            if PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Order then
                PurchaseHeader_PT.TestField("BET FN Purchase Type", PurchaseHeader_PT."BET FN Purchase Type"::Default);
    end;

    /// <summary>
    /// ArchivePurchaseDocumentOnDelete.
    /// </summary>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    /// <param name="SkipDelete_P">Boolean.</param>
    procedure ArchivePurchaseDocumentOnDelete(PurchaseHeader_PT: Record "Purchase Header"; var SkipDelete_P: Boolean)
    var
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        PurchSetup_LT: Record "Purchases & Payables Setup";
        ArchiveManagement_LC: Codeunit ArchiveManagement;
    begin
        // beterna SKe 06.05.2019
        PurchSetup_LT.Get();
        if (PurchSetup_LT."Archive Orders") or (PurchSetup_LT."Archive Return Orders") and
          (PurchaseHeader_PT."Document Type" in [PurchaseHeader_PT."Document Type"::Order, PurchaseHeader_PT."Document Type"::"Return Order"])
        // BEDAV THK 26.03.14
        then
            ArchiveManagement_LC.StorePurchDocument(PurchaseHeader_PT, false);

        if (PurchaseHeader_PT."Document Type" in [PurchaseHeader_PT."Document Type"::Invoice, PurchaseHeader_PT."Document Type"::"Credit Memo"]) and
          (PurchaseHeader_PT."BET FN Source Type" in [Database::"BET FN IN INVOIC Header"]) and
          (PurchaseHeader_PT."BET FN Source No" <> '')
        then begin
            ININVOICHeader_LT.LockTable();
            if ININVOICHeader_LT.Get(PurchaseHeader_PT."BET FN Source No") then begin
                ININVOICHeader_LT."Posted Document No." := PurchaseHeader_PT."Last Posting No.";
                ININVOICHeader_LT.Modify();

                ININVOICHeader_LT.Delete(true);
                // BEDAV CZ 09.03.16
            end;
        end;

    end;

    /// <summary>
    /// CreateAndPostCrMemo_FN.
    /// </summary>
    /// <param name="PurchInvHeaderNo_P">Code[20].</param>
    procedure CreateAndPostCrMemo_FN(PurchInvHeaderNo_P: Code[20])
    var
        GLAccount_LT: Record "G/L Account";
        PurchInvHeader_LT: Record "Purch. Inv. Header";
        PurchInvLine_LT: Record "Purch. Inv. Line";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        NextLineNo_L: Integer;
    begin
        // beterna SKe 07.05.2019
        // Einkaufsgutschrift bei Buchung einer Einkaufsrechnung errichten, falls "Errichte Gutschrift" am Sachkonto definiert ist
        if PurchInvHeaderNo_P <> '' then
            PurchInvHeader_LT.Get(PurchInvHeaderNo_P)
        else
            exit;

        NextLineNo_L := 10000;

        PurchInvLine_LT.Reset();
        PurchInvLine_LT.SetRange("Document No.", PurchInvHeader_LT."No.");
        PurchInvLine_LT.SetRange(Type, PurchInvLine_LT.Type::"G/L Account");
        PurchInvLine_LT.SetFilter(Quantity, '>%1', 0);
        if PurchInvLine_LT.FindSet() then
            repeat
                GLAccount_LT.Get(PurchInvLine_LT."No.");
                if GLAccount_LT."BET FN Create Credit Memo" then begin
                    // Einkaufsgutschrift Kopf
                    if PurchaseHeader_LT."No." = '' then begin
                        PurchaseHeader_LT.Init();
                        PurchaseHeader_LT."Document Type" := PurchaseHeader_LT."Document Type"::"Credit Memo";
                        PurchaseHeader_LT."No." := '';
                        PurchaseHeader_LT.Insert(true);

                        PurchaseHeader_LT.Validate("Buy-from Vendor No.", PurchInvHeader_LT."Buy-from Vendor No.");
                        PurchaseHeader_LT."Vendor Cr. Memo No." := CopyStr('K-' + PurchInvHeader_LT."Vendor Invoice No.", 1, MaxStrLen(PurchaseHeader_LT."Vendor Cr. Memo No."));
                        PurchaseHeader_LT."BET FN Source Type" := Database::"Purch. Inv. Header";
                        PurchaseHeader_LT."BET FN Source Subtype" := 0;
                        PurchaseHeader_LT."BET FN Source No" := PurchInvHeader_LT."No.";
                        PurchaseHeader_LT.Modify();
                    end;

                    // Einkaufsgutschrift Zeilen
                    PurchaseLine_LT.Init();
                    PurchaseLine_LT."Document Type" := PurchaseHeader_LT."Document Type";
                    PurchaseLine_LT."Document No." := PurchaseHeader_LT."No.";
                    PurchaseLine_LT."Line No." := NextLineNo_L;
                    NextLineNo_L := NextLineNo_L + 10000;

                    PurchaseLine_LT.Validate(Type, PurchInvLine_LT.Type);
                    PurchaseLine_LT.Validate("No.", PurchInvLine_LT."No.");
                    PurchaseLine_LT.Validate(Quantity, PurchInvLine_LT.Quantity);
                    PurchaseLine_LT.Validate("Direct Unit Cost", PurchInvLine_LT."Direct Unit Cost");
                    PurchaseLine_LT."BET FN Source Type" := Database::"Purch. Inv. Line";
                    PurchaseLine_LT."BET FN Source Subtype" := 0;
                    PurchaseLine_LT."BET FN Source No" := PurchInvLine_LT."Document No.";
                    PurchaseLine_LT."BET FN Source Line No" := PurchInvLine_LT."Line No.";
                    PurchaseLine_LT.Insert(true);
                end;
            until PurchInvLine_LT.Next() = 0;

        // PurchPost_LC.SetSuppressCommit(true);
        // PurchPostPrint_LC.Run(PurchaseHeader_LT);
    end;

    /// <summary>
    /// UpdateReceivedNotInvoicedOnPurchRcptHeader.
    /// </summary>
    /// <param name="PurchRcptLine_PT">Record "Purch. Rcpt. Line".</param>
    procedure UpdateReceivedNotInvoicedOnPurchRcptHeader(PurchRcptLine_PT: Record "Purch. Rcpt. Line")
    var
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
    begin
        // beterna SKe 07.05.2019
        // Setzt "Received Not Invoiced" bei Insert/Faktura der Einkaufslieferzeile
        // Ersetzt das Konzept über temp. Tabelle "PurchRcptHeaderTemp_GTT" Fkt. ModifyPurchRcptHeaders_FN() in CU 90
        if PurchRcptLine_PT."Qty. Rcd. Not Invoiced" > 0 then begin // Zeile nicht vollständig geliefert & fakturiert
            PurchRcptHeader_LT.Get(PurchRcptLine_PT."Document No.");
            if not PurchRcptHeader_LT."BET FN Received Not Invoiced" then begin
                PurchRcptHeader_LT."BET FN Received Not Invoiced" := true;
                PurchRcptHeader_LT.Modify();
            end;
        end;
    end;

    /// <summary>
    /// FillFNFieldsInInsertReceiptHeader.
    /// </summary>
    /// <param name="PurchRcptHeader_PT">VAR Record "Purch. Rcpt. Header".</param>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    procedure FillFNFieldsInInsertReceiptHeader(var PurchRcptHeader_PT: Record "Purch. Rcpt. Header"; PurchaseHeader_PT: Record "Purchase Header")
    begin
        // beterna SKe 07.05.2019
        //Fill fashion fields inInsertReceiptHeader().
        PurchRcptHeader_PT."BET FN Vendor Invoice No" := PurchaseHeader_PT."Vendor Invoice No.";
        PurchRcptHeader_PT."BET FN Received Not Invoiced" := true;
    end;

    /// <summary>
    /// SetReceivedtNotInvoicedOnPurchRcptHeader.
    /// </summary>
    /// <param name="PurchInvHeaderNo_P">Code[20].</param>
    procedure SetReceivedtNotInvoicedOnPurchRcptHeader(PurchInvHeaderNo_P: Code[20])
    var
        PurchInvHeader_LT: Record "Purch. Inv. Header";
        PurchInvLine_LT: Record "Purch. Inv. Line";
        TempPurchRcptHeaderBuffer_LTT: Record "Purch. Rcpt. Header" temporary;
    begin
        // beterna SKe 07.05.2019
        // "Received Not Invoiced" auf Einkaufslieferung setzen
        if PurchInvHeaderNo_P <> '' then
            PurchInvHeader_LT.Get(PurchInvHeaderNo_P)
        else
            exit;

        PurchInvLine_LT.Reset();
        PurchInvLine_LT.SetRange("Document No.", PurchInvHeader_LT."No.");
        PurchInvLine_LT.SetFilter("BET FN Receipt No FN", '<>%1', '');
        if PurchInvLine_LT.FindSet() then begin
            repeat
                if not TempPurchRcptHeaderBuffer_LTT.Get(PurchInvLine_LT."BET FN Receipt No FN") then begin
                    TempPurchRcptHeaderBuffer_LTT.Init();
                    TempPurchRcptHeaderBuffer_LTT."No." := PurchInvLine_LT."BET FN Receipt No FN";
                    TempPurchRcptHeaderBuffer_LTT.Insert();
                end;
            until PurchInvLine_LT.Next() = 0;
            ModifyPurchRcptHeaders_FN(TempPurchRcptHeaderBuffer_LTT);
        end;
    end;

    local procedure ModifyPurchRcptHeaders_FN(var PurchRcptHeader_PTT: Record "Purch. Rcpt. Header" temporary)
    var
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
    begin
        // beterna SKe 07.05.2019
        // "Received Not Invoiced" auf Einkaufslieferung setzen
        PurchRcptHeader_PTT.Reset();
        if PurchRcptHeader_PTT.FindSet() then
            repeat
                PurchRcptLine_LT.Reset();
                PurchRcptLine_LT.SetRange("Document No.", PurchRcptHeader_PTT."No.");
                PurchRcptLine_LT.SetFilter("Qty. Rcd. Not Invoiced", '<>%1', 0);

                if PurchRcptLine_LT.IsEmpty() then begin
                    PurchRcptHeader_LT.Get(PurchRcptHeader_PTT."No.");
                    if PurchRcptHeader_LT."BET FN Received Not Invoiced" then begin
                        PurchRcptHeader_LT.LockTable();
                        PurchRcptHeader_LT."BET FN Received Not Invoiced" := false;
                        PurchRcptHeader_LT.Modify();
                    end;
                end;
            until PurchRcptHeader_PTT.Next() = 0;
    end;

    /// <summary>
    /// FillFNPurchInvLineFieldsInPostPurchLine.
    /// </summary>
    /// <param name="PurchInvLine_PT">VAR Record "Purch. Inv. Line".</param>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    procedure FillFNPurchInvLineFieldsInPostPurchLine(var PurchInvLine_PT: Record "Purch. Inv. Line"; var PurchaseLine_PT: Record "Purchase Line")
    var
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
    begin
        // beterna SKe 08.05.2019
        // FN Felder füllen in Purchase Inv Line
        if PurchaseLine_PT."Document Type" = PurchaseLine_PT."Document Type"::Order then begin
            PurchRcptLine_LT.Reset();
            PurchRcptLine_LT.SetCurrentKey("Order No.", "Order Line No.", "Posting Date");
            PurchRcptLine_LT.SetRange("Order No.", PurchaseLine_PT."Document No.");
            PurchRcptLine_LT.SetRange("Order Line No.", PurchaseLine_PT."Line No.");
            if PurchRcptLine_LT.FindLast() then begin
                PurchInvLine_PT."BET FN Receipt No FN" := PurchRcptLine_LT."Document No.";
                PurchInvLine_PT."BET FN Receipt Line No FN" := PurchRcptLine_LT."Line No.";
            end;
        end else
            if PurchRcptLine_LT.Get(PurchaseLine_PT."Receipt No.", PurchaseLine_PT."Receipt Line No.") then begin
                PurchInvLine_PT."BET FN Receipt No FN" := PurchRcptLine_LT."Document No.";
                PurchInvLine_PT."BET FN Receipt Line No FN" := PurchRcptLine_LT."Line No.";
            end;
    end;

    /// <summary>
    /// FillFNPurchCrMemoLineFieldsInPostPurchLine.
    /// </summary>
    /// <param name="PurchCrMemoLine_PT">VAR Record "Purch. Cr. Memo Line".</param>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    procedure FillFNPurchCrMemoLineFieldsInPostPurchLine(var PurchCrMemoLine_PT: Record "Purch. Cr. Memo Line"; var PurchaseLine_PT: Record "Purchase Line")
    var
        ReturnShptLine_LT: Record "Return Shipment Line";
    begin
        // beterna SKe 08.05.2019
        // FN Felder füllen in Purchase Cr. Memo Line
        if PurchaseLine_PT."Document Type" = PurchaseLine_PT."Document Type"::"Return Order" then begin
            ReturnShptLine_LT.Reset();
            ReturnShptLine_LT.SetCurrentKey("Return Order No.", "Return Order Line No.");
            ReturnShptLine_LT.SetRange("Return Order No.", PurchaseLine_PT."Document No.");
            ReturnShptLine_LT.SetRange("Return Order Line No.", PurchaseLine_PT."Line No.");
            if ReturnShptLine_LT.FindLast() then begin
                PurchCrMemoLine_PT."BET FN Return Shipment No FN" := ReturnShptLine_LT."Document No.";
                PurchCrMemoLine_PT."BET FN Return Shpt Ln No FN" := ReturnShptLine_LT."Line No.";
            end;
        end else
            if ReturnShptLine_LT.Get(PurchaseLine_PT."Return Shipment No.", PurchaseLine_PT."Return Shipment Line No.") then begin
                PurchCrMemoLine_PT."BET FN Return Shipment No FN" := ReturnShptLine_LT."Document No.";
                PurchCrMemoLine_PT."BET FN Return Shpt Ln No FN" := ReturnShptLine_LT."Line No.";
            end;
    end;

    /// <summary>
    /// Update EDI export entries when posting the purchase invoice.
    /// </summary>
    /// <param name="PurchInvLine_PT"></param>
    procedure UpdateEDIExportEntryForInvoice(var PurchInvLine_PT: Record "Purch. Inv. Line")
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
    begin
        // beterna SKe 08.05.2019
        if PurchInvLine_PT."BET FN Source Type" = Database::"BET FN EDI Export Entry" then begin
            EDIExportEntry_LT.LockTable();
            if EDIExportEntry_LT.Get(PurchInvLine_PT."BET FN Source Entry No") then begin
                EDIExportEntry_LT.Invoiced := true;
                // beterna CLI 12.05.2020 #1254...
                // EDIExportEntry_LT."Cost Amount (Actual)" := EDIExportEntry_LT.Quantity * PurchInvLine_PT."Line Amount";
                EDIExportEntry_LT."Cost Amount (Actual)" := PurchInvLine_PT."Line Amount";
                // ...beterna CLI 12.05.2020
                ConsignmentMgt_LC.UpdateCostAmountActual(EDIExportEntry_LT);
                EDIExportEntry_LT.Modify();
            end;
        end;
    end;

    /// <summary>
    /// FillFNFieldsInInitAssocItemJnlLine.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    procedure FillFNFieldsInInitAssocItemJnlLine(var ItemJournalLine_PT: Record "Item Journal Line"; SalesHeader_PT: Record "Sales Header"; SalesLine_PT: Record "Sales Line"; PurchaseHeader_PT: Record "Purchase Header")
    begin
        // beterna SKe 08.05.2019
        // FN Felder füllen in Assoc. Item Jnl Line (Direktlieferung/Drop Shipment)
        //"Product Group Code" := SalesOrderLine."Product Group Code";  // beterna CLI 09.12.2018
        ItemJournalLine_PT."Salespers./Purch. Code" := SalesHeader_PT."Salesperson Code";
        ItemJournalLine_PT."BET FN Item No 2" := SalesLine_PT."BET FN No 2";
        // WHS PSB
        // BEDAV USC 03.02.14: Direktlieferung Umlagerungsauftrag...
        if SalesHeader_PT."BET FN Transfer Customer" then begin
            SalesHeader_PT.TestField("BET FN Transfer Cust Loc Code");
            ItemJournalLine_PT."Order Type" := ItemJournalLine_PT."Order Type"::Transfer;
            ItemJournalLine_PT."Order No." := SalesHeader_PT."No.";
            ItemJournalLine_PT."Entry Type" := ItemJournalLine_PT."Entry Type"::Transfer;
            ItemJournalLine_PT."New Location Code" := SalesHeader_PT."BET FN Transfer Cust Loc Code";
            ItemJournalLine_PT."Invoiced Quantity" := ItemJournalLine_PT.Quantity;
            ItemJournalLine_PT."Invoiced Qty. (Base)" := ItemJournalLine_PT."Quantity (Base)";
            ItemJournalLine_PT."Unit Cost" := 0;
            ItemJournalLine_PT."Unit Amount" := 0;
            ItemJournalLine_PT.Amount := 0;
            ItemJournalLine_PT."Discount Amount" := 0;
            ItemJournalLine_PT."New Shortcut Dimension 1 Code" := ItemJournalLine_PT."Shortcut Dimension 1 Code";
            ItemJournalLine_PT."New Shortcut Dimension 2 Code" := ItemJournalLine_PT."Shortcut Dimension 2 Code";
            ItemJournalLine_PT."New Dimension Set ID" := ItemJournalLine_PT."Dimension Set ID";
        end;

    end;

    /// <summary>
    /// SetQtyInvoicedOnTransferCustomerSalesOrder.
    /// </summary>
    /// <param name="SalesOrderLine_PT">VAR Record "Sales Line".</param>
    /// <param name="TempDropShptPostBuffer_PT">Temporary VAR Record "Drop Shpt. Post. Buffer".</param>
    procedure SetQtyInvoicedOnTransferCustomerSalesOrder(var SalesOrderLine_PT: Record "Sales Line"; var TempDropShptPostBuffer_PT: Record "Drop Shpt. Post. Buffer" temporary)
    var
        SalesOrderHeader_LT: Record "Sales Header";
    begin
        // beterna SKe 08.05.2019
        // Drop Shipment/Direktlieferung für Umlagerungsdebitor
        SalesOrderHeader_LT.Get(SalesOrderLine_PT."Document Type", SalesOrderLine_PT."Document No.");
        if SalesOrderHeader_LT."BET FN Transfer Customer" then begin
            SalesOrderLine_PT."Quantity Invoiced" := SalesOrderLine_PT."Quantity Invoiced" + TempDropShptPostBuffer_PT.Quantity;
            SalesOrderLine_PT."Qty. Invoiced (Base)" := SalesOrderLine_PT."Qty. Invoiced (Base)" + TempDropShptPostBuffer_PT."Quantity (Base)";
        end;
    end;

    /// <summary>
    /// DeleteDropShipmentLinksOnAssocSalesLine.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    procedure DeleteDropShipmentLinksOnAssocSalesLine(var PurchaseLine_PT: Record "Purchase Line")
    var
        PurchaseLine_LT: Record "Purchase Line";
        SalesOrderLine_LT: Record "Sales Line";
    begin
        // beterna SKe 09.05.2019
        // Löschen der (Drop Shipment) Verknüpfung zur Sales Line
        PurchaseLine_LT.CopyFilters(PurchaseLine_PT);
        if PurchaseLine_LT.FindSet() then
            repeat
                if PurchaseLine_LT."Document Type" = PurchaseLine_LT."Document Type"::Order then
                    if PurchaseLine_LT."Sales Order Line No." <> 0 then begin // Drop Shipment
                        SalesOrderLine_LT.LockTable();
                        SalesOrderLine_LT.Get(SalesOrderLine_LT."Document Type"::Order,
                                            PurchaseLine_LT."Sales Order No.",
                                            PurchaseLine_LT."Sales Order Line No.");
                        SalesOrderLine_LT."Purchase Order No." := '';
                        SalesOrderLine_LT."Purch. Order Line No." := 0;
                        SalesOrderLine_LT."Drop Shipment" := false;
                        SalesOrderLine_LT.Modify();
                    end else
                        if PurchaseLine_LT."Special Order Sales Line No." <> 0 then begin
                            SalesOrderLine_LT.LockTable();
                            SalesOrderLine_LT.Get(SalesOrderLine_LT."Document Type"::Order,
                                               PurchaseLine_LT."Special Order Sales No.",
                                               PurchaseLine_LT."Special Order Sales Line No.");
                            SalesOrderLine_LT."Special Order Purchase No." := '';
                            SalesOrderLine_LT."Special Order Purch. Line No." := 0;
                            SalesOrderLine_LT."Special Order" := false;
                            SalesOrderLine_LT.Modify();
                        end;
            until PurchaseLine_LT.Next() = 0;
    end;

    /// <summary>
    /// FillFNFieldsInInsertReceiptLine.
    /// </summary>
    /// <param name="PurchRcptLine_PT">VAR Record "Purch. Rcpt. Line".</param>
    /// <param name="PurchRcptHeader">VAR Record "Purch. Rcpt. Header".</param>
    /// <param name="PurchLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="PostedWhseRcptLine">Record "Posted Whse. Receipt Line".</param>
    procedure FillFNFieldsInInsertReceiptLine(var PurchRcptLine_PT: Record "Purch. Rcpt. Line"; var PurchRcptHeader: Record "Purch. Rcpt. Header"; var PurchLine_PT: Record "Purchase Line"; PostedWhseRcptLine: Record "Posted Whse. Receipt Line")
    var
        PurchaseLine_LT: Record "Purchase Line";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        // beterna SKe 09.05.2019
        // FN Felder füllen in Purchase Receipt Line (InsertReceiptLine)
        PurchRcptLine_PT."BET FN Warehouse Receipt No" := PostedWhseRcptLine."Whse. Receipt No.";
        PurchRcptLine_PT."BET FN Currency Code Normal" := PurchRcptHeader."Currency Code";

        if not BETFNFeatureKeyMgt.IsCronusOverReceiptHandlingEnabled() then begin
#pragma warning disable AL0432
            PurchRcptLine_PT."BET FN Quantity Overshipped" := PurchLine_PT."BET FN Quantity To Overship";
            PurchRcptLine_PT."BET FN Quantity To Overship" := 0;
#pragma warning restore AL0432
        end;

        PurchRcptLine_PT."BET FN Vendor Shipment No" := PurchRcptHeader."Vendor Shipment No.";
        PurchRcptLine_PT."BET FN Posted Whse Rcpt No" := PostedWhseRcptLine."No.";
        PurchRcptLine_PT."BET FN Posted Whse Rcpt Ln No" := PostedWhseRcptLine."Line No.";

        // FN IC
        if not PurchRcptHeader."BET FN IC Drop Shipping" then begin
            PurchRcptLine_PT."BET FN Shipment No" := PostedWhseRcptLine."BET FN Shipment No";
            PurchRcptLine_PT."BET FN Shipment Line No" := PostedWhseRcptLine."BET FN Shipment Line No";
        end;

        PurchRcptLine_PT."BET FN Amount LCY" := CalcAmountLCYPurchReceiptLine_FN(PurchLine_PT, PurchRcptLine_PT);

        // Da in CU 90 der Amount angepasst wird, wird die ursprüngliche Purchase Line verwendet. Ersetzt ehemalige PurchaseLine_GTT-Programmierung.
        PurchaseLine_LT.Get(PurchLine_PT."Document Type", PurchLine_PT."Document No.", PurchLine_PT."Line No.");
        PurchRcptLine_PT."BET FN Amount" := CalcAmountPurchReceiptLine_FN(PurchaseLine_LT, PurchRcptLine_PT);
    end;

    /// <summary>
    /// CalcAmountLCYPurchReceiptLine_FN.
    /// </summary>
    /// <param name="PurchaseLine_PT">Record "Purchase Line".</param>
    /// <param name="PurchRcptLine_PT">Record "Purch. Rcpt. Line".</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure CalcAmountLCYPurchReceiptLine_FN(PurchaseLine_PT: Record "Purchase Line"; PurchRcptLine_PT: Record "Purch. Rcpt. Line"): Decimal
    var
        UnitPriceLCY_L: Decimal;
    begin
        // Fashion BEDAV SF 22.02.16
        UnitPriceLCY_L := 0;
        if PurchaseLine_PT.Quantity <> 0 then
            UnitPriceLCY_L := PurchaseLine_PT."BET FN Amount LCY" / PurchaseLine_PT.Quantity;

        exit(Round(UnitPriceLCY_L * PurchRcptLine_PT.Quantity));
    end;

    /// <summary>
    /// CalcAmountPurchReceiptLine_FN.
    /// </summary>
    /// <param name="PurchaseLine_PT">Record "Purchase Line".</param>
    /// <param name="PurchRcptLine_PT">Record "Purch. Rcpt. Line".</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure CalcAmountPurchReceiptLine_FN(PurchaseLine_PT: Record "Purchase Line"; PurchRcptLine_PT: Record "Purch. Rcpt. Line"): Decimal
    var
        UnitPriceLCY_L: Decimal;
    begin
        // Fashion BEDAV SF 22.02.16
        UnitPriceLCY_L := 0;
        if PurchaseLine_PT.Quantity <> 0 then
            UnitPriceLCY_L := PurchaseLine_PT.Amount / PurchaseLine_PT.Quantity;

        exit(Round(UnitPriceLCY_L * PurchRcptLine_PT.Quantity));
    end;

    /// <summary>
    /// FillFNFieldsInInsertSalesShptHeader.
    /// </summary>
    /// <param name="SalesShptHeader_PT">VAR Record "Sales Shipment Header".</param>
    /// <param name="SalesOrderHeader_PT">Record "Sales Header".</param>
    procedure FillFNFieldsInInsertSalesShptHeader(var SalesShptHeader_PT: Record "Sales Shipment Header"; SalesOrderHeader_PT: Record "Sales Header")
    begin
        // beterna SKe 09.05.2019
        // FN Felder füllen in Sales Shipment Header InsertSalesShptHeader()
        SalesShptHeader_PT."BET FN Invoice Discount Calcu" := SalesOrderHeader_PT."Invoice Discount Calculation";
        SalesShptHeader_PT."BET FN Invoice Discount Value" := SalesOrderHeader_PT."Invoice Discount Value";
        SalesShptHeader_PT."BET FN Shipped Not Invoiced" := true;

    end;

    /// <summary>
    /// FillFNFieldsInsertSalesShptLine.
    /// </summary>
    /// <param name="SalesShptLine_PT">VAR Record "Sales Shipment Line".</param>
    /// <param name="SalesShptHeader_PT">Record "Sales Shipment Header".</param>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    procedure FillFNFieldsInsertSalesShptLine(var SalesShptLine_PT: Record "Sales Shipment Line"; SalesShptHeader_PT: Record "Sales Shipment Header"; SalesLine_PT: Record "Sales Line")
    var
        SalesPostFunctions_LC: Codeunit "BET FN Sales Posting Functions";
    begin
        // beterna SKe 09.05.2019
        // FN Felder füllen in Sales Shipment Line InsertSalesShptLine()
        if SalesShptLine_PT.Quantity <> 0 then
            SalesShptLine_PT."Item Charge Base Amount" := Round(SalesLine_PT."Line Amount" / SalesLine_PT.Quantity * SalesShptLine_PT.Quantity);
        SalesShptLine_PT."BET FN Currency Code Normal" := SalesShptHeader_PT."Currency Code";
        Clear(SalesPostFunctions_LC);
        SalesShptLine_PT."BET FN Amount LCY" := SalesPostFunctions_LC.CalcAmountLCYSalesShptLine_FN(SalesLine_PT, SalesShptLine_PT);

    end;

    /// <summary>
    /// FillFNFieldsInPostUpdateOrderLine.
    /// </summary>
    /// <param name="TempPurchaseLine_PTT">Temporary VAR Record "Purchase Line".</param>
    /// <param name="WhseShip_P">Boolean.</param>
    /// <param name="WhseReceive_P">Boolean.</param>
    /// <param name="PurchHeader_PT">Record "Purchase Header".</param>
    [Obsolete('#30848 Pending removal - field will be replaced with field Over-Receipt Quantity.')]
    procedure FillFNFieldsInPostUpdateOrderLine(var TempPurchaseLine_PTT: Record "Purchase Line" temporary; WhseShip_P: Boolean; WhseReceive_P: Boolean; PurchHeader_PT: Record "Purchase Header")
    begin
        // betera SKe 09.05.2019
        // FN Felder füllen in Purchase Line Update bei Buchung
        if PurchHeader_PT.Receive then begin
            TempPurchaseLine_PTT."BET FN Quantity Overshipped" += TempPurchaseLine_PTT."BET FN Quantity To Overship";
            TempPurchaseLine_PTT."BET FN Quantity To Overship" := 0;
        end;
    end;

    /// <summary>
    /// OvershipQtyCorrection_FN.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    [Obsolete('#30848 Pending removal - field will be replaced with field Over-Receipt Quantity.')]
    procedure OvershipQtyCorrection_FN(var PurchaseHeader_PT: Record "Purchase Header")
    var
        PurchaseLine_LT: Record "Purchase Line";
        PurchaseLineFlags_LC: Codeunit "BET FN Purchase Line Flags";
        ReleasePurchaseDocument_LC: Codeunit "Release Purchase Document";
        AtLeastOneLineCorrected_L: Boolean;
        IsHandled: Boolean;
        QtyToCorrect_L: Decimal;
        QtyToReceive_L: Decimal;
        SourceQty_L: Decimal;
    begin
        // beterna SKe 10.05.2019 - aus COD90
        // Überlieferte Menge aktualisieren
        if (PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Order) then begin
            IsHandled := false;

#pragma warning disable AA0248
#pragma warning disable AL0432
            OnBeforeOvershipQtyCorrection_FN(PurchaseHeader_PT, IsHandled);
#pragma warning restore AL0432
#pragma warning restore AA0248

            if IsHandled then
                exit;

            PurchaseLine_LT.Reset();
            PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
            PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
            PurchaseLine_LT.SetFilter("Outstanding Quantity", '<>%1', 0);
            PurchaseLine_LT.SetFilter("BET FN Quantity To Overship", '<>%1', 0);
            PurchaseLine_LT.SetFilter("Qty. to Receive", '<>%1', 0);
            if PurchaseLine_LT.FindSet(true) then begin
                repeat
                    Clear(ReleasePurchaseDocument_LC);
                    QtyToCorrect_L := PurchaseLine_LT."Outstanding Quantity" - PurchaseLine_LT."Qty. to Receive";
                    if QtyToCorrect_L <> 0 then begin
                        if PurchaseHeader_PT.Status = PurchaseHeader_PT.Status::Released then
                            ReleasePurchaseDocument_LC.Reopen(PurchaseHeader_PT);

                        SourceQty_L := PurchaseLine_LT.Quantity - PurchaseLine_LT."BET FN Quantity To Overship";
                        QtyToReceive_L := PurchaseLine_LT."Qty. to Receive";

                        // beterna CLI 09.08.19...
                        // PurchaseLine_LT.WareHouseAllowChangeQty_FN(true);
                        // PurchaseHeader_PT."Whse. Allow Change Qty." := true;
                        // PurchaseHeader_PT.Modify();
                        PurchaseLineFlags_LC.SetWhseAllowOvership(true);
                        // ...beterna CLI 09.08.19
                        PurchaseLineFlags_LC.SetSupressQuantityValidationCheck(true);
                        if Abs(PurchaseLine_LT.Quantity) - Abs(QtyToCorrect_L) <= Abs(SourceQty_L) then
                            PurchaseLine_LT.Validate(Quantity, SourceQty_L)
                        else
                            PurchaseLine_LT.Validate(Quantity, PurchaseLine_LT.Quantity - QtyToCorrect_L);

                        PurchaseLine_LT.Validate("Qty. to Receive", QtyToReceive_L);
                        PurchaseLine_LT."BET FN Quantity To Overship" := PurchaseLine_LT.Quantity - SourceQty_L;
                        PurchaseLine_LT.Modify();

                        PurchaseLineFlags_LC.SetWhseAllowOvership(false);
                        PurchaseLineFlags_LC.SetSupressQuantityValidationCheck(false);

                        AtLeastOneLineCorrected_L := true;
                    end;
                until PurchaseLine_LT.Next() = 0;
                if AtLeastOneLineCorrected_L then;
            end;
        end;
    end;

    /// <summary>
    /// CheckReturnReason_FN.
    /// </summary>
    /// <param name="PurchHeader_PT">Record "Purchase Header".</param>
    procedure CheckReturnReason_FN(PurchHeader_PT: Record "Purchase Header")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        PurchLine_LT: Record "Purchase Line";
        ItemLinesExistingWithoutReturnCodeErr: Label 'Item lines existing without return reason code.';
    begin
        // beterna SKe 10.05.2019 - aus COD90
        // Pflichtfeldprüfung Reklamationsgrund für Einkaufsreklamation, Einkaufsgutschrift
        if not (PurchHeader_PT."Document Type" in [PurchHeader_PT."Document Type"::"Return Order",
                                                   PurchHeader_PT."Document Type"::"Credit Memo"])
        then
            exit;

        FashionSetup_LT.Get();
        if not FashionSetup_LT."Check Purch Doc. Ret. Reason" then
            exit;

        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetFilter("No.", '<>%1', '');
        PurchLine_LT.SetFilter("Return Reason Code", '=%1', '');
        if not PurchLine_LT.IsEmpty() then
            Error(ItemLinesExistingWithoutReturnCodeErr);
    end;

    /// <summary>
    /// FillFNFieldsInInsertReturnShipmentHeader.
    /// </summary>
    /// <param name="ReturnShptHeader_PT">VAR Record "Return Shipment Header".</param>
    /// <param name="PurchHeader_PT">Record "Purchase Header".</param>
    procedure FillFNFieldsInInsertReturnShipmentHeader(var ReturnShptHeader_PT: Record "Return Shipment Header"; PurchHeader_PT: Record "Purchase Header")
    begin
        // beterna CLI 15.10.2018 - aus C90
        ReturnShptHeader_PT."BET FN Buying Frm IC Ptnr Code" := PurchHeader_PT."Buy-from IC Partner Code";
        ReturnShptHeader_PT."BET FN Vendor Shipment No" := PurchHeader_PT."Vendor Shipment No.";
        ReturnShptHeader_PT."BET FN Vendor Invoice No" := PurchHeader_PT."Vendor Invoice No.";
    end;

    /// <summary>
    /// CheckPurchaseInvoiceOrCRMemoItemWithoutShipment_FN.
    /// </summary>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    procedure CheckPurchaseInvoiceOrCRMemoItemWithoutShipment_FN(PurchaseHeader_PT: Record "Purchase Header")
    var
        Item_LT: Record Item;
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        ItemsWithoutShipmentNotAllowedErr: Label 'Document with items without a shipment is not allowed (Document %1, line %2) for location %3.', Comment = '%1 %2 %3';
        IsHandled: Boolean;
        SkipError: Boolean;
    begin
        // beterna CLI 17.10.2018...
        // Fashin BEDAV FL 23.02.16...
        // Rechnungen / Gutschriften dürfen nur Artikelzeilen haben bei denen eine Lieferung wurde
        if not (PurchaseHeader_PT."Document Type" in [PurchaseHeader_PT."Document Type"::Invoice, PurchaseHeader_PT."Document Type"::"Credit Memo"]) then
            exit;

        OnBeforeCheckPurchaseInvoiceOrCRMemoItemWithoutShipment_FN(PurchaseHeader_PT, IsHandled);
        if IsHandled then
            exit;

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetFilter("No.", '<>%1', '');
        PurchaseLine_LT.SetFilter("Variant Code", '<>%1', '');
        PurchaseLine_LT.SetRange("BET FN Is Innercompany Posting", false);  //Fashion BEDAV TJ 13.02.17 wenn Innercompanybuchung Prüfung nicht notewendig, da Rechnung und Gutschrift ohne Lieferung erzeugt werden
        case true of
            PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Invoice:
                PurchaseLine_LT.SetRange("Receipt No.", '');
            PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::"Credit Memo":
                PurchaseLine_LT.SetRange("Return Shipment No.", '');
        end;
        if not PurchaseLine_LT.IsEmpty() then begin
            PurchaseLine_LT.FindSet(false);
            repeat
                // Fashion BEDAV DAN 17.10.16 Beachten Service Artikel
                Item_LT.Get(PurchaseLine_LT."No.");
                if Item_LT.Type = Item_LT.Type::Inventory then begin
                    // ..Fashion BEDAV DAN 17.10.16
                    Location_LT.Get(PurchaseLine_LT."Location Code");
                    // Fashion BEDAV DAN 17.10.16 Korrektur passende Felder
                    //    if ((PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Invoice) and (not Location_LT."Allow Sales Inv. with ItemShip")) OR
                    //     ((PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::"Credit Memo") and (not Location_LT."Allow Sales CrM. with ItemShip"))
                    if ((PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Invoice) and (not Location_LT."BET FN Allow PurchInv ItemShpt")) or
                     ((PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::"Credit Memo") and (not Location_LT."BET FN Allow PurchCrM ItemShpt"))
                    then begin
                        SkipError := false;
                        OnBeforeShowErrorItemsWithoutShipmentNotAllowed(PurchaseHeader_PT, PurchaseLine_LT, SkipError);
                        if not SkipError then
                            Error(ItemsWithoutShipmentNotAllowedErr, PurchaseLine_LT."Document No.", PurchaseLine_LT."Line No.", PurchaseLine_LT."Location Code");
                    end;
                end;                   // Fashion BEDAV DAN 17.10.16
            until PurchaseLine_LT.Next() = 0;
        end;
        // ...Fashion BEDAV FL 23.02.16
        // ...beterna CLI 17.10.2018
    end;

    /// <summary>
    /// FillFNFieldsInInsertReturnShipmentLine.
    /// </summary>
    /// <param name="ReturnShptLine_PT">VAR Record "Return Shipment Line".</param>
    /// <param name="ReturnShptHeader_PT">Record "Return Shipment Header".</param>
    procedure FillFNFieldsInInsertReturnShipmentLine(var ReturnShptLine_PT: Record "Return Shipment Line"; ReturnShptHeader_PT: Record "Return Shipment Header")
    begin
        ReturnShptLine_PT."BET FN Currency Code Normal" := ReturnShptHeader_PT."Currency Code";  // beterna USC 02.02.2018
    end;

    /// <summary>
    /// ShowNoSuppressCommitError.
    /// </summary>
    /// <param name="SuppressCommit">Boolean.</param>
    procedure ShowNoSuppressCommitError(SuppressCommit: Boolean)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        NoSuppressCommitErr: Label 'The purchase posting codeunit must be called with SuppressCommit set to true.';
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Suppress Commit" then
            exit;
        // [fn-core] Show error if cronus posting codeunit is used without suppress commit.
        if not SuppressCommit then
            Error(NoSuppressCommitErr);
    end;

    [Obsolete('will be replaced by Cronus Over-Receipt module', '24.1')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeOvershipQtyCorrection_FN(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckPurchaseInvoiceOrCRMemoItemWithoutShipment_FN(PurchaseHeader_PT: Record "Purchase Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeShowErrorItemsWithoutShipmentNotAllowed(PurchaseHeader_PT: Record "Purchase Header"; PurchaseLine_LT: Record "Purchase Line"; var SkipError: Boolean)
    begin
    end;
}

