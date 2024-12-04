/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079437 "BET FN Sales Posting Functions"
{
    // beterna SKe 15.04.2019 - erstellt (#11605).
    // beterna SKe 15.04.2019 - UpdateShippedNotInvoicedOnSalesShptHeader().
    // beterna SKe 24.04.2019 - FillFNFieldsInPostItemJnlLine_FN(), FillFNFieldsInInsertPurchRcptLine_FN(), InsertPurchRcptHeader().
    //                        - FillFNFieldsInInsertReturnReceiptLine_FN(), SetSuppressCommit_FN(), FillFNFieldsInInsertShipmentLine_FN()
    // beterna SKe 29.04.2019 - iveSalesDocumentOnDelete().
    // beterna CLI 14.05.2019 - FN-Ticket #1312 in Fkt. "BeforeInsertInvLineFromSalesLine_FN" eingearbeitet
    // beterna KWE 26.07.2019 - CheckBeforeSalesPost_FN() SalesHeaderFunctions verwendet

    Permissions =
                    tabledata "Sales Shipment Header" = rm,
                    tabledata "Return Receipt Header" = rm,
                    tabledata "Return Receipt Line" = r;


    /// <summary>
    /// CallSalesPostWithSupressedCommit.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    procedure CallSalesPostWithSupressedCommit(var SalesHeader: Record "Sales Header")
    var
        SalesPost: Codeunit "Sales-Post";
    begin
        // beterna SKe 24.04.2019
        // Buchung CU 80 ohne COMMIT.
        // is now done automatically by an event subcriber of C80
        SalesPost.Run(SalesHeader);
    end;

    /// <summary>
    /// SetSupressCommitSalesPost.
    /// </summary>
    /// <param name="SalesPost">VAR Codeunit "Sales-Post".</param>   
    [Obsolete('This is now done automatically by an event subcriber of C80. The procedure will be removed. ', '24.5')]
    procedure SetSupressCommitSalesPost(var SalesPost: Codeunit "Sales-Post")
    begin
        SalesPost.SetSuppressCommit(true);
    end;

    /// <summary>
    /// FilterEmptySalesLines.
    /// </summary>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <param name="SalesHeader">Record "Sales Header".</param>
    procedure FilterEmptySalesLines(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header")
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 15.04.2019 aus CU 80
        // Leere Zeilen abfiltern im Verkauf
        // TODO DAN: Macht die Abfrage tatsächlich Sinn oder lässt sich das an anderer Stelle besser lösen?
        //          Sobald eine Textzeile da ist, wird der Filter ohnehin nicht beachtet
        if (SalesHeader."Document Type" <> SalesHeader."Document Type"::Order) or SalesHeader.Receive or (not SalesHeader.Ship) then
            exit;

        if not SalesHeader."BET FN Transfer Customer" then // transfer customer orders are always posted with invoice-flag
            if SalesHeader.Invoice then
                exit;

        FashionSetup.Get();
        if FashionSetup."Filter empty lines (Sales)" and (not TextLinesExisting_FN(SalesHeader)) then
            SalesLine.SetFilter("Qty. to Ship", '<>%1', 0);
    end;

    /// <summary>
    /// TextLinesExisting_FN.
    /// </summary>
    /// <param name="SalesHeader">Record "Sales Header".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure TextLinesExisting_FN(SalesHeader: Record "Sales Header"): Boolean
    var
        SalesLine: Record "Sales Line";
    begin
        // beterna SKe 15.04.2019 aus CU 80
        // Prüft, ob Textzeile im Beleg enthalten ist
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::" ");
        exit(not SalesLine.IsEmpty());
    end;

    /// <summary>
    /// BeforeInsertShptHeaderFromSalesHeader_FN.
    /// </summary>
    /// <param name="SalesShptHeader">VAR Record "Sales Shipment Header".</param>
    /// <param name="SalesHeader">Record "Sales Header".</param>
    procedure BeforeInsertShptHeaderFromSalesHeader_FN(var SalesShptHeader: Record "Sales Shipment Header"; SalesHeader: Record "Sales Header")
    begin
        // beterna USC 01.02.2018
        SalesShptHeader."BET FN Invoice Discount Calcu" := SalesHeader."Invoice Discount Calculation";
        SalesShptHeader."BET FN Invoice Discount Value" := SalesHeader."Invoice Discount Value";

        if not SalesShptHeader."BET FN Transfer Customer" then
            SalesShptHeader."BET FN Shipped Not Invoiced" := true;
    end;

    /// <summary>
    /// FillFNFieldsInPostItemJnlLine_FN.
    /// </summary>
    /// <param name="ItemJournalLine">VAR Record "Item Journal Line".</param>
    /// <param name="SalesLine">Record "Sales Line".</param>
    procedure FillFNFieldsInPostItemJnlLine_FN(var ItemJournalLine: Record "Item Journal Line"; SalesLine: Record "Sales Line")
    begin
        // beterna SKe 24.04.2019
        //Fill fashion fields inPostItemJnlLine(). Ausgelagert aus CU80: statt "QtyToBeInvoiced" mit -"Invoiced Quantity".
        if ItemJournalLine."Invoiced Quantity" <> 0 then begin
            ItemJournalLine."BET FN Real Gs Sales Pr LCY" := SalesLine."BET FN Real Gs Sales Pr LCY";

            if ItemJournalLine."Invoiced Quantity" > 0 then
                ItemJournalLine."BET FN Discount Amount Gs LCY" := SalesLine."BET FN Discount Amount Gs LCY" / SalesLine.Quantity * ItemJournalLine."Invoiced Quantity"
            // BEDAV FD 03.08.15
            else
                ItemJournalLine."BET FN Discount Amount Gs LCY" := -(SalesLine."BET FN Discount Amount Gs LCY" / SalesLine.Quantity * ItemJournalLine."Invoiced Quantity");
            // BEDAV FD 03.08.15;
        end;
    end;

    /// <summary>
    /// FillFNFieldsInInsertPurchRcptLine_FN.
    /// </summary>
    /// <param name="PurchRcptHeader">Record "Purch. Rcpt. Header".</param>
    /// <param name="PurchOrderLine">Record "Purchase Line".</param>
    /// <param name="PurchRcptLine">VAR Record "Purch. Rcpt. Line".</param>
    procedure FillFNFieldsInInsertPurchRcptLine_FN(PurchRcptHeader: Record "Purch. Rcpt. Header"; PurchOrderLine: Record "Purchase Line"; var PurchRcptLine: Record "Purch. Rcpt. Line")
    begin
        // beterna SKe 24.04.2019
        //Fill fashion fields inInsertPurchRcptLine().
        if PurchRcptLine.Quantity <> 0 then
            PurchRcptLine."Item Charge Base Amount" := Round(PurchOrderLine."Line Amount" / PurchOrderLine.Quantity * PurchRcptLine.Quantity);
        PurchRcptLine."BET FN Currency Code Normal" := PurchRcptHeader."Currency Code";

    end;

    /// <summary>
    /// FillFNFieldsInInsertPurchRcptHeader_FN.
    /// </summary>
    /// <param name="PurchaseHeader">Record "Purchase Header".</param>
    /// <param name="SalesHeader">Record "Sales Header".</param>
    /// <param name="PurchRcptHeader">VAR Record "Purch. Rcpt. Header".</param>
    procedure FillFNFieldsInInsertPurchRcptHeader_FN(PurchaseHeader: Record "Purchase Header"; SalesHeader: Record "Sales Header"; var PurchRcptHeader: Record "Purch. Rcpt. Header")
    begin
        // beterna SKe 24.04.2019
        //Fill fashion fields inInsertPurchRcptHeader().
        PurchRcptHeader."BET FN Received Not Invoiced" := true;
    end;

    /// <summary>
    /// FillFNFieldsInInsertReturnReceiptLine_FN.
    /// </summary>
    /// <param name="ReturnRcptLine">VAR Record "Return Receipt Line".</param>
    /// <param name="ReturnRcptHeader">Record "Return Receipt Header".</param>
    /// <param name="SalesLine">Record "Sales Line".</param>
    procedure FillFNFieldsInInsertReturnReceiptLine_FN(var ReturnRcptLine: Record "Return Receipt Line"; ReturnRcptHeader: Record "Return Receipt Header"; SalesLine: Record "Sales Line")
    begin
        // beterna SKe 24.04.2019
        //Fill fashion fields inInsertReturnReceiptLine().
        ReturnRcptLine."BET FN Currency Code Normal" := ReturnRcptHeader."Currency Code";
    end;

    /// <summary>
    /// FillFNFieldsInInsertShipmentLine_FN.
    /// </summary>
    /// <param name="SalesShipmentLine">VAR Record "Sales Shipment Line".</param>
    /// <param name="SalesShipmentHeader">Record "Sales Shipment Header".</param>
    /// <param name="SalesLine">Record "Sales Line".</param>
    /// <param name="PostedWhseShipmentLine">Record "Posted Whse. Shipment Line".</param>
    procedure FillFNFieldsInInsertShipmentLine_FN(var SalesShipmentLine: Record "Sales Shipment Line"; SalesShipmentHeader: Record "Sales Shipment Header"; SalesLine: Record "Sales Line"; PostedWhseShipmentLine: Record "Posted Whse. Shipment Line")
    var
        SalesLine2: Record "Sales Line";
    begin
        // beterna SKe 24.04.2019
        //Fill fashion fields inInsertShipmentLine().
        SalesShipmentLine."BET FN Currency Code Normal" := SalesShipmentHeader."Currency Code";
        SalesShipmentLine."BET FN Amount LCY" := CalcAmountLCYSalesShptLine_FN(SalesLine, SalesShipmentLine);

        // Da in CU 80 der Amount angepasst wird, wird die ursprüngliche Sales Line verwendet. Ersetzt ehemalige SaveSalesLine_GTT-Programmierung.
        SalesLine2.Get(SalesLine."Document Type", SalesLine."Document No.", SalesLine."Line No.");
        SalesShipmentLine."BET FN Amount" := CalcAmountSalesShptLine_FN(SalesLine2, SalesShipmentLine);  // BEDAV SF 22.02.16

        SalesShipmentLine."BET FN Posted Whse Shpt No" := PostedWhseShipmentLine."No.";
        SalesShipmentLine."BET FN Posted Whse Shpt Ln No" := PostedWhseShipmentLine."Line No.";
    end;

    /// <summary>
    /// CalcAmountLCYSalesShptLine_FN.
    /// </summary>
    /// <param name="SalesLine">Record "Sales Line".</param>
    /// <param name="SalesShipmentLine">Record "Sales Shipment Line".</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure CalcAmountLCYSalesShptLine_FN(SalesLine: Record "Sales Line"; SalesShipmentLine: Record "Sales Shipment Line"): Decimal
    var
        UnitPriceLCY: Decimal;
    begin
        // beterna SKe 24.04.2019
        // aus CU 80
        UnitPriceLCY := 0;
        if SalesLine.Quantity <> 0 then
            UnitPriceLCY := SalesLine."BET FN Amount LCY" / SalesLine.Quantity;

        exit(Round(UnitPriceLCY * SalesShipmentLine.Quantity));
    end;

    /// <summary>
    /// CalcAmountSalesShptLine_FN.
    /// </summary>
    /// <param name="SalesLine">Record "Sales Line".</param>
    /// <param name="SalesShipmentLine">Record "Sales Shipment Line".</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure CalcAmountSalesShptLine_FN(SalesLine: Record "Sales Line"; SalesShipmentLine: Record "Sales Shipment Line"): Decimal
    var
        UnitPriceLCY: Decimal;
    begin
        // beterna SKe 24.04.2019
        // aus CU 80 - Fashion BEDAV SF 22.02.16
        UnitPriceLCY := 0;
        if SalesLine.Quantity <> 0 then
            UnitPriceLCY := SalesLine.Amount / SalesLine.Quantity;

        exit(Round(UnitPriceLCY * SalesShipmentLine.Quantity));
    end;

    /// <summary>
    /// FillFNFieldsInCreatePrepaymentLines_FN.
    /// </summary>
    /// <param name="TempPrepmtSalesLine">Temporary VAR Record "Sales Line".</param>
    /// <param name="TempSalesLine">Temporary VAR Record "Sales Line".</param>
    /// <param name="SalesHeader">Record "Sales Header".</param>
    procedure FillFNFieldsInCreatePrepaymentLines_FN(var TempPrepmtSalesLine: Record "Sales Line" temporary; var TempSalesLine: Record "Sales Line" temporary; SalesHeader: Record "Sales Header")
    begin
        // beterna SKe 25.04.2019
        //Fill fashion fields inCreatePrepaymentLines().
        if not SalesHeader."Compress Prepayment" then begin
            TempPrepmtSalesLine.Description := TempSalesLine.Description;
            TempPrepmtSalesLine."Description 2" := TempSalesLine."Description 2";
            TempPrepmtSalesLine."BET FN No 2" := TempSalesLine."BET FN No 2";
            TempPrepmtSalesLine."Variant Code" := TempSalesLine."Variant Code";
            TempPrepmtSalesLine."BET FN Size Run" := TempSalesLine."BET FN Size Run";
            TempPrepmtSalesLine."BET FN Size" := TempSalesLine."BET FN Size";
            TempPrepmtSalesLine."BET FN Colour" := TempSalesLine."BET FN Colour";
            TempPrepmtSalesLine."BET FN Colour Description" := TempSalesLine."BET FN Colour Description";
        end;
    end;

    /// <summary>
    /// InsertPrepaymentInfoSalesLine.
    /// </summary>
    /// <param name="TempPrepmtSalesLine">Temporary VAR Record "Sales Line".</param>
    /// <param name="TempSalesLine">Temporary VAR Record "Sales Line".</param>
    /// <param name="SalesHeader">Record "Sales Header".</param>
    procedure InsertPrepaymentInfoSalesLine(var TempPrepmtSalesLine: Record "Sales Line" temporary; var TempSalesLine: Record "Sales Line" temporary; SalesHeader: Record "Sales Header")
    var
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesShipmentHeader: Record "Sales Shipment Header";
        Language: Codeunit Language;
        InsertedFreeTextLine: Boolean;
        NextLineNo: Integer;
        WindowsLanguage: Integer;
        LessPrepaymentInvoiceTxt: Label 'less prepayment invoice';
        OrderNoTxt: Label 'Order No. %1:', Comment = '%1';
        PrepaymentInvoiceNoTxt: Label 'prepayment invoice no. %1', Comment = '%1';
    begin
        // beterna SKe 25.04.2019
        // Fügt eine extra Zeile mit Vorauszahlungsrechnungsnr. vor der ersten Prepayment Sales Line ein.
        // Ausgelagert aus COD80. Original BEDAV SF 16.03.16.
        if not InsertedFreeTextLine then begin
            WindowsLanguage := Language.GetLanguageIdOrDefault(SalesHeader."Language Code");
            TempPrepmtSalesLine.Init();
            TempPrepmtSalesLine."Document Type" := SalesHeader."Document Type";
            TempPrepmtSalesLine."Document No." := SalesHeader."No.";
            NextLineNo := 10000;
            TempPrepmtSalesLine."Line No." := NextLineNo;
            NextLineNo := NextLineNo + 10000;
            TempPrepmtSalesLine."System-Created Entry" := true;
            case WindowsLanguage of
                1031:
                    //DEU
                    TempPrepmtSalesLine.Description := StrSubstNo(OrderNoTxt);
                1033:
                    //ENU
                    TempPrepmtSalesLine.Description := StrSubstNo(LessPrepaymentInvoiceTxt);
                else
                    TempPrepmtSalesLine.Description := StrSubstNo(LessPrepaymentInvoiceTxt);
            end;
            TempPrepmtSalesLine.Insert();
            // wenn eindeutig, dann auch die Vorauszahlungsrechnung!
            if TempSalesLine."Shipment No." <> '' then
                if SalesShipmentHeader.Get(TempSalesLine."Shipment No.") and (SalesShipmentHeader."Order No." <> '') then begin
                    PostedWhseShipmentHeader.Get(TempSalesLine."BET FN Posted Whse Shpt No");
                    SalesInvoiceHeader.Reset();
                    SalesInvoiceHeader.SetCurrentKey("Prepayment Order No.", "Prepayment Invoice");
                    SalesInvoiceHeader.SetRange("Prepayment Invoice", true);
                    SalesInvoiceHeader.SetRange("Prepayment Order No.", SalesShipmentHeader."Order No.");
                    SalesInvoiceHeader.SetRange("BET FN Prepmt For Whse Shpt", PostedWhseShipmentHeader."Whse. Shipment No.");
                    if SalesInvoiceHeader.FindLast() then begin
                        TempPrepmtSalesLine.Init();
                        TempPrepmtSalesLine."Document Type" := SalesHeader."Document Type";
                        TempPrepmtSalesLine."Document No." := SalesHeader."No.";
                        TempPrepmtSalesLine."Line No." := NextLineNo;
                        NextLineNo := NextLineNo + 10000;
                        TempPrepmtSalesLine."System-Created Entry" := true;
                        case WindowsLanguage of
                            1031:
                                //DEU
                                TempPrepmtSalesLine.Description := StrSubstNo(OrderNoTxt, SalesInvoiceHeader."No.");
                            1033:
                                //ENU
                                TempPrepmtSalesLine.Description := StrSubstNo(PrepaymentInvoiceNoTxt, SalesInvoiceHeader."No.");
                            else
                                TempPrepmtSalesLine.Description := StrSubstNo(PrepaymentInvoiceNoTxt, SalesInvoiceHeader."No.");
                        end;
                        TempPrepmtSalesLine.Insert();
                    end;
                end;
            InsertedFreeTextLine := true;
        end;
    end;

    /// <summary>
    /// FillFNFieldsInInitAssocItemJnlLine_FN.
    /// </summary>
    /// <param name="ItemJournalLine">VAR Record "Item Journal Line".</param>
    /// <param name="PurchaseHeader">Record "Purchase Header".</param>
    /// <param name="PurchaseLine">Record "Purchase Line".</param>
    procedure FillFNFieldsInInitAssocItemJnlLine_FN(var ItemJournalLine: Record "Item Journal Line"; PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line")
    begin
        // beterna SKe 25.04.2019
        //Fill fashion fields inInitAssocItemJnlLine().
        //"Product Group Code" := PurchaseLine."Product Group Code";  // beterna CLI 09.12.2018
        ItemJournalLine."BET FN Colour" := PurchaseLine."BET FN Colour";
        ItemJournalLine."BET FN Statistic Colour Code" := PurchaseLine."BET FN Statistic Colour Code";
        // BEDAV USC 16.10.15
        ItemJournalLine."BET FN Size Run" := PurchaseLine."BET FN Size Run";
        ItemJournalLine."BET FN Size" := PurchaseLine."BET FN Size";
        ItemJournalLine."BET FN Identification Nos Type" := PurchaseLine."BET FN Identification Nos Type";
        ItemJournalLine."BET FN Gross Sales Price LCY" := PurchaseLine."BET FN Gross Sales Price LCY";
        ItemJournalLine."BET FN Valuation Price" := ItemJournalLine."BET FN Gross Sales Price LCY";
        ItemJournalLine."BET FN Label Price LCY" := PurchaseLine."BET FN Label Price LCY";
        ItemJournalLine."BET FN EAN Code" := PurchaseLine."BET FN EAN Code";
        ItemJournalLine."BET FN Season" := PurchaseLine."BET FN Season";
        ItemJournalLine."BET FN Order Season" := PurchaseLine."BET FN Order Season";
        ItemJournalLine."BET FN Brand" := PurchaseLine."BET FN Brand";
        ItemJournalLine."BET FN Division" := PurchaseLine."BET FN Division";
        ItemJournalLine."BET FN Main Waregroup" := PurchaseLine."BET FN Main Waregroup";
        ItemJournalLine."BET FN Campaign No" := PurchaseLine."BET FN Campaign No";
        ItemJournalLine."BET FN Label Type" := PurchaseLine."BET FN Label Type";
#pragma warning disable AL0432
        ItemJournalLine."BET FN Vendor Item No" := CopyStr(PurchaseLine."Vendor Item No.", 1, MaxStrLen(ItemJournalLine."BET FN Vendor Item No"));
#pragma warning restore AL0432
        ItemJournalLine."BET FN Vendor Item No 50" := PurchaseLine."Vendor Item No.";
        ItemJournalLine."BET FN Vendor No" := PurchaseLine."Buy-from Vendor No.";
        ItemJournalLine."BET FN Source Document No" := PurchaseLine."Document No.";
        ItemJournalLine."BET FN Source Purchaser Code" := PurchaseHeader."Purchaser Code";
        ItemJournalLine."BET FN Order Type Variable" := PurchaseLine."BET FN Order Type Variable";
        ItemJournalLine."BET FN Purchase Type" := PurchaseLine."BET FN Purchase Type";
        ItemJournalLine."BET FN Sales Zone" := PurchaseLine."BET FN Sales Zone";
        ItemJournalLine."BET FN FDim1" := PurchaseLine."BET FN FDim1";
        ItemJournalLine."BET FN FDim2" := PurchaseLine."BET FN FDim2";
        ItemJournalLine."BET FN FDim3" := PurchaseLine."BET FN FDim3";
        ItemJournalLine."BET FN FDim4" := PurchaseLine."BET FN FDim4";
        ItemJournalLine."BET FN FDim5" := PurchaseLine."BET FN FDim5";
        ItemJournalLine."BET FN FDim6" := PurchaseLine."BET FN FDim6";
        ItemJournalLine."BET FN FDim7" := PurchaseLine."BET FN FDim7";
        ItemJournalLine."BET FN FDim8" := PurchaseLine."BET FN FDim8";
        ItemJournalLine."BET FN FDim9" := PurchaseLine."BET FN FDim9";
        ItemJournalLine."BET FN FDim10" := PurchaseLine."BET FN FDim10";
        ItemJournalLine."BET FN VAT Bus Posting Gr Pr" := PurchaseLine."VAT Bus. Posting Group";

    end;

    /// <summary>
    /// CheckSalesCrMemoCreation.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    /// <param name="ReturnReceiptHeader">VAR Record "Return Receipt Header".</param>
    procedure CheckSalesCrMemoCreation(var SalesHeader: Record "Sales Header"; var ReturnReceiptHeader: Record "Return Receipt Header")
    begin
        // beterna SKe 25.04.2019
        // Erstellung einer Verkaufsgutschrift aus Rücksendung. Ausgelagert aus COD80.
        if (SalesHeader."Document Type" = SalesHeader."Document Type"::"Return Order") and
                SalesHeader.Receive and
                not SalesHeader.Invoice
            then
            CreateSalesCrMemo_FN(ReturnReceiptHeader);
    end;

    /// <summary>
    /// CreateSalesCrMemo_FN.
    /// </summary>
    /// <param name="ReturnRecHeader">Record "Return Receipt Header".</param>
    procedure CreateSalesCrMemo_FN(ReturnRecHeader: Record "Return Receipt Header")
    var
        ReturnRecLine: Record "Return Receipt Line";
        SalesHeader: Record "Sales Header";
        SalesGetReceipts: Codeunit "Sales-Get Return Receipts";
        Notification: Notification;
        SalesCreditMemoCreatedTxt: Label 'Sales Credit Memo %1 created.', Comment = '%1';
        IsHandled: Boolean;
    begin
        OnBeforeCreateSalesCrMemo_FN(ReturnRecHeader, IsHandled);
        if IsHandled then
            exit;
        // beterna SKe 25.04.2019
        // Erstellung einer Verkaufsgutschrift aus Rücksendung. Ausgelagert aus COD80.
        if ReturnRecHeader."BET FN Intercompany Source No" <> '' then
            exit;

        // beterna CLI 07.05.2020 #1355...
        if ReturnRecHeader."BET FN Source Type" in [Database::"BET FN IN SLSRPT Header", Database::"BET FN IN INVRPT Header"] then
            exit;
        // ...beterna CLI 07.05.2020

        SalesHeader.Reset();
        SalesHeader.Init();
        SalesHeader."Document Type" := SalesHeader."Document Type"::"Credit Memo";
        SalesHeader."No." := '';
        SalesHeader.Insert(true);

        // beterna CLI 16.04.2019 #1285...
        // SalesHeader.Validate("Posting Date", ReturnRecHeader."Posting Date");
        SalesHeader.Validate("Sell-to Customer No.", ReturnRecHeader."Sell-to Customer No.");
        SalesHeader.Validate("Posting Date", ReturnRecHeader."Posting Date");
        // ...beterna CLI 16.04.2019
        SalesHeader.Validate("Currency Code", ReturnRecHeader."Currency Code");
        SalesHeader.Validate("Currency Factor", ReturnRecHeader."Currency Factor");

        SalesHeader."Sell-to Customer Name" := ReturnRecHeader."Sell-to Customer Name";
        SalesHeader."Sell-to Customer Name 2" := ReturnRecHeader."Sell-to Customer Name 2";
        SalesHeader."Sell-to Address" := ReturnRecHeader."Sell-to Address";
        SalesHeader."Sell-to Address 2" := ReturnRecHeader."Sell-to Address 2";
        SalesHeader."Sell-to City" := ReturnRecHeader."Sell-to City";
        SalesHeader."Sell-to Contact" := ReturnRecHeader."Sell-to Contact";
        SalesHeader."Sell-to Post Code" := ReturnRecHeader."Sell-to Post Code";
        SalesHeader."Sell-to County" := ReturnRecHeader."Sell-to County";
        SalesHeader."Sell-to Country/Region Code" := ReturnRecHeader."Sell-to Country/Region Code";
        SalesHeader."External Document No." := ReturnRecHeader."External Document No.";

        OnCreateSalesCrMemo_FNBeforeModifySalesHeader(SalesHeader, ReturnRecHeader);

        SalesHeader.Modify();

        ReturnRecLine.Reset();
        ReturnRecLine.SetRange("Document No.", ReturnRecHeader."No.");
        ReturnRecLine.SetFilter("Return Qty. Rcd. Not Invd.", '<>%1', 0);
        if ReturnRecLine.Find('-') then begin
            Clear(SalesGetReceipts);
            SalesGetReceipts.SetSalesHeader(SalesHeader);
            SalesGetReceipts.CreateInvLines(ReturnRecLine);

            Notification.Message := StrSubstNo(SalesCreditMemoCreatedTxt, SalesHeader."No.");
            Notification.Scope := NotificationScope::LocalScope;
            Notification.Send();
        end;
    end;

    /// <summary>
    /// ArchiveSalesDocumentOnDelete.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    /// <param name="SkipDelete">Boolean.</param>
    procedure ArchiveSalesDocumentOnDelete(var SalesHeader: Record "Sales Header"; var SkipDelete: Boolean)
    var
        SalesSetup: Record "Sales & Receivables Setup";
        ArchiveManagement: Codeunit ArchiveManagement;
    begin
        // beterna SKe 29.04.2019
        // Archivieren von Verkaufsauftrag/Verkaufsreklamation beim Löschen der Belege
        if SkipDelete then
            exit;

        SalesSetup.Get();

        if (SalesSetup."Archive Orders" or SalesSetup."Archive Return Orders") and
                (SalesHeader."Document Type" in [SalesHeader."Document Type"::Order, SalesHeader."Document Type"::"Return Order"])  // BEDAV THK 26.03.14
            then
            ArchiveManagement.StoreSalesDocument(SalesHeader, false);
    end;

    /// <summary>
    /// SetEverythingInvoicedBeforeFinalizePosting.
    /// </summary>
    /// <param name="EverythingInvoiced">VAR Boolean.</param>
    procedure SetEverythingInvoicedBeforeFinalizePosting(var EverythingInvoiced: Boolean)
    begin
        // beterna SKe 29.04.2019
        // ausgelagert aus CU80
        EverythingInvoiced := false;
    end;

    /// <summary>
    /// FillFNFieldsInCopyFromSalesLine.
    /// </summary>
    /// <param name="ItemJnlLine">VAR Record "Item Journal Line".</param>
    /// <param name="SalesLine">Record "Sales Line".</param>
    procedure FillFNFieldsInCopyFromSalesLine(var ItemJnlLine: Record "Item Journal Line"; SalesLine: Record "Sales Line")
    var
        BEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
        // beterna SKe 06.05.2019
        //Fill fashion fields inInitAssocItemJnlLine().
        BEWarehouseSetup.Get();
        if BEWarehouseSetup."Fashion Whse. Entry Posting" then begin
            ItemJnlLine."BET FN Warehouse Source Type" := Database::"Sales Line";
            ItemJnlLine."BET FN Warehouse Source Subt" := SalesLine."Document Type".AsInteger();
            ItemJnlLine."BET FN Warehouse Source No" := SalesLine."Document No.";
            ItemJnlLine."BET FN Warehouse Source Ln No" := SalesLine."Line No.";
            ItemJnlLine."BET FN Warehouse Src Subl No" := 0;
            case SalesLine."Document Type" of
                SalesLine."Document Type"::Order:
                    ItemJnlLine."BET FN Warehouse Source Doc" := ItemJnlLine."BET FN Warehouse Source Doc"::"S. Order";
                SalesLine."Document Type"::Invoice:
                    ItemJnlLine."BET FN Warehouse Source Doc" := ItemJnlLine."BET FN Warehouse Source Doc"::"S. Invoice";
                SalesLine."Document Type"::"Credit Memo":
                    ItemJnlLine."BET FN Warehouse Source Doc" := ItemJnlLine."BET FN Warehouse Source Doc"::"S. Credit Memo";
                SalesLine."Document Type"::"Return Order":
                    ItemJnlLine."BET FN Warehouse Source Doc" := ItemJnlLine."BET FN Warehouse Source Doc"::"S. Return Order";
            end;
        end;
    end;

    /// <summary>
    /// CheckBeforeSalesPost_FN.
    /// </summary>
    /// <param name="SalesHeader">Record "Sales Header".</param>
    procedure CheckBeforeSalesPost_FN(SalesHeader: Record "Sales Header")
    var
        SalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
        OnlyForOrderAndReturnOrderErr: Label 'Transfercustomer only for Order and Return Order.';
    begin
        CheckAgent_FN(SalesHeader);
        CheckReturnReason_FN(SalesHeader);
        // BEDAV SF 26.02.16...
        if (SalesHeader."Document Type" = SalesHeader."Document Type"::Invoice) and SalesHeader."BET FN Need Freight Cost Check" then
            SalesHeader.TestField(SalesHeader."BET FN Freight Cost Checked", true);
        // ...BEDAV SF 26.02.16
        // TransferCustomer
        if SalesHeader."BET FN Transfer Customer" then
            if not (SalesHeader."Document Type" in [SalesHeader."Document Type"::Order, SalesHeader."Document Type"::"Return Order"]) then
                Error(OnlyForOrderAndReturnOrderErr);
        SalesHeaderFunctions.CheckSalesInvoiceOrCRMemoItemWithoutShipment_FN(SalesHeader);  // BEDAV FL 23.02.16
    end;

    /// <summary>
    /// CheckAgent_FN.
    /// </summary>
    /// <param name="SalesHeader">Record "Sales Header".</param>
    procedure CheckAgent_FN(SalesHeader: Record "Sales Header")
    // var
    //     SalesLine: Record "Sales Line";
    //     Text001: Label 'In Document %1 exists line %2 without agent.';
    begin
        // Prüfen, ob in allen Zeilen ein Vertreter angegeben ist.
        exit;
        // SalesLine.Reset();
        // SalesLine.SetCurrentKey("Document No.", "Line No.", "Document Type");
        // SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        // SalesLine.SetRange("Document No.", SalesHeader."No.");
        // SalesLine.SetRange(Type, SalesLine.Type::Item);
        // SalesLine.SetFilter("No.", '<>%1', '');
        // SalesLine.SetRange("Agent No.", '');
        // if not SalesLine.IsEmpty() then begin
        //     SalesLine.FindFirst();
        //     Error(Text001, SalesHeader."No.", SalesLine."Line No.");
        // end;
    end;

    /// <summary>
    /// CheckReturnReason_FN.
    /// </summary>
    /// <param name="SalesHeader">Record "Sales Header".</param>
    procedure CheckReturnReason_FN(SalesHeader: Record "Sales Header")
    var
        FashionSetup: Record "BET FN Fashion Setup";
        SalesLine: Record "Sales Line";
        LinesExistWithoutReturnReasonCodeErr: Label 'Lines are existing without return reason code.';
    begin
        // Prüfen, ob in allen Zeilen ein Reklacode angegeben ist.
        if not (SalesHeader."Document Type" in [SalesHeader."Document Type"::"Return Order",
                                                   SalesHeader."Document Type"::"Credit Memo"])
        then
            exit;

        FashionSetup.Get();
        if not FashionSetup."Check Sales Doc. Ret. Reason" then
            exit;

        if SkipCheckReleaseRestrictions then
            exit;

        SalesLine.Reset();
        SalesLine.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetFilter("No.", '<>%1', '');
        SalesLine.SetFilter("Return Reason Code", '=%1', '');
        OnCheckReturnReasonFNOnBeforeSlsLneIsEmpty(SalesLine);
        if not SalesLine.IsEmpty() then
            Error(LinesExistWithoutReturnReasonCodeErr);
    end;

    /// <summary>
    /// BeforeInsertInvLineFromSalesLine_FN.
    /// </summary>
    /// <param name="SalesInvLine">VAR Record "Sales Invoice Line".</param>
    /// <param name="SalesInvHeader">Record "Sales Invoice Header".</param>
    /// <param name="SalesLine">Record "Sales Line".</param>
    procedure BeforeInsertInvLineFromSalesLine_FN(var SalesInvLine: Record "Sales Invoice Line"; SalesInvHeader: Record "Sales Invoice Header"; SalesLine: Record "Sales Line")
    var
        SalesShptLine_LT: Record "Sales Shipment Line";
    begin
        // beterna CLI 14.05.19
        // statt:
        // // beterna USC 01.02.2018
        // // FN Felder füllen in Sales Inv Line
        // WITH SalesInvLine do begin
        //  "Currency Code" := SalesInvHeader."Currency Code";
        //
        //  // BEDAV USC 29.12.16 (#801)...
        //  // Lieferungsnr. füllen wenn Artikel in Rechnung eingetragen u. nicht Lief.zeilen holen...
        //  if ("Shipment No." = '') and
        //      ("Shipment Line No." = 0) and
        //      (SalesLine."Return Receipt No." = '') and
        //      (SalesLine.Type = SalesLine.Type::Item) and  // [intercompany] (wg. Sachkontenrechnung)
        //      (SalesLine."Qty. to Invoice" <> 0)  // BEDAV USC 22.07.15
        //  then begin
        //    if SalesShptLine_LT.Get("Shipment No.","Shipment Line No.") then begin
        //      "Shipment No." := SalesShptLine_LT."Document No.";
        //      "Shipment Line No." := SalesShptLine_LT."Line No.";
        //    end;
        //  end;
        // end;
        SalesInvLine."BET FN Currency Code" := SalesInvHeader."Currency Code";
        // BEDAV USC 29.12.16 (#801)...
        // Lieferungsnr. füllen wenn Artikel in Rechnung eingetragen u. nicht Lief.zeilen holen...
        // [intercompany] (wg. Sachkontenrechnung) // BEDAV USC 22.07.15
        if (SalesInvLine."Shipment No." = '') and
            (SalesInvLine."Shipment Line No." = 0) and
            (SalesLine."Return Receipt No." = '') and
            (SalesLine.Type = SalesLine.Type::Item) and
            (SalesLine."Qty. to Invoice" <> 0)
        then
            if SalesShptLine_LT.Get(SalesLine."Shipment No.", SalesLine."Shipment Line No.") then begin
                SalesInvLine."Shipment No." := SalesShptLine_LT."Document No.";
                SalesInvLine."Shipment Line No." := SalesShptLine_LT."Line No.";
            end;

    end;

    /// <summary>
    /// BeforeInsertCrMemoLineFromSalesLine_FN.
    /// </summary>
    /// <param name="SalesCrMemoLine">VAR Record "Sales Cr.Memo Line".</param>
    /// <param name="SalesCrMemoHeader">Record "Sales Cr.Memo Header".</param>
    /// <param name="SalesLine">Record "Sales Line".</param>
    procedure BeforeInsertCrMemoLineFromSalesLine_FN(var SalesCrMemoLine: Record "Sales Cr.Memo Line"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesLine: Record "Sales Line")
    var
        ReturnRcptLine: Record "Return Receipt Line";
    begin
        // beterna USC 01.02.2018
        // FN Felder füllen in Sales Cr. Memo Line
        if (SalesCrMemoLine."Return Receipt No." = '') and
              (SalesCrMemoLine."Return Receipt Line No." = 0) and
              (SalesLine."Shipment No." = '') and
              (SalesLine.Type = SalesLine.Type::Item)  // [intercompany] (wg. Sachkontenrechnung)
            then
            if ReturnRcptLine.Get(SalesLine."Return Receipt No.", SalesLine."Return Receipt Line No.") then begin
                SalesCrMemoLine."Return Receipt No." := ReturnRcptLine."Document No.";
                SalesCrMemoLine."Return Receipt Line No." := ReturnRcptLine."Line No.";
            end;
    end;

    /// <summary>
    /// SetShippedNotInvoicedOnSalesShptHeader.
    /// </summary>
    /// <param name="SalesShptHdrNo">Code[20].</param>
    /// <param name="SalesInvHdrNo">Code[20].</param>
    procedure SetShippedNotInvoicedOnSalesShptHeader(SalesShptHdrNo: Code[20]; SalesInvHdrNo: Code[20])
    var
        SalesInvoiceLine: Record "Sales Invoice Line";
        TempSalesShipmentHeader: Record "Sales Shipment Header" temporary;
    begin
        // beterna SKe 07.05.2019
        // "Shipped Not Invoiced" auf Verkaufslieferung setzen
        if SalesInvHdrNo = '' then
            exit;

        if (SalesShptHdrNo <> '') then
            // Direkte Buchung eines VK-Auftrags mit Liefern & Fakturieren
            SetShippedNotInvoicedOnSalesShpmtHeader(SalesShptHdrNo, false);
        // Buchung VK-Rechnung mit "Lieferzeilen holen" -> Shipment No ist in VK-Rechnungszeilen gefüllt
        SalesInvoiceLine.Reset();
        SalesInvoiceLine.SetRange("Document No.", SalesInvHdrNo);
        SalesInvoiceLine.SetFilter("Shipment No.", '<>%1&<>%2', SalesShptHdrNo, '');
        if SalesInvoiceLine.FindSet() then begin
            repeat
                if not TempSalesShipmentHeader.Get(SalesInvoiceLine."Shipment No.") then begin
                    TempSalesShipmentHeader.Init();
                    TempSalesShipmentHeader."No." := SalesInvoiceLine."Shipment No.";
                    TempSalesShipmentHeader.Insert();
                end;
            until SalesInvoiceLine.Next() = 0;
            ModifySalesShpmtHeaders_FN(TempSalesShipmentHeader);
        end;
    end;

    local procedure ModifySalesShpmtHeaders_FN(var TempSalesShipmentHeader: Record "Sales Shipment Header" temporary)
    var
        SalesShptLine: Record "Sales Shipment Line";
    begin
        // beterna SKe 07.05.2019
        // "Shipped Not Invoiced" auf Verkaufslieferungen setzen
        TempSalesShipmentHeader.Reset();
        if TempSalesShipmentHeader.FindSet() then
            repeat
                SalesShptLine.Reset();
                SalesShptLine.SetRange("Document No.", TempSalesShipmentHeader."No.");
                SalesShptLine.SetFilter("Qty. Shipped Not Invoiced", '<>%1', 0);
                if SalesShptLine.IsEmpty() then
                    SetShippedNotInvoicedOnSalesShpmtHeader(TempSalesShipmentHeader."No.", false);
            until TempSalesShipmentHeader.Next() = 0;
    end;

    /// <summary>
    /// Sets "Shipped Not Invoiced" on a Sales Shipment Header.
    /// </summary>
    /// <param name="SalesShptHdrNo"></param>
    /// <param name="ShippedNotInvoiced">Boolean.</param>
    procedure SetShippedNotInvoicedOnSalesShpmtHeader(SalesShptHdrNo: Code[20]; ShippedNotInvoiced: Boolean)
    var
        // SalesShptLine_LT: Record "Sales Shipment Line"; Not needed
        SalesShptHeader: Record "Sales Shipment Header";
    begin
        // "Shipped Not Invoiced" auf Verkaufslieferung setzen
        SalesShptHeader.LockTable();
        SalesShptHeader.Get(SalesShptHdrNo);
        if SalesShptHeader."BET FN Shipped Not Invoiced" <> ShippedNotInvoiced then begin
            SalesShptHeader."BET FN Shipped Not Invoiced" := ShippedNotInvoiced;
            SalesShptHeader.Modify();
        end;
    end;

    internal procedure SetReturnedNotCreditedOnReturnReceiptHeader(ReturnReceiptHeaderNo: Code[20]; SalesCreditMemoHeaderNo: Code[20])
    var
        ReturnReceiptHeader: Record "Return Receipt Header";
        TempReturnReceiptHeader: Record "Return Receipt Header" temporary;
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        IsFromCreditMemo: Boolean;
    begin
        // Verwendung Event Subscriber für OnAfterPostSalesDoc CU 80
        // Buchung VK-Rücksendung aus Reklamation oder aus Gutschrift
        if SalesCreditMemoHeaderNo = '' then
            exit;

        if (SalesCreditMemoHeaderNo <> '') and (ReturnReceiptHeaderNo <> '') then
            // Direkte Buchung aus Reklamation
            SetReturnedNotCredited(ReturnReceiptHeaderNo, false)
        else begin
            SalesCrMemoLine.Reset();
            SalesCrMemoLine.SetCurrentKey("Document No.", "Line No.");
            SalesCrMemoLine.SetRange("Document No.", SalesCreditMemoHeaderNo);
            SalesCrMemoLine.SetFilter("Order No.", '<>%1', ''); // Nur fakturieren in Reklamation
            if SalesCrMemoLine.IsEmpty() then begin
                // Aus Gutschrift
                SalesCrMemoLine.SetCurrentKey("Order No.", "Order Line No.");
                SalesCrMemoLine.SetRange("Order No.");
                SalesCrMemoLine.SetFilter("Return Receipt No.", '<>%1', '');
                IsFromCreditMemo := true;
            end;
            if SalesCrMemoLine.FindSet() then begin
                if TempReturnReceiptHeader.IsTemporary() then
                    TempReturnReceiptHeader.DeleteAll()
                else
                    Error('TempReturnReceiptHeader nicht temporär');

                repeat
                    ReturnReceiptHeader.Reset();
                    ReturnReceiptHeader.SetCurrentKey("Return Order No.");
                    if IsFromCreditMemo then
                        ReturnReceiptHeader.SetRange("No.", SalesCrMemoLine."Return Receipt No.")
                    else
                        ReturnReceiptHeader.SetRange("Return Order No.", SalesCrMemoLine."Order No.");
                    if ReturnReceiptHeader.FindFirst() then
                        if not TempReturnReceiptHeader.Get(ReturnReceiptHeader."No.") then begin
                            TempReturnReceiptHeader.Init();
                            ;
                            TempReturnReceiptHeader."No." := ReturnReceiptHeader."No.";
                            TempReturnReceiptHeader.Insert();
                        end;
                until SalesCrMemoLine.Next() = 0;
                SetReturnedNotCreditedOnReturnReceiptHeaders(TempReturnReceiptHeader, IsFromCreditMemo);
            end;
        end;
    end;

    local procedure SetReturnedNotCreditedOnReturnReceiptHeaders(var TempReturnReceiptHeader: Record "Return Receipt Header" temporary; IsFromCreditMemo: Boolean);
    var
        ReturnReceiptLine: Record "Return Receipt Line";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        ReturnedNotCredited: Boolean;
    begin
        TempReturnReceiptHeader.Reset();
        if TempReturnReceiptHeader.FindSet() then
            repeat
                ReturnReceiptLine.Reset();
                ReturnReceiptLine.SetCurrentKey("Document No.", "Line No.");
                ReturnReceiptLine.SetRange("Document No.", TempReturnReceiptHeader."No.");
                if ReturnReceiptLine.FindSet() then
                    repeat
                        ReturnedNotCredited := true;
                        SalesCrMemoLine.Reset();
                        if IsFromCreditMemo then begin
                            SalesCrMemoLine.SetCurrentKey("Return Receipt No.", "Return Receipt Line No.");
                            SalesCrMemoLine.SetRange("Return Receipt No.", ReturnReceiptLine."Document No.");
                            SalesCrMemoLine.SetRange("Return Receipt Line No.", ReturnReceiptLine."Line No.");
                            SalesCrMemoLine.SetRange(Quantity, ReturnReceiptLine.Quantity);
                        end else begin
                            SalesCrMemoLine.SetCurrentKey("Order No.", "Order Line No.");
                            SalesCrMemoLine.SetRange("Order No.", ReturnReceiptLine."Return Order No.");
                            SalesCrMemoLine.SetRange("Order Line No.", ReturnReceiptLine."Return Order Line No.");
                            SalesCrMemoLine.SetRange(Quantity, ReturnReceiptLine.Quantity);
                        end;
                        if not SalesCrMemoLine.IsEmpty() then
                            ReturnedNotCredited := false;
                    until (ReturnReceiptLine.Next() = 0) or (ReturnedNotCredited = true);
                SetReturnedNotCredited(TempReturnReceiptHeader."No.", ReturnedNotCredited);
            until TempReturnReceiptHeader.Next() = 0;
    end;

    /// <summary>
    /// SetReturnedNotCredited.
    /// </summary>
    /// <param name="ReturnReceiptHeaderNo">Code[20].</param>
    /// <param name="ReturnedNotCredited">Boolean.</param>
    procedure SetReturnedNotCredited(ReturnReceiptHeaderNo: Code[20]; ReturnedNotCredited: Boolean);
    var
        ReturnReceiptHeader: Record "Return Receipt Header";
    begin
        if ReturnReceiptHeader.Get(ReturnReceiptHeaderNo) then
            if ReturnReceiptHeader."BET FN Returned Not Credited" <> ReturnedNotCredited then begin
                ReturnReceiptHeader."BET FN Returned Not Credited" := ReturnedNotCredited;
                ReturnReceiptHeader.Modify();
            end;
    end;


    /// <summary>
    /// SetReturnedNotCreditedNotInsertedYet.
    /// </summary>
    /// <param name="ReturnReceiptHeader">VAR Record "Return Receipt Header".</param>
    /// <param name="ReturnedNotCredited">Boolean.</param>
    procedure SetReturnedNotCreditedNotInsertedYet(var ReturnReceiptHeader: Record "Return Receipt Header"; ReturnedNotCredited: Boolean);
    begin
        // beterna JK OW 12.04.2022 - #4770
        ReturnReceiptHeader."BET FN Returned Not Credited" := ReturnedNotCredited;
    end;

    /// <summary>
    /// SetSkipCheckReleaseRestrictions.
    /// </summary>
    /// <param name="SkipCheckReleaseRestrictionsParam">Boolean.</param>
    procedure SetSkipCheckReleaseRestrictions(SkipCheckReleaseRestrictionsParam: Boolean)
    begin
        SkipCheckReleaseRestrictions := SkipCheckReleaseRestrictionsParam;
    end;

    /// <summary>
    /// ShowNoSuppressCommitError.
    /// </summary>
    /// <param name="SuppressCommit">Boolean.</param>
    procedure ShowNoSuppressCommitError(SuppressCommit: Boolean)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        NoSuppressCommitErr: Label 'The sales posting codeunit must be called with SuppressCommit set to true.';
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Suppress Commit" then
            exit;
        // [fn-core] Show error if cronus posting codeunit is used without suppress commit.
        if not SuppressCommit then
            Error(NoSuppressCommitErr);
    end;

    /// <summary>
    /// suppress commit if set up so in the be-fashion setup
    /// </summary>
    /// <param name="SuppressCommit">gets the value true if the commit should be suppressed, otherwise the value won't be changed</param>
    procedure SuppressCommit(var SuppressCommit: Boolean)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        if not BETFNFashionSetup."Suppress Commit" then
            exit;   // use default value

        SuppressCommit := true;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateSalesCrMemo_FNBeforeModifySalesHeader(var SalesHeader: Record "Sales Header"; ReturnReceiptHeader_PT: Record "Return Receipt Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckReturnReasonFNOnBeforeSlsLneIsEmpty(var SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesCrMemo_FN(ReturnRecHeader: Record "Return Receipt Header"; var IsHandled: Boolean)
    begin
    end;

    var
        SkipCheckReleaseRestrictions: Boolean;
}

