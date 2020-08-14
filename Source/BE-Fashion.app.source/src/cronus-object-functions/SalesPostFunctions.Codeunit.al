codeunit 5079437 "Sales-Post Functions"
{
    // beterna SKe 15.04.2019 - erstellt (#11605).
    // beterna SKe 15.04.2019 - UpdateShippedNotInvoicedOnSalesShptHeader().
    // beterna SKe 24.04.2019 - FillFNFieldsInPostItemJnlLine_FN(), FillFNFieldsInInsertPurchRcptLine_FN(), InsertPurchRcptHeader().
    //                        - FillFNFieldsInInsertReturnReceiptLine_FN(), SetSuppressCommit_FN(), FillFNFieldsInInsertShipmentLine_FN()
    // beterna SKe 29.04.2019 - iveSalesDocumentOnDelete().
    // beterna CLI 14.05.2019 - FN-Ticket #1312 in Fkt. "BeforeInsertInvLineFromSalesLine_FN" eingearbeitet
    // beterna KWE 26.07.2019 - CheckBeforeSalesPost_FN() SalesHeaderFunctions_LC verwendet

    Permissions = TableData "Sales Shipment Header" = rm;

    trigger OnRun()
    begin
    end;

    procedure CallSalesPostWithSupressedCommit(var SalesHeader_PT: Record "Sales Header")
    var
        SalesPost_LC: Codeunit "Sales-Post";
    begin
        // beterna SKe 24.04.2019
        // Buchung CU 80 ohne COMMIT.
        SalesPost_LC.SetSuppressCommit(true);
        SalesPost_LC.Run(SalesHeader_PT);
    end;

    procedure FilterEmptySalesLines(var SalesLine_PT: Record "Sales Line"; SalesHeader_PT: Record "Sales Header")
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 15.04.2019 aus CU 80
        // Leere Zeilen abfiltern im Verkauf
        // TODO DAN: Macht die Abfrage tatsächlich Sinn oder lässt sich das an anderer Stelle besser lösen?
        //          Sobald eine Textzeile da ist, wird der Filter ohnehin nicht beachtet
        if (SalesHeader_PT."Document Type" <> SalesHeader_PT."Document Type"::Order) or SalesHeader_PT.Receive or (not SalesHeader_PT.Ship) then
            exit;

        if not SalesHeader_PT."Transfer Customer" then // transfer customer orders are always posted with invoice-flag
            if SalesHeader_PT.Invoice then
                exit;

        FashionSetup_LT.Get();
        if FashionSetup_LT."Filter empty lines (Sales)" and (not TextLinesExisting_FN(SalesHeader_PT)) then
            SalesLine_PT.SetFilter("Qty. to Ship", '<>%1', 0);
    end;

    procedure TextLinesExisting_FN(SalesHeader_LP: Record "Sales Header"): Boolean
    var
        SalesLine_LT: Record "Sales Line";
    begin
        // beterna SKe 15.04.2019 aus CU 80
        // Prüft, ob Textzeile im Beleg enthalten ist
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LP."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LP."No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::" ");
        exit(not SalesLine_LT.IsEmpty());
    end;

    procedure BeforeInsertShptHeaderFromSalesHeader_FN(var SalesShptHeader_PT: Record "Sales Shipment Header"; SalesHeader_PT: Record "Sales Header")
    begin
        // beterna USC 01.02.2018
        SalesShptHeader_PT."Invoice Discount Calculation" := SalesHeader_PT."Invoice Discount Calculation";
        SalesShptHeader_PT."Invoice Discount Value" := SalesHeader_PT."Invoice Discount Value";

        SalesShptHeader_PT."Shipped Not Invoiced" := true;
    end;

    procedure FillFNFieldsInPostItemJnlLine_FN(var ItemJournalLine_PT: Record "Item Journal Line"; SalesLine_PT: Record "Sales Line")
    begin
        // beterna SKe 24.04.2019
        // FN-Felder füllen in PostItemJnlLine(). Ausgelagert aus CU80: statt "QtyToBeInvoiced" mit -"Invoiced Quantity".
        if ItemJournalLine_PT."Invoiced Quantity" <> 0 then begin
            ItemJournalLine_PT."Realized Gross Sales Price (L." := SalesLine_PT."Realized Gross Sales Price (L.";

            if ItemJournalLine_PT."Invoiced Quantity" > 0 then
                ItemJournalLine_PT."Discount Amount Gross (LCY)" := SalesLine_PT."Discount Amount Gross (LCY)" / SalesLine_PT.Quantity * ItemJournalLine_PT."Invoiced Quantity"
            // BEDAV FD 03.08.15
            else
                ItemJournalLine_PT."Discount Amount Gross (LCY)" := -(SalesLine_PT."Discount Amount Gross (LCY)" / SalesLine_PT.Quantity * ItemJournalLine_PT."Invoiced Quantity");
            // BEDAV FD 03.08.15;
        end;
    end;

    procedure FillFNFieldsInInsertPurchRcptLine_FN(PurchRcptHeader_PT: Record "Purch. Rcpt. Header"; PurchOrderLine_PT: Record "Purchase Line"; var PurchRcptLine_PT: Record "Purch. Rcpt. Line")
    begin
        // beterna SKe 24.04.2019
        // FN-Felder füllen in InsertPurchRcptLine().
        if PurchRcptLine_PT.Quantity <> 0 then
            PurchRcptLine_PT."Item Charge Base Amount" := Round(PurchOrderLine_PT."Line Amount" / PurchOrderLine_PT.Quantity * PurchRcptLine_PT.Quantity);
        PurchRcptLine_PT."Currency Code Normal" := PurchRcptHeader_PT."Currency Code";

    end;

    procedure FillFNFieldsInInsertPurchRcptHeader_FN(PurchaseHeader_PT: Record "Purchase Header"; SalesHeader_PT: Record "Sales Header"; var PurchRcptHeader_PT: Record "Purch. Rcpt. Header")
    begin
        // beterna SKe 24.04.2019
        // FN-Felder füllen in InsertPurchRcptHeader().
        PurchRcptHeader_PT."Received Not Invoiced" := true;
    end;

    procedure FillFNFieldsInInsertReturnReceiptLine_FN(var ReturnRcptLine_PT: Record "Return Receipt Line"; ReturnRcptHeader_PT: Record "Return Receipt Header"; SalesLine_PT: Record "Sales Line")
    begin
        // beterna SKe 24.04.2019
        // FN-Felder füllen in InsertReturnReceiptLine().
        ReturnRcptLine_PT."Currency Code Normal" := ReturnRcptHeader_PT."Currency Code";
    end;

    procedure FillFNFieldsInInsertShipmentLine_FN(var SalesShipmentLine_PT: Record "Sales Shipment Line"; SalesShipmentHeader_PT: Record "Sales Shipment Header"; SalesLine_PT: Record "Sales Line"; PostedWhseShipmentLine_PT: Record "Posted Whse. Shipment Line")
    var
        SalesLine_LT: Record "Sales Line";
    begin
        // beterna SKe 24.04.2019
        // FN-Felder füllen in InsertShipmentLine().
        SalesShipmentLine_PT."Currency Code Normal" := SalesShipmentHeader_PT."Currency Code";
        SalesShipmentLine_PT."Amount (LCY)" := CalcAmountLCYSalesShptLine_FN(SalesLine_PT, SalesShipmentLine_PT);

        // Da in CU 80 der Amount angepasst wird, wird die ursprüngliche Sales Line verwendet. Ersetzt ehemalige SaveSalesLine_GTT-Programmierung.
        SalesLine_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.", SalesLine_PT."Line No.");
        SalesShipmentLine_PT.Amount := CalcAmountSalesShptLine_FN(SalesLine_LT, SalesShipmentLine_PT);  // BEDAV SF 22.02.16

        SalesShipmentLine_PT."Posted Whs. Shipm. No." := PostedWhseShipmentLine_PT."No.";
        SalesShipmentLine_PT."Posted Whs. Shipm. Line No." := PostedWhseShipmentLine_PT."Line No.";
    end;

    procedure CalcAmountLCYSalesShptLine_FN(SalesLine_PT: Record "Sales Line"; SalesShipmentLine_PT: Record "Sales Shipment Line"): Decimal
    var
        UnitPriceLCY_L: Decimal;
    begin
        // beterna SKe 24.04.2019
        // aus CU 80
        UnitPriceLCY_L := 0;
        if SalesLine_PT.Quantity <> 0 then
            UnitPriceLCY_L := SalesLine_PT."Amount (LCY)" / SalesLine_PT.Quantity;

        exit(Round(UnitPriceLCY_L * SalesShipmentLine_PT.Quantity));
    end;

    procedure CalcAmountSalesShptLine_FN(SalesLine_PT: Record "Sales Line"; SalesShipmentLine_PT: Record "Sales Shipment Line"): Decimal
    var
        UnitPriceLCY_L: Decimal;
    begin
        // beterna SKe 24.04.2019
        // aus CU 80 - Fashion BEDAV SF 22.02.16
        UnitPriceLCY_L := 0;
        if SalesLine_PT.Quantity <> 0 then
            UnitPriceLCY_L := SalesLine_PT.Amount / SalesLine_PT.Quantity;

        exit(Round(UnitPriceLCY_L * SalesShipmentLine_PT.Quantity));
    end;

    procedure FillFNFieldsInCreatePrepaymentLines_FN(var TempPrepmtSalesLine_PT: Record "Sales Line" temporary; var TempSalesLine_PT: Record "Sales Line" temporary; SalesHeader_PT: Record "Sales Header")
    begin
        // beterna SKe 25.04.2019
        // FN-Felder füllen in CreatePrepaymentLines().
        if not SalesHeader_PT."Compress Prepayment" then begin
            TempPrepmtSalesLine_PT.Description := TempSalesLine_PT.Description;
            TempPrepmtSalesLine_PT."Description 2" := TempSalesLine_PT."Description 2";
            TempPrepmtSalesLine_PT."No. 2" := TempSalesLine_PT."No. 2";
            TempPrepmtSalesLine_PT."Variant Code" := TempSalesLine_PT."Variant Code";
            TempPrepmtSalesLine_PT."Size Run" := TempSalesLine_PT."Size Run";
            TempPrepmtSalesLine_PT.Size := TempSalesLine_PT.Size;
            TempPrepmtSalesLine_PT.Colour := TempSalesLine_PT.Colour;
            TempPrepmtSalesLine_PT."Colour Description" := TempSalesLine_PT."Colour Description";
        end;
    end;

    procedure InsertPrepaymentInfoSalesLine(var TempPrepmtSalesLine_PT: Record "Sales Line" temporary; var TempSalesLine_PT: Record "Sales Line" temporary; SalesHeader_PT: Record "Sales Header")
    var
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        Language_LC: Codeunit Language;
        InsertedFreeTextLine_L: Boolean;
        WindowsLanguage_L: Integer;
        NextLineNo_L: Integer;
        OrderNoTxt: Label 'Order No. %1:', Comment = '%1';
        LessPrepaymentInvoiceTxt: Label 'less prepayment invoice';
        PrepaymentInvoiceNoTxt: Label 'prepayment invoice no. %1', Comment = '%1';
    begin
        // beterna SKe 25.04.2019
        // Fügt eine extra Zeile mit Vorauszahlungsrechnungsnr. vor der ersten Prepayment Sales Line ein.
        // Ausgelagert aus COD80. Original BEDAV SF 16.03.16.
        if not InsertedFreeTextLine_L then begin
            WindowsLanguage_L := Language_LC.GetLanguageIdOrDefault(SalesHeader_PT."Language Code");
            TempPrepmtSalesLine_PT.Init();
            TempPrepmtSalesLine_PT."Document Type" := SalesHeader_PT."Document Type";
            TempPrepmtSalesLine_PT."Document No." := SalesHeader_PT."No.";
            TempPrepmtSalesLine_PT."Line No." := NextLineNo_L;
            NextLineNo_L := NextLineNo_L + 10000;
            TempPrepmtSalesLine_PT."System-Created Entry" := true;
            case WindowsLanguage_L of
                1031:
                    //DEU
                    TempPrepmtSalesLine_PT.Description := StrSubstNo(OrderNoTxt);
                1033:
                    //ENU
                    TempPrepmtSalesLine_PT.Description := StrSubstNo(LessPrepaymentInvoiceTxt);
                else
                    TempPrepmtSalesLine_PT.Description := StrSubstNo(LessPrepaymentInvoiceTxt);
            end;
            TempPrepmtSalesLine_PT.Insert();
            // wenn eindeutig, dann auch die Vorauszahlungsrechnung!
            if TempSalesLine_PT."Shipment No." <> '' then
                if SalesShipmentHeader_LT.Get(TempSalesLine_PT."Shipment No.") and (SalesShipmentHeader_LT."Order No." <> '') then begin
                    PostedWhseShipmentHeader_LT.GET(TempSalesLine_PT."Posted Whs. Shipm. No.");
                    SalesInvoiceHeader_LT.Reset();
                    SalesInvoiceHeader_LT.SetCurrentKey("Prepayment Order No.", "Prepayment Invoice");
                    SalesInvoiceHeader_LT.SetRange("Prepayment Invoice", true);
                    SalesInvoiceHeader_LT.SetRange("Prepayment Order No.", SalesShipmentHeader_LT."Order No.");
                    SalesInvoiceHeader_LT.SetRange("Prepayment for Whse.Shipm.", PostedWhseShipmentHeader_LT."Whse. Shipment No.");
                    if SalesInvoiceHeader_LT.FindLast() THEN BEGIN
                        TempPrepmtSalesLine_PT.Init();
                        TempPrepmtSalesLine_PT."Document Type" := SalesHeader_PT."Document Type";
                        TempPrepmtSalesLine_PT."Document No." := SalesHeader_PT."No.";
                        TempPrepmtSalesLine_PT."Line No." := NextLineNo_L;
                        NextLineNo_L := NextLineNo_L + 10000;
                        TempPrepmtSalesLine_PT."System-Created Entry" := true;
                        case WindowsLanguage_L of
                            1031:
                                //DEU
                                TempPrepmtSalesLine_PT.Description := StrSubstNo(OrderNoTxt, SalesInvoiceHeader_LT."No.");
                            1033:
                                //ENU
                                TempPrepmtSalesLine_PT.Description := StrSubstNo(PrepaymentInvoiceNoTxt, SalesInvoiceHeader_LT."No.");
                            else
                                TempPrepmtSalesLine_PT.Description := StrSubstNo(PrepaymentInvoiceNoTxt, SalesInvoiceHeader_LT."No.");
                        end;
                        TempPrepmtSalesLine_PT.Insert();
                    end;
                end;
            InsertedFreeTextLine_L := true;
        end;
    end;

    procedure FillFNFieldsInInitAssocItemJnlLine_FN(var ItemJournalLine_PT: Record "Item Journal Line"; PurchaseHeader_PT: Record "Purchase Header"; PurchaseLine_PT: Record "Purchase Line")
    begin
        // beterna SKe 25.04.2019
        // FN-Felder füllen in InitAssocItemJnlLine().
        //"Product Group Code" := PurchaseLine_PT."Product Group Code";  // beterna CLI 09.12.2018
        ItemJournalLine_PT.Colour := PurchaseLine_PT.Colour;
        ItemJournalLine_PT."Statistic Colour Code" := PurchaseLine_PT."Statistic Colour Code";
        // BEDAV USC 16.10.15
        ItemJournalLine_PT."Size Run" := PurchaseLine_PT."Size Run";
        ItemJournalLine_PT.Size := PurchaseLine_PT.Size;
        ItemJournalLine_PT."Ident Numbers Type" := PurchaseLine_PT."Ident Numbers Type";
        ItemJournalLine_PT."Gross Sales Price (LCY)" := PurchaseLine_PT."Gross Sales Price (LCY)";
        ItemJournalLine_PT."Valuation Price" := ItemJournalLine_PT."Gross Sales Price (LCY)";
        ItemJournalLine_PT."Label Price (LCY)" := PurchaseLine_PT."Label Price (LCY)";
        ItemJournalLine_PT."EAN-Code" := PurchaseLine_PT."EAN-Code";
        ItemJournalLine_PT.Season := PurchaseLine_PT.Season;
        ItemJournalLine_PT."Order Season" := PurchaseLine_PT."Order Season";
        ItemJournalLine_PT.Brand := PurchaseLine_PT.Brand;
        ItemJournalLine_PT.Division := PurchaseLine_PT.Division;
        ItemJournalLine_PT."Main Waregroup" := PurchaseLine_PT."Main Waregroup";
        ItemJournalLine_PT."Campaign No." := PurchaseLine_PT."Campaign No.";
        ItemJournalLine_PT."Label Type" := PurchaseLine_PT."Label Type";
        ItemJournalLine_PT."Vendor Item No." := PurchaseLine_PT."Vendor Item No.";
        ItemJournalLine_PT."Vendor No." := PurchaseLine_PT."Buy-from Vendor No.";
        ItemJournalLine_PT."Source Document No." := PurchaseLine_PT."Document No.";
        ItemJournalLine_PT."Source Purchaser Code" := PurchaseHeader_PT."Purchaser Code";
        ItemJournalLine_PT."Order Type (fix)" := PurchaseLine_PT."Order Type (fix)";
        ItemJournalLine_PT."Order Type (variable)" := PurchaseLine_PT."Order Type (variable)";
        ItemJournalLine_PT."Purchase Type" := PurchaseLine_PT."Purchase Type";
        ItemJournalLine_PT."Sales Zone" := PurchaseLine_PT."Sales Zone";
        ItemJournalLine_PT.FDim1 := PurchaseLine_PT.FDim1;
        ItemJournalLine_PT.FDim2 := PurchaseLine_PT.FDim2;
        ItemJournalLine_PT.FDim3 := PurchaseLine_PT.FDim3;
        ItemJournalLine_PT.FDim4 := PurchaseLine_PT.FDim4;
        ItemJournalLine_PT.FDim5 := PurchaseLine_PT.FDim5;
        ItemJournalLine_PT.FDim6 := PurchaseLine_PT.FDim6;
        ItemJournalLine_PT.FDim7 := PurchaseLine_PT.FDim7;
        ItemJournalLine_PT.FDim8 := PurchaseLine_PT.FDim8;
        ItemJournalLine_PT.FDim9 := PurchaseLine_PT.FDim9;
        ItemJournalLine_PT.FDim10 := PurchaseLine_PT.FDim10;
        ItemJournalLine_PT."VAT Bus. Posting Gr. (Price)" := PurchaseLine_PT."VAT Bus. Posting Group";

    end;

    procedure CheckSalesCrMemoCreation(var SalesHeader_PT: Record "Sales Header"; var ReturnReceiptHeader_PT: Record "Return Receipt Header")
    begin
        // beterna SKe 25.04.2019
        // Erstellung einer Verkaufsgutschrift aus Rücksendung. Ausgelagert aus COD80.
        if (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::"Return Order") and
                SalesHeader_PT.Receive and
                not SalesHeader_PT.Invoice
            then
            CreateSalesCrMemo_FN(ReturnReceiptHeader_PT);
    end;

    procedure CreateSalesCrMemo_FN(ReturnRecHeader_PT: Record "Return Receipt Header")
    var
        SalesHeader_LT: Record "Sales Header";
        ReturnRecLine_LT: Record "Return Receipt Line";
        SalesGetReceipts_LC: Codeunit "Sales-Get Return Receipts";
        Notification_L: Notification;
        SalesCreditMemoCreatedTxt: Label 'Sales Credit Memo %1 created.', Comment = '%1';
    begin
        // beterna SKe 25.04.2019
        // Erstellung einer Verkaufsgutschrift aus Rücksendung. Ausgelagert aus COD80.
        if ReturnRecHeader_PT."IC Source No." <> '' then
            exit;

        // beterna CLI 07.05.2020 #1355...
        IF ReturnRecHeader_PT."Source Type" IN [Database::"IN SLSRPT Header", Database::"IN INVRPT Header"] THEN
            EXIT;
        // ...beterna CLI 07.05.2020

        SalesHeader_LT.Reset();
        SalesHeader_LT.Init();
        SalesHeader_LT."Document Type" := SalesHeader_LT."Document Type"::"Credit Memo";
        SalesHeader_LT."No." := '';
        SalesHeader_LT.Insert(true);

        // beterna CLI 16.04.2019 #1285...
        // SalesHeader_LT.Validate("Posting Date", ReturnRecHeader_PT."Posting Date");
        SalesHeader_LT.Validate("Sell-to Customer No.", ReturnRecHeader_PT."Sell-to Customer No.");
        SalesHeader_LT.Validate("Posting Date", ReturnRecHeader_PT."Posting Date");
        // ...beterna CLI 16.04.2019
        SalesHeader_LT.Validate("Currency Code", ReturnRecHeader_PT."Currency Code");
        SalesHeader_LT.Validate("Currency Factor", ReturnRecHeader_PT."Currency Factor");

        SalesHeader_LT."Sell-to Customer Name" := ReturnRecHeader_PT."Sell-to Customer Name";
        SalesHeader_LT."Sell-to Customer Name 2" := ReturnRecHeader_PT."Sell-to Customer Name 2";
        SalesHeader_LT."Sell-to Address" := ReturnRecHeader_PT."Sell-to Address";
        SalesHeader_LT."Sell-to Address 2" := ReturnRecHeader_PT."Sell-to Address 2";
        SalesHeader_LT."Sell-to City" := ReturnRecHeader_PT."Sell-to City";
        SalesHeader_LT."Sell-to Contact" := ReturnRecHeader_PT."Sell-to Contact";
        SalesHeader_LT."Sell-to Post Code" := ReturnRecHeader_PT."Sell-to Post Code";
        SalesHeader_LT."Sell-to County" := ReturnRecHeader_PT."Sell-to County";
        SalesHeader_LT."Sell-to Country/Region Code" := ReturnRecHeader_PT."Sell-to Country/Region Code";
        SalesHeader_LT."External Document No." := ReturnRecHeader_PT."External Document No.";
        SalesHeader_LT."Webshop Channel Code" := ReturnRecHeader_PT."Webshop Channel Code";
        SalesHeader_LT.Modify();

        ReturnRecLine_LT.Reset();
        ReturnRecLine_LT.SetRange("Document No.", ReturnRecHeader_PT."No.");
        ReturnRecLine_LT.SetFilter("Return Qty. Rcd. Not Invd.", '<>%1', 0);
        if ReturnRecLine_LT.Find('-') then begin
            Clear(SalesGetReceipts_LC);
            SalesGetReceipts_LC.SetSalesHeader(SalesHeader_LT);
            SalesGetReceipts_LC.CreateInvLines(ReturnRecLine_LT);

            Notification_L.Message := StrSubstNo(SalesCreditMemoCreatedTxt, SalesHeader_LT."No.");
            Notification_L.Scope := NotificationScope::LocalScope;
            Notification_L.Send();
        end;
    end;

    procedure ArchiveSalesDocumentOnDelete(var SalesHeader_PT: Record "Sales Header"; var SkipDelete_P: Boolean)
    var
        SalesSetup_LT: Record "Sales & Receivables Setup";
        ArchiveManagement_LC: Codeunit ArchiveManagement;
    begin
        // beterna SKe 29.04.2019
        // Archivieren von Verkaufsauftrag/Verkaufsreklamation beim Löschen der Belege
        if SkipDelete_P then
            exit;

        SalesSetup_LT.Get();

        if (SalesSetup_LT."Archive Orders" or SalesSetup_LT."Archive Return Orders") and
                (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::Order, SalesHeader_PT."Document Type"::"Return Order"])  // BEDAV THK 26.03.14
            then
            ArchiveManagement_LC.StoreSalesDocument(SalesHeader_PT, false);
    end;

    procedure SetEverythingInvoicedBeforeFinalizePosting(var EverythingInvoiced_P: Boolean)
    begin
        // beterna SKe 29.04.2019
        // ausgelagert aus CU80
        EverythingInvoiced_P := false;
    end;

    procedure FillFNFieldsInCopyFromSalesLine(var ItemJnlLine_PT: Record "Item Journal Line"; SalesLine_PT: Record "Sales Line")
    var
        BEWarehouseSetup_LT: Record "BE.Warehouse Setup";
    begin
        // beterna SKe 06.05.2019
        // FN-Felder füllen in InitAssocItemJnlLine().
        BEWarehouseSetup_LT.Get();
        if BEWarehouseSetup_LT."Fashion Whse. Entry Posting" then begin
            ItemJnlLine_PT."Whse. Source Type" := Database::"Sales Line";
            ItemJnlLine_PT."Whse. Source Subtype" := SalesLine_PT."Document Type".AsInteger();
            ItemJnlLine_PT."Whse. Source No." := SalesLine_PT."Document No.";
            ItemJnlLine_PT."Whse. Source Line No." := SalesLine_PT."Line No.";
            ItemJnlLine_PT."Whse. Source Subline No." := 0;
            case SalesLine_PT."Document Type" of
                SalesLine_PT."Document Type"::Order:
                    ItemJnlLine_PT."Whse. Source Document" := ItemJnlLine_PT."Whse. Source Document"::"S. Order";
                SalesLine_PT."Document Type"::Invoice:
                    ItemJnlLine_PT."Whse. Source Document" := ItemJnlLine_PT."Whse. Source Document"::"S. Invoice";
                SalesLine_PT."Document Type"::"Credit Memo":
                    ItemJnlLine_PT."Whse. Source Document" := ItemJnlLine_PT."Whse. Source Document"::"S. Credit Memo";
                SalesLine_PT."Document Type"::"Return Order":
                    ItemJnlLine_PT."Whse. Source Document" := ItemJnlLine_PT."Whse. Source Document"::"S. Return Order";
            end;
            ItemJnlLine_PT."Whse. Source Code" := SalesLine_PT."Sell-to Customer No.";
        end;
    end;

    procedure EDIExportAfterSalesPost_FN(var SalesHeader_PT: Record "Sales Header"; SalesShptHdrNo_P: Code[20]; SalesInvHdrNo_P: Code[20]; SalesCrMemoHdrNo_P: Code[20])
    var
        EDIExportHandler_LT: Record "EDI Export Handler";
        EDIExportMgt_LT: Codeunit "EDI Export Mgt.";
    begin
        // beterna SKe 07.05.2019
        // EDI-Belege (OUT INVOIC) nach Sales Post exportieren.
        // BEDAV CZ 20.04.16 ...
        if (SalesShptHdrNo_P <> '') and not SalesHeader_PT.Invoice then    // Nicht bei Buchung VK-Rechnung/VK-Gutschrift
            EDIExportMgt_LT.CreateEdiExportHandlerEntry(Database::"Sales Shipment Header", 0, SalesShptHdrNo_P, EDIExportHandler_LT."EDI Document Type"::"OUT DESADV", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, false, 0);
        // ... BEDAV CZ 20.04.16

        // BEDAV BL 20.05.2016 ...
        if not SalesHeader_PT."Transfer Customer" then begin
            if SalesHeader_PT.Invoice and (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::Order, SalesHeader_PT."Document Type"::Invoice]) then
                EDIExportMgt_LT.CreateEdiExportHandlerEntry(Database::"Sales Invoice Header", 0, SalesInvHdrNo_P, EDIExportHandler_LT."EDI Document Type"::"OUT INVOIC", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, false, 0);
            if SalesHeader_PT.Invoice and (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::"Return Order", SalesHeader_PT."Document Type"::"Credit Memo"]) then
                EDIExportMgt_LT.CreateEdiExportHandlerEntry(Database::"Sales Cr.Memo Header", 0, SalesCrMemoHdrNo_P, EDIExportHandler_LT."EDI Document Type"::"OUT INVOIC", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, false, 0);
        end;
        // ...BEDAV BL 20.05.2016
    end;

    procedure WebshopOnAfterSalesPost_FN(SalesHeader_PT: Record "Sales Header"; SalesInvHdrNo_P: Code[20]; RetRcpHdrNo_P: Code[20]; SalesCrMemoHdrNo_P: Code[20])
    var
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
        ReturnReceiptHeader_LT: Record "Return Receipt Header";
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
    begin
        // beterna SKe 07.05.2019
        // Webshopbelege (Historie) nach Sales Post erstellen.
        // BEDAV BC SF 11.09.15...
        Clear(WebshopMgt_LC);
        if SalesInvHdrNo_P <> '' then begin
            SalesInvoiceHeader_LT.Get(SalesInvHdrNo_P);
            WebshopMgt_LC.InsertHistoricalSalesInvoiceHeader(SalesInvoiceHeader_LT);
        end;
        // ...BEDAV BC SF 11.09.15

        // BEDAV BC SF 17.04.15...
        Clear(WebshopMgt_LC);
        if RetRcpHdrNo_P <> '' then begin
            ReturnReceiptHeader_LT.Get(RetRcpHdrNo_P);
            WebshopMgt_LC.InsertHistoricalReturnReceiptHeader(ReturnReceiptHeader_LT);
        end;

        Clear(WebshopMgt_LC);
        if SalesCrMemoHdrNo_P <> '' then begin
            SalesCrMemoHeader_LT.Get(SalesCrMemoHdrNo_P);
            WebshopMgt_LC.InsertHistoricalCreditMemoHeader(SalesCrMemoHeader_LT);
        end;
        // ...BEDAV BC SF 17.04.15
    end;

    procedure CheckBeforeSalesPost_FN(SalesHeader_PT: Record "Sales Header")
    var
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
        OnlyForOrderAndReturnOrderErr: Label 'Transfercustomer only for Order and Return Order.';
    begin
        CheckAgent_FN(SalesHeader_PT);
        CheckReturnReason_FN(SalesHeader_PT);
        // BEDAV SF 26.02.16...
        if (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::Invoice) and SalesHeader_PT."Need Freight Cost Check" then
            SalesHeader_PT.TestField(SalesHeader_PT."Freight Cost Checked", true);
        // ...BEDAV SF 26.02.16
        // TransferCustomer
        if SalesHeader_PT."Transfer Customer" then
            if not (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::Order, SalesHeader_PT."Document Type"::"Return Order"]) then
                Error(OnlyForOrderAndReturnOrderErr);
        SalesHeaderFunctions_LC.CheckSalesInvoiceOrCRMemoItemWithoutShipment_FN(SalesHeader_PT);  // BEDAV FL 23.02.16
    end;

    procedure CheckAgent_FN(SalesHeader_PT: Record "Sales Header")
    // var
    //     SalesLine_LT: Record "Sales Line";
    //     Text001_L: Label 'In Document %1 exists line %2 without agent.';
    begin
        // Prüfen, ob in allen Zeilen ein Vertreter angegeben ist.
        exit;
        // SalesLine_LT.Reset();
        // SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        // SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        // SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        // SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        // SalesLine_LT.SetFilter("No.", '<>%1', '');
        // SalesLine_LT.SetRange("Agent No.", '');
        // if not SalesLine_LT.IsEmpty() then begin
        //     SalesLine_LT.FindFirst();
        //     Error(Text001_L, SalesHeader_PT."No.", SalesLine_LT."Line No.");
        // end;
    end;

    procedure CheckReturnReason_FN(SalesHeader_PT: Record "Sales Header")
    var
        SalesLine_LT: Record "Sales Line";
        FashionSetup_LT: Record "Fashion Setup";
        LinesExistWithoutReturnReasonCodeErr: Label 'Lines are existing without return reason code.';
    begin
        // Prüfen, ob in allen Zeilen ein Reklacode angegeben ist.
        if not (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::"Return Order",
                                                   SalesHeader_PT."Document Type"::"Credit Memo"])
        then
            exit;

        FashionSetup_LT.Get();
        if not FashionSetup_LT."Check Sales Doc. Ret. Reason" then
            exit;

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetFilter("No.", '<>%1', '');
        SalesLine_LT.SetFilter("Return Reason Code", '=%1', '');
        if not SalesLine_LT.IsEmpty() then
            Error(LinesExistWithoutReturnReasonCodeErr);
    end;

    procedure BeforeInsertInvLineFromSalesLine_FN(var SalesInvLine_PT: Record "Sales Invoice Line"; SalesInvHeader_PT: Record "Sales Invoice Header"; SalesLine_PT: Record "Sales Line")
    var
        SalesShptLine_LT: Record "Sales Shipment Line";
    begin
        // beterna CLI 14.05.19
        // statt:
        // // beterna USC 01.02.2018
        // // FN Felder füllen in Sales Inv Line
        // WITH SalesInvLine_PT DO BEGIN
        //  "Currency Code" := SalesInvHeader_PT."Currency Code";
        //
        //  // BEDAV USC 29.12.16 (#801)...
        //  // Lieferungsnr. füllen wenn Artikel in Rechnung eingetragen u. nicht Lief.zeilen holen...
        //  IF ("Shipment No." = '') AND
        //      ("Shipment Line No." = 0) AND
        //      (SalesLine_PT."Return Receipt No." = '') AND
        //      (SalesLine_PT.Type = SalesLine_PT.Type::Item) AND  // Fashion IC (wg. Sachkontenrechnung)
        //      (SalesLine_PT."Qty. to Invoice" <> 0)  // BEDAV USC 22.07.15
        //  THEN BEGIN
        //    IF SalesShptLine_LT.GET("Shipment No.","Shipment Line No.") THEN BEGIN
        //      "Shipment No." := SalesShptLine_LT."Document No.";
        //      "Shipment Line No." := SalesShptLine_LT."Line No.";
        //    END;
        //  END;
        // END;
        SalesInvLine_PT."Currency Code" := SalesInvHeader_PT."Currency Code";
        // BEDAV USC 29.12.16 (#801)...
        // Lieferungsnr. füllen wenn Artikel in Rechnung eingetragen u. nicht Lief.zeilen holen...
        // Fashion IC (wg. Sachkontenrechnung) // BEDAV USC 22.07.15
        if (SalesInvLine_PT."Shipment No." = '') and
            (SalesInvLine_PT."Shipment Line No." = 0) and
            (SalesLine_PT."Return Receipt No." = '') and
            (SalesLine_PT.Type = SalesLine_PT.Type::Item) and
            (SalesLine_PT."Qty. to Invoice" <> 0)
        then
            if SalesShptLine_LT.Get(SalesLine_PT."Shipment No.", SalesLine_PT."Shipment Line No.") then begin
                SalesInvLine_PT."Shipment No." := SalesShptLine_LT."Document No.";
                SalesInvLine_PT."Shipment Line No." := SalesShptLine_LT."Line No.";
            end;

    end;

    procedure BeforeInsertCrMemoLineFromSalesLine_FN(var SalesCrMemoLine_PT: Record "Sales Cr.Memo Line"; SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header"; SalesLine_PT: Record "Sales Line")
    var
        ReturnRcptLine_LT: Record "Return Receipt Line";
    begin
        // beterna USC 01.02.2018
        // FN Felder füllen in Sales Cr. Memo Line
        if (SalesCrMemoLine_PT."Return Receipt No." = '') and
              (SalesCrMemoLine_PT."Return Receipt Line No." = 0) and
              (SalesLine_PT."Shipment No." = '') and
              (SalesLine_PT.Type = SalesLine_PT.Type::Item)  // Fashion IC (wg. Sachkontenrechnung)
            then
            if ReturnRcptLine_LT.Get(SalesLine_PT."Return Receipt No.", SalesLine_PT."Return Receipt Line No.") then begin
                SalesCrMemoLine_PT."Return Receipt No." := ReturnRcptLine_LT."Document No.";
                SalesCrMemoLine_PT."Return Receipt Line No." := ReturnRcptLine_LT."Line No.";
            end;
    end;

    procedure SetShippedNotInvoicedOnSalesShptHeader(SalesInvHdrNo_P: Code[20])
    var
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        SalesShipmentHeader_LTT: Record "Sales Shipment Header" temporary;
    begin
        // beterna SKe 07.05.2019
        // "Shipped Not Invoiced" auf Verkaufslieferung setzen
        if SalesInvHdrNo_P <> '' then
            SalesInvoiceHeader_LT.Get(SalesInvHdrNo_P)
        else
            exit;

        SalesInvoiceLine_LT.Reset();
        SalesInvoiceLine_LT.SetRange("Document No.", SalesInvoiceHeader_LT."No.");
        SalesInvoiceLine_LT.SetFilter("Shipment No.", '<>%1', '');
        if SalesInvoiceLine_LT.FindSet() then begin
            repeat
                if not SalesShipmentHeader_LTT.Get(SalesInvoiceLine_LT."Shipment No.") then begin
                    SalesShipmentHeader_LTT.Init();
                    SalesShipmentHeader_LTT."No." := SalesInvoiceLine_LT."Shipment No.";
                    SalesShipmentHeader_LTT.Insert();
                end;
            until SalesInvoiceLine_LT.Next() = 0;
            ModifySalesShpmtHeaders_FN(SalesShipmentHeader_LTT);
        end;
    end;

    local procedure ModifySalesShpmtHeaders_FN(var SalesShipmentHeader_PTT: Record "Sales Shipment Header" temporary)
    var
        SalesShptLine_LT: Record "Sales Shipment Line";
        SalesShptHeader_LT: Record "Sales Shipment Header";
    begin
        // beterna SKe 07.05.2019
        // "Shipped Not Invoiced" auf Verkaufslieferung setzen
        SalesShipmentHeader_PTT.Reset();
        if SalesShipmentHeader_PTT.FindSet() then
            repeat
                SalesShptLine_LT.Reset();
                SalesShptLine_LT.SetRange("Document No.", SalesShipmentHeader_PTT."No.");
                SalesShptLine_LT.SetFilter("Qty. Shipped Not Invoiced", '<>%1', 0);
                if SalesShptLine_LT.IsEmpty() then begin
                    SalesShptHeader_LT.Get(SalesShipmentHeader_PTT."No.");
                    if SalesShptHeader_LT."Shipped Not Invoiced" then begin
                        SalesShptHeader_LT.LockTable();
                        SalesShptHeader_LT."Shipped Not Invoiced" := false;
                        SalesShptHeader_LT.Modify();
                    end;
                end;
            until SalesShipmentHeader_PTT.Next() = 0;
    end;

    procedure CreateICOutboxTransaction(var SalesHeader: Record "Sales Header"; var SalesShipmentHeader: Record "Sales Shipment Header"; var SalesInvoiceHeader: Record "Sales Invoice Header"; var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; WhseShip: Boolean)
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        NotSupportedForDirectlyPostedOrdersErr: Label 'Intercompany posting is not supported for directly posted orders (ship/invoice). Please use a warehouse shipment document for posting.';
    begin
        // beterna SKe 26.06.2019
        // IC Outbox Transactions erstellen
        if SalesHeader."Document Type" in [SalesHeader."Document Type"::Order, SalesHeader."Document Type"::Invoice] then begin
            // IC für direkte Verkaufsauftragsbuchung (lief./fakt.) wird nicht unterstützt.
            if SalesHeader."Sell-to IC Partner Code" <> '' then
                if SalesHeader.Ship and SalesHeader.Invoice and (not WhseShip) and (SalesHeader."Document Type" = SalesHeader."Document Type"::Order) then
                    Error(NotSupportedForDirectlyPostedOrdersErr);

            if SalesHeader.Ship and not WhseShip then
                // VK-Lieferung ohne WA
                ICPostingMgt_LC.CreateSalesShpmtTrans(SalesShipmentHeader);
            if SalesHeader.Invoice then
                ICPostingMgt_LC.CreateSalesInvoiceTrans(SalesInvoiceHeader);
        end;
        if SalesHeader."Document Type" = SalesHeader."Document Type"::"Credit Memo" then
            if SalesHeader.Invoice then
                ICPostingMgt_LC.CreateSalesCrMemoTrans(SalesCrMemoHeader);

    end;

    procedure CheckICSourceNo(var SalesHeader_PT: Record "Sales Header")
    var
        ICPartner_LT: Record "IC Partner";
        CannotBeEmptyInErr: Label '''%1'' cannot be empty in ''%2'' ''%3''. Please check if the IC inbox transaction for document no. ''%4'' has been processed in the attached IC company ''%5''.', Comment = '%1 %2 %3 %4 %5';
    begin
        // beterna SKe 26.06.2019
        // IC: Prüfung auf "IC Source No."/Verarbeitung der IC Inbox
        if (SalesHeader_PT."Sell-to IC Partner Code" <> '') and (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::Order) then
            if SalesHeader_PT."IC Source No." = '' then begin
                ICPartner_LT.Get(SalesHeader_PT."Sell-to IC Partner Code");
                Error(CannotBeEmptyInErr, SalesHeader_PT.FieldCaption("IC Source No."),
                                SalesHeader_PT.TableCaption(),
                                SalesHeader_PT."No.",
                                SalesHeader_PT."No.",
                                ICPartner_LT."Inbox Details");
            end;
    end;

    procedure DeactivateSendICDocument(var SalesHeader: Record "Sales Header"; var ModifyHeader: Boolean; var IsHandled: Boolean)
    var
        ICSetup_LT: Record "IC Setup";
    begin
        // beterna SKe 26.06.2019
        // Cronus-Standard deaktivieren wenn Fashion IC genutzt wird
        if ICSetup_LT.Get() then
            IsHandled := ICSetup_LT."Use Fashion IC"
        else
            IsHandled := false;
    end;

    procedure DeactivateUpdateHandledICInboxTransaction(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        ICSetup_LT: Record "IC Setup";
    begin
        // beterna SKe 26.06.2019
        // Cronus-Standard deaktivieren wenn Fashion IC genutzt wird
        if ICSetup_LT.Get() then
            IsHandled := ICSetup_LT."Use Fashion IC"
        else
            IsHandled := false;
    end;
}

