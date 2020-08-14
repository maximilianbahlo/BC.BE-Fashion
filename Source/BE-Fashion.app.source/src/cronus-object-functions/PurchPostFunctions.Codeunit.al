codeunit 5079444 "Purch-Post Functions"
{
    // beterna SKe 06.05.2019 - erstellt.
    // beterna CLI 09.08.2019 - setzen Whse. Allow Change Qty. in EK-Kopf

    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure FilterEmptyPurchaseLines(var PurchaseLine_PT: Record "Purchase Line"; PurchaseHeader_PT: Record "Purchase Header")
    var
        FashionSetup_LT: Record "Fashion Setup";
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

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
    procedure CheckPurchaseType(PurchaseHeader_PT: Record "Purchase Header")
    begin
        // beterna SKe 06.05.2019
        // Prüfung Einkaufsart
        if PurchaseHeader_PT.Invoice then
            if PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Order then
                PurchaseHeader_PT.TestField("Purchase Type", PurchaseHeader_PT."Purchase Type"::Default);
    end;

    [Scope('OnPrem')]
    procedure ArchivePurchaseDocumentOnDelete(PurchaseHeader_PT: Record "Purchase Header"; var SkipDelete_P: Boolean)
    var
        ININVOICHeader_LT: Record "IN INVOIC Header";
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
          (PurchaseHeader_PT."Source Type" in [Database::"IN INVOIC Header"]) and
          (PurchaseHeader_PT."Source No." <> '')
        then begin
            ININVOICHeader_LT.LockTable();
            if ININVOICHeader_LT.Get(PurchaseHeader_PT."Source No.") then begin
                ININVOICHeader_LT."Posted Document No." := PurchaseHeader_PT."Last Posting No.";
                ININVOICHeader_LT.Modify();

                ININVOICHeader_LT.Delete(true);
                // BEDAV CZ 09.03.16
            end;
        end;

    end;

    [Scope('OnPrem')]
    procedure CreateAndPostCrMemo_FN(PurchInvHeaderNo_P: Code[20])
    var
        PurchInvHeader_LT: Record "Purch. Inv. Header";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        PurchInvLine_LT: Record "Purch. Inv. Line";
        GLAccount_LT: Record "G/L Account";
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
                if GLAccount_LT."Create Cr. Memo" then begin
                    // Einkaufsgutschrift Kopf
                    if PurchaseHeader_LT."No." = '' then begin
                        PurchaseHeader_LT.Init();
                        PurchaseHeader_LT."Document Type" := PurchaseHeader_LT."Document Type"::"Credit Memo";
                        PurchaseHeader_LT."No." := '';
                        PurchaseHeader_LT.Insert(true);

                        PurchaseHeader_LT.Validate("Buy-from Vendor No.", PurchInvHeader_LT."Buy-from Vendor No.");
                        PurchaseHeader_LT."Vendor Cr. Memo No." := 'K-' + PurchInvHeader_LT."Vendor Invoice No.";
                        PurchaseHeader_LT."Source Type" := Database::"Purch. Inv. Header";
                        PurchaseHeader_LT."Source Subtype" := 0;
                        PurchaseHeader_LT."Source No." := PurchInvHeader_LT."No.";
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
                    PurchaseLine_LT."Source Type" := Database::"Purch. Inv. Line";
                    PurchaseLine_LT."Source Subtype" := 0;
                    PurchaseLine_LT."Source No." := PurchInvLine_LT."Document No.";
                    PurchaseLine_LT."Source Line No." := PurchInvLine_LT."Line No.";
                    PurchaseLine_LT.Insert(true);
                end;
            until PurchInvLine_LT.Next() = 0;

        // PurchPost_LC.SetSuppressCommit(TRUE);
        // PurchPostPrint_LC.RUN(PurchaseHeader_LT);
    end;

    [Scope('OnPrem')]
    procedure UpdateReceivedNotInvoicedOnPurchRcptHeader(PurchRcptLine_PT: Record "Purch. Rcpt. Line")
    var
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
    begin
        // beterna SKe 07.05.2019
        // Setzt "Received Not Invoiced" bei Insert/Faktura der Einkaufslieferzeile
        // Ersetzt das Konzept über temp. Tabelle "PurchRcptHeaderTemp_GTT" Fkt. ModifyPurchRcptHeaders_FN() in CU 90
        if PurchRcptLine_PT."Qty. Rcd. Not Invoiced" > 0 then begin // Zeile nicht vollständig geliefert & fakturiert
            PurchRcptHeader_LT.Get(PurchRcptLine_PT."Document No.");
            if not PurchRcptHeader_LT."Received Not Invoiced" then begin
                PurchRcptHeader_LT."Received Not Invoiced" := true;
                PurchRcptHeader_LT.Modify();
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInInsertReceiptHeader(var PurchRcptHeader_PT: Record "Purch. Rcpt. Header"; PurchaseHeader_PT: Record "Purchase Header")
    begin
        // beterna SKe 07.05.2019
        // FN-Felder füllen in InsertReceiptHeader().
        PurchRcptHeader_PT."Vendor Invoice No." := PurchaseHeader_PT."Vendor Invoice No.";
        PurchRcptHeader_PT."Received Not Invoiced" := true;
    end;

    [Scope('OnPrem')]
    procedure SetReceivedtNotInvoicedOnPurchRcptHeader(PurchInvHeaderNo_P: Code[20])
    var
        PurchInvHeader_LT: Record "Purch. Inv. Header";
        PurchInvLine_LT: Record "Purch. Inv. Line";
        PurchRcptHeaderBuffer_LTT: Record "Purch. Rcpt. Header" temporary;
    begin
        // beterna SKe 07.05.2019
        // "Received Not Invoiced" auf Einkaufslieferung setzen
        if PurchInvHeaderNo_P <> '' then
            PurchInvHeader_LT.Get(PurchInvHeaderNo_P)
        else
            exit;

        PurchInvLine_LT.Reset();
        PurchInvLine_LT.SetRange("Document No.", PurchInvHeader_LT."No.");
        PurchInvLine_LT.SetFilter("Receipt No. (FN)", '<>%1', '');
        if PurchInvLine_LT.FindSet() then begin
            repeat
                if not PurchRcptHeaderBuffer_LTT.Get(PurchInvLine_LT."Receipt No. (FN)") then begin
                    PurchRcptHeaderBuffer_LTT.Init();
                    PurchRcptHeaderBuffer_LTT."No." := PurchInvLine_LT."Receipt No. (FN)";
                    PurchRcptHeaderBuffer_LTT.Insert();
                end;
            until PurchInvLine_LT.Next() = 0;
            ModifyPurchRcptHeaders_FN(PurchRcptHeaderBuffer_LTT);
        end;
    end;

    local procedure ModifyPurchRcptHeaders_FN(var PurchRcptHeader_PTT: Record "Purch. Rcpt. Header" temporary)
    var
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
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
                    if PurchRcptHeader_LT."Received Not Invoiced" then begin
                        PurchRcptHeader_LT.LockTable();
                        PurchRcptHeader_LT."Received Not Invoiced" := false;
                        PurchRcptHeader_LT.Modify();
                    end;
                end;
            until PurchRcptHeader_PTT.Next() = 0;
    end;

    [Scope('OnPrem')]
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
                PurchInvLine_PT."Receipt No. (FN)" := PurchRcptLine_LT."Document No.";
                PurchInvLine_PT."Receipt Line No. (FN)" := PurchRcptLine_LT."Line No.";
            end;
        end else
            if PurchRcptLine_LT.Get(PurchaseLine_PT."Receipt No.", PurchaseLine_PT."Receipt Line No.") then begin
                PurchInvLine_PT."Receipt No. (FN)" := PurchRcptLine_LT."Document No.";
                PurchInvLine_PT."Receipt Line No. (FN)" := PurchRcptLine_LT."Line No.";
            end;
    end;

    [Scope('OnPrem')]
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
                PurchCrMemoLine_PT."Return Shipment No. (FN)" := ReturnShptLine_LT."Document No.";
                PurchCrMemoLine_PT."Return Shipment Line No. (FN)" := ReturnShptLine_LT."Line No.";
            end;
        end else
            if ReturnShptLine_LT.Get(PurchaseLine_PT."Return Shipment No.", PurchaseLine_PT."Return Shipment Line No.") then begin
                PurchCrMemoLine_PT."Return Shipment No. (FN)" := ReturnShptLine_LT."Document No.";
                PurchCrMemoLine_PT."Return Shipment Line No. (FN)" := ReturnShptLine_LT."Line No.";
            end;
    end;

    [Scope('OnPrem')]
    procedure UpdateEDIExportEntryForInvoice(var PurchInvLine_PT: Record "Purch. Inv. Line")
    var
        EDIExportEntry_LT: Record "EDI Export Entry";
        ConsignmentMgt_LC: Codeunit "Consignment Mgt.";
    begin
        // beterna SKe 08.05.2019
        // EDI Exportposten aktualisieren bei Buchung der Einkaufsrechnung
        if PurchInvLine_PT."Source Type" = Database::"EDI Export Entry" then begin
            EDIExportEntry_LT.LockTable();
            if EDIExportEntry_LT.Get(PurchInvLine_PT."Source Entry No.") then begin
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

    [Scope('OnPrem')]
    procedure UpdateEDIExportEntryForCrMemo(var PurchCrMemoLine_PT: Record "Purch. Cr. Memo Line")
    var
        EDIExportEntry_LT: Record "EDI Export Entry";
        ConsignmentMgt_LC: Codeunit "Consignment Mgt.";
    begin
        // beterna SKe 08.05.2019
        // EDI Exportposten aktualisieren bei Buchung der Einkaufsgutschrift
        if PurchCrMemoLine_PT."Source Type" = Database::"EDI Export Entry" then begin
            EDIExportEntry_LT.LockTable();
            if EDIExportEntry_LT.Get(PurchCrMemoLine_PT."Source Entry No.") then begin
                EDIExportEntry_LT.Invoiced := true;
                // beterna CLI 12.05.2020 #1254...
                // statt: EDIExportEntry_LT."Cost Amount (Actual)" := EDIExportEntry_LT.Quantity * PurchCrMemoLine_PT."Line Amount";
                EDIExportEntry_LT."Cost Amount (Actual)" := PurchCrMemoLine_PT."Line Amount";
                // ...beterna CLI 12.05.2020
                ConsignmentMgt_LC.UpdateCostAmountActual(EDIExportEntry_LT);
                EDIExportEntry_LT.Modify();
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInInitAssocItemJnlLine(var ItemJournalLine_PT: Record "Item Journal Line"; SalesHeader_PT: Record "Sales Header"; SalesLine_PT: Record "Sales Line"; PurchaseHeader_PT: Record "Purchase Header")
    begin
        // beterna SKe 08.05.2019
        // FN Felder füllen in Assoc. Item Jnl Line (Direktlieferung/Drop Shipment)
        //"Product Group Code" := SalesOrderLine."Product Group Code";  // beterna CLI 09.12.2018
        ItemJournalLine_PT."Salespers./Purch. Code" := SalesHeader_PT."Salesperson Code";
        ItemJournalLine_PT."Item No. 2" := SalesLine_PT."No. 2";
        // WHS PSB
        // BEDAV USC 03.02.14: Direktlieferung Umlagerungsauftrag...
        if SalesHeader_PT."Transfer Customer" then begin
            SalesHeader_PT.TestField("Transfer Cust. Location Code");
            ItemJournalLine_PT."Order Type" := ItemJournalLine_PT."Order Type"::Transfer;
            ItemJournalLine_PT."Order No." := SalesHeader_PT."No.";
            ItemJournalLine_PT."Entry Type" := ItemJournalLine_PT."Entry Type"::Transfer;
            ItemJournalLine_PT."New Location Code" := SalesHeader_PT."Transfer Cust. Location Code";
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

    [Scope('OnPrem')]
    procedure SetQtyInvoicedOnTransferCustomerSalesOrder(var SalesOrderLine_PT: Record "Sales Line"; var TempDropShptPostBuffer_PT: Record "Drop Shpt. Post. Buffer" temporary)
    var
        SalesOrderHeader_LT: Record "Sales Header";
    begin
        // beterna SKe 08.05.2019
        // Drop Shipment/Direktlieferung für Umlagerungsdebitor
        SalesOrderHeader_LT.Get(SalesOrderLine_PT."Document Type", SalesOrderLine_PT."Document No.");
        if SalesOrderHeader_LT."Transfer Customer" then begin
            SalesOrderLine_PT."Quantity Invoiced" := SalesOrderLine_PT."Quantity Invoiced" + TempDropShptPostBuffer_PT.Quantity;
            SalesOrderLine_PT."Qty. Invoiced (Base)" := SalesOrderLine_PT."Qty. Invoiced (Base)" + TempDropShptPostBuffer_PT."Quantity (Base)";
        end;
    end;

    [Scope('OnPrem')]
    procedure DeleteDropShipmentLinksOnAssocSalesLine(var PurchaseLine_PT: Record "Purchase Line")
    var
        SalesOrderLine_LT: Record "Sales Line";
        PurchaseLine_LT: Record "Purchase Line";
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

    [Scope('OnPrem')]
    procedure FillFNFieldsInInsertReceiptLine(var PurchRcptLine_PT: Record "Purch. Rcpt. Line"; var PurchRcptHeader: Record "Purch. Rcpt. Header"; var PurchLine_PT: Record "Purchase Line"; PostedWhseRcptLine: Record "Posted Whse. Receipt Line")
    var
        PurchaseLine_LT: Record "Purchase Line";
    begin
        // beterna SKe 09.05.2019
        // FN Felder füllen in Purchase Receipt Line (InsertReceiptLine)
        PurchRcptLine_PT."Whse. Receipt No." := PostedWhseRcptLine."Whse. Receipt No.";
        PurchRcptLine_PT."Currency Code Normal" := PurchRcptHeader."Currency Code";
        PurchRcptLine_PT."Qty. overshipped" := PurchLine_PT."Qty. to overship";
        PurchRcptLine_PT."Qty. to overship" := 0;
        PurchRcptLine_PT."Vendor Shipment No." := PurchRcptHeader."Vendor Shipment No.";
        PurchRcptLine_PT."Posted Whs. Receipt No." := PostedWhseRcptLine."No.";
        PurchRcptLine_PT."Posted Whs. Receipt Line No." := PostedWhseRcptLine."Line No.";

        // FN IC
        PurchRcptLine_PT."Shipment No." := PostedWhseRcptLine."Shipment No.";
        PurchRcptLine_PT."Shipment Line No." := PostedWhseRcptLine."Shipment Line No.";

        PurchRcptLine_PT."Amount (LCY)" := CalcAmountLCYPurchReceiptLine_FN(PurchLine_PT, PurchRcptLine_PT);

        // Da in CU 90 der Amount angepasst wird, wird die ursprüngliche Purchase Line verwendet. Ersetzt ehemalige PurchaseLine_GTT-Programmierung.
        PurchaseLine_LT.Get(PurchLine_PT."Document Type", PurchLine_PT."Document No.", PurchLine_PT."Line No.");
        PurchRcptLine_PT.Amount := CalcAmountPurchReceiptLine_FN(PurchaseLine_LT, PurchRcptLine_PT);
    end;

    [Scope('OnPrem')]
    procedure CalcAmountLCYPurchReceiptLine_FN(PurchaseLine_PT: Record "Purchase Line"; PurchRcptLine_PT: Record "Purch. Rcpt. Line"): Decimal
    var
        UnitPriceLCY_L: Decimal;
    begin
        // Fashion BEDAV SF 22.02.16
        UnitPriceLCY_L := 0;
        if PurchaseLine_PT.Quantity <> 0 then
            UnitPriceLCY_L := PurchaseLine_PT."Amount (LCY)" / PurchaseLine_PT.Quantity;

        exit(Round(UnitPriceLCY_L * PurchRcptLine_PT.Quantity));
    end;

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
    procedure FillFNFieldsInInsertSalesShptHeader(var SalesShptHeader_PT: Record "Sales Shipment Header"; SalesOrderHeader_PT: Record "Sales Header")
    begin
        // beterna SKe 09.05.2019
        // FN Felder füllen in Sales Shipment Header InsertSalesShptHeader()
        SalesShptHeader_PT."Invoice Discount Calculation" := SalesOrderHeader_PT."Invoice Discount Calculation";
        SalesShptHeader_PT."Invoice Discount Value" := SalesOrderHeader_PT."Invoice Discount Value";
        SalesShptHeader_PT."Shipped Not Invoiced" := true;

    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInsertSalesShptLine(var SalesShptLine_PT: Record "Sales Shipment Line"; SalesShptHeader_PT: Record "Sales Shipment Header"; SalesLine_PT: Record "Sales Line")
    var
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // beterna SKe 09.05.2019
        // FN Felder füllen in Sales Shipment Line InsertSalesShptLine()
        if SalesShptLine_PT.Quantity <> 0 then
            SalesShptLine_PT."Item Charge Base Amount" := Round(SalesLine_PT."Line Amount" / SalesLine_PT.Quantity * SalesShptLine_PT.Quantity);
        SalesShptLine_PT."Currency Code Normal" := SalesShptHeader_PT."Currency Code";
        Clear(SalesPostFunctions_LC);
        SalesShptLine_PT."Amount (LCY)" := SalesPostFunctions_LC.CalcAmountLCYSalesShptLine_FN(SalesLine_PT, SalesShptLine_PT);

    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInPostUpdateOrderLine(var TempPurchaseLine_PTT: Record "Purchase Line" temporary; WhseShip_P: Boolean; WhseReceive_P: Boolean; PurchHeader_PT: Record "Purchase Header")
    begin
        // betera SKe 09.05.2019
        // FN Felder füllen in Purchase Line Update bei Buchung
        if PurchHeader_PT.Receive then begin
            TempPurchaseLine_PTT."Qty. overshipped" += TempPurchaseLine_PTT."Qty. to overship";
            TempPurchaseLine_PTT."Qty. to overship" := 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure OvershipQtyCorrection_FN(var PurchaseHeader_PT: Record "Purchase Header")
    var
        PurchaseLine_LT: Record "Purchase Line";
        ReleasePurchaseDocument_LC: Codeunit "Release Purchase Document";
        PurchaseLineFlags_LC: Codeunit "Purchase Line Flags";
        QtyToCorrect_L: Decimal;
        QtyToReceive_L: Decimal;
        SourceQty_L: Decimal;
        AtLeastOneLineCorrected_L: Boolean;
    begin
        // beterna SKe 10.05.2019 - aus COD90
        // Überlieferte Menge aktualisieren
        if (PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Order) then begin
            PurchaseLine_LT.Reset();
            PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
            PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
            PurchaseLine_LT.SetFilter("Outstanding Quantity", '<>%1', 0);
            PurchaseLine_LT.SetFilter("Qty. to overship", '<>%1', 0);
            PurchaseLine_LT.SetFilter("Qty. to Receive", '<>%1', 0);
            if PurchaseLine_LT.FindSet(true, false) then begin
                repeat
                    Clear(ReleasePurchaseDocument_LC);
                    QtyToCorrect_L := PurchaseLine_LT."Outstanding Quantity" - PurchaseLine_LT."Qty. to Receive";
                    if QtyToCorrect_L <> 0 then begin
                        if PurchaseHeader_PT.Status = PurchaseHeader_PT.Status::Released then
                            ReleasePurchaseDocument_LC.Reopen(PurchaseHeader_PT);

                        SourceQty_L := PurchaseLine_LT.Quantity - PurchaseLine_LT."Qty. to overship";
                        QtyToReceive_L := PurchaseLine_LT."Qty. to Receive";

                        // beterna CLI 09.08.19...
                        // PurchaseLine_LT.WareHouseAllowChangeQty_FN(TRUE);
                        // PurchaseHeader_PT."Whse. Allow Change Qty." := true;
                        // PurchaseHeader_PT.Modify();
                        PurchaseLineFlags_LC.SetWhseAllowOvership(true);
                        // ...beterna CLI 09.08.19
                        if Abs(PurchaseLine_LT.Quantity) - Abs(QtyToCorrect_L) <= Abs(SourceQty_L) then
                            PurchaseLine_LT.Validate(Quantity, SourceQty_L)
                        else
                            PurchaseLine_LT.Validate(Quantity, PurchaseLine_LT.Quantity - QtyToCorrect_L);

                        PurchaseLine_LT.Validate("Qty. to Receive", QtyToReceive_L);
                        PurchaseLine_LT."Qty. to overship" := PurchaseLine_LT.Quantity - SourceQty_L;
                        PurchaseLine_LT.Modify();

                        PurchaseLineFlags_LC.SetWhseAllowOvership(false);

                        AtLeastOneLineCorrected_L := true;
                    end;
                until PurchaseLine_LT.Next() = 0;
                if AtLeastOneLineCorrected_L then;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckReturnReason_FN(PurchHeader_PT: Record "Purchase Header")
    var
        PurchLine_LT: Record "Purchase Line";
        FashionSetup_LT: Record "Fashion Setup";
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

    [Scope('OnPrem')]
    procedure EDIExportReturnShipment_FN(PurchaseHeader_PT: Record "Purchase Header"; RetShptHdrNo_P: Code[20])
    var
        EDIExportHandler_LT: Record "EDI Export Handler";
        EDIExportMgt_LC: Codeunit "EDI Export Mgt.";
    begin
        // beterna SKe 10.05.2019 - aus COD90 BEDAV CZ 21.04.16
        // EDI Export OUT DESADV
        if (RetShptHdrNo_P <> '') and
           not PurchaseHeader_PT.Invoice
        then
            EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Return Shipment Header", 0, RetShptHdrNo_P, EDIExportHandler_LT."EDI Document Type"::"OUT DESADV", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, false, 0);
    end;

    [Scope('OnPrem')]
    procedure CreateICReturnShipmentForReturnOrder(var PurchHeader: Record "Purchase Header"; var ReturnShptHeader: Record "Return Shipment Header")
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        // beterna SKe 10.05.2019
        // IC Rücksendung für Einkaufsreklamation erstellen
        if (PurchHeader."Document Type" = PurchHeader."Document Type"::"Return Order") then
            if PurchHeader.Ship then
                ICPostingMgt_LC.CreateReturnShpmtTrans(ReturnShptHeader);
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInInsertReturnShipmentHeader(var ReturnShptHeader_PT: Record "Return Shipment Header"; PurchHeader_PT: Record "Purchase Header")
    begin
        // beterna CLI 15.10.2018 - aus C90
        ReturnShptHeader_PT."Buy-from IC Partner Code" := PurchHeader_PT."Buy-from IC Partner Code";
        ReturnShptHeader_PT."Vendor Shipment No." := PurchHeader_PT."Vendor Shipment No.";
        ReturnShptHeader_PT."Vendor Invoice No." := PurchHeader_PT."Vendor Invoice No.";
    end;

    [Scope('OnPrem')]
    procedure CheckPurchaseInvoiceOrCRMemoItemWithoutShipment_FN(PurchaseHeader_PT: Record "Purchase Header")
    var
        PurchaseLine_LT: Record "Purchase Line";
        Location_LT: Record Location;
        Item_LT: Record Item;
        ItemsWithoutShipmentNotAllowedErr: Label 'Document with items without a shipment is not allowed (Document %1, line %2) for location %3.', Comment = '%1 %2 %3';
    begin
        // beterna CLI 17.10.2018...
        // Fashin BEDAV FL 23.02.16...
        // Rechnungen / Gutschriften dürfen nur Artikelzeilen haben bei denen eine Lieferung wurde
        if not (PurchaseHeader_PT."Document Type" in [PurchaseHeader_PT."Document Type"::Invoice, PurchaseHeader_PT."Document Type"::"Credit Memo"]) then
            exit;

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetFilter("No.", '<>%1', '');
        PurchaseLine_LT.SetFilter("Variant Code", '<>%1', '');
        PurchaseLine_LT.SetRange("Is Innercompany Posting", false);  //Fashion BEDAV TJ 13.02.17 wenn Innercompanybuchung Prüfung nicht notewendig, da Rechnung und Gutschrift ohne Lieferung erzeugt werden
        case true of
            PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Invoice:
                PurchaseLine_LT.SetRange("Receipt No.", '');
            PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::"Credit Memo":
                PurchaseLine_LT.SetRange("Return Shipment No.", '');
        end;
        if not PurchaseLine_LT.IsEmpty() then begin
            PurchaseLine_LT.FindSet();
            repeat
                // Fashion BEDAV DAN 17.10.16 Beachten Service Artikel
                Item_LT.Get(PurchaseLine_LT."No.");
                if Item_LT.Type = Item_LT.Type::Inventory then begin
                    // ..Fashion BEDAV DAN 17.10.16
                    Location_LT.Get(PurchaseLine_LT."Location Code");
                    // Fashion BEDAV DAN 17.10.16 Korrektur passende Felder
                    //    IF ((PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Invoice) AND (NOT Location_LT."Allow Sales Inv. with ItemShip")) OR
                    //     ((PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::"Credit Memo") AND (NOT Location_LT."Allow Sales CrM. with ItemShip"))
                    if ((PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Invoice) and (not Location_LT."Allow Purch Inv. with ItemShip")) or
                     ((PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::"Credit Memo") and (not Location_LT."Allow Purch CrM. with ItemShip"))
                    then
                        Error(ItemsWithoutShipmentNotAllowedErr, PurchaseLine_LT."Document No.", PurchaseLine_LT."Line No.", PurchaseLine_LT."Location Code");
                end;                   // Fashion BEDAV DAN 17.10.16
            until PurchaseLine_LT.Next() = 0;
        end;
        // ...Fashion BEDAV FL 23.02.16
        // ...beterna CLI 17.10.2018
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInInsertReturnShipmentLine(var ReturnShptLine_PT: Record "Return Shipment Line"; ReturnShptHeader_PT: Record "Return Shipment Header")
    begin
        ReturnShptLine_PT."Currency Code Normal" := ReturnShptHeader_PT."Currency Code";  // beterna USC 02.02.2018
    end;

    [Scope('OnPrem')]
    procedure DeactivateSendICDocument(var PurchaseHeader_PT: Record "Purchase Header"; var ModifyHeader_PT: Boolean; var IsHandled_P: Boolean)
    var
        ICSetup_LT: Record "IC Setup";
    begin
        // beterna SKe 01.07.2019
        // Cronus-Standard deaktivieren wenn Fashion IC genutzt wird
        if ICSetup_LT.Get() then
            IsHandled_P := ICSetup_LT."Use Fashion IC"
        else
            IsHandled_P := false;
    end;

    [Scope('OnPrem')]
    procedure DeactivateUpdateHandledICInboxTransaction(var PurchaseHeader_PT: Record "Purchase Header"; var IsHandled_P: Boolean)
    var
        ICSetup_LT: Record "IC Setup";
    begin
        // beterna SKe 01.07.2019
        // Cronus-Standard deaktivieren wenn Fashion IC genutzt wird
        if ICSetup_LT.Get() then
            IsHandled_P := ICSetup_LT."Use Fashion IC"
        else
            IsHandled_P := false;
    end;

    [Scope('OnPrem')]
    procedure CheckICPartnerCode(var PurchaseHeader_PT: Record "Purchase Header"; WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    begin
        // beterna SKe 01.07.2019
        // IC Prüfungen vor Buchung
        if (PurchaseHeader_PT."Buy-from IC Partner Code" <> '') and (PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Order) then
            if WarehouseReceiptHeader_PT.IsEmpty() then
                PurchaseHeader_PT.TestField(PurchaseHeader_PT."Buy-from IC Partner Code", '')
            else
                WarehouseReceiptHeader_PT.TestField("Created from IC Inbox Trans.");
    end;
}

