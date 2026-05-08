/// <summary>
/// Codeunit BET FN C5760WhsePostRc Man EH (ID 5079319).
/// </summary>
codeunit 5079319 "BET FN C5760WhsePostRc Man EH"
{
    EventSubscriberInstance = Manual;
    Access = Public;
    Permissions = tabledata "BET FN Advice Header" = r,
                      tabledata "BET FN Advice Line" = rm,
                      tabledata "BET FN BE Warehouse Setup" = r,
                      tabledata "Item Journal Line" = r,
                      tabledata "Item Tracking Setup" = r,
                      tabledata "Item Unit of Measure" = r,
                      tabledata "Location" = r,
                      tabledata "Posted Whse. Receipt Header" = r,
                      tabledata "Posted Whse. Receipt Line" = r,
                      tabledata "Purch. Rcpt. Header" = ri,
                      tabledata "Purch. Rcpt. Line" = r,
                      tabledata "Purchase Header" = rmi,
                      tabledata "Source Code Setup" = r,
                      tabledata "Warehouse Journal Line" = rid,
                      tabledata "Warehouse Receipt Header" = r,
                      tabledata "Warehouse Receipt Line" = r,
                      tabledata "Whse. Item Entry Relation" = rid;

    /// <summary>
    /// SetCreateInvoice.
    /// </summary>
    /// <param name="NewCreateInvoice">Boolean.</param>
    procedure SetCreateInvoice(NewCreateInvoice: Boolean)
    begin
        CreateInvoice := NewCreateInvoice;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforeRun, '', false, false)]
    local procedure OnBeforeRun(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; var SuppressCommit: Boolean)
    begin
        ClearWhseJnlBuffer();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnCodeOnAfterGetWhseRcptHeader, '', false, false)]
    local procedure OnCodeOnAfterGetWarehouseReceiptHeader(var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    begin
        FashionChecks(WarehouseReceiptHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnAfterCode, '', true, true)]
    local procedure OnAfterCode(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; WarehouseReceiptLine: Record "Warehouse Receipt Line")
    begin
        ProcessAfterPosting(WarehouseReceiptHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforePostWhseJnlLine, '', false, false)]
    local procedure OnBeforePostWhseJnlLine_FN(var PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header"; var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; var WhseReceiptLine: Record "Warehouse Receipt Line"; var TempTrackingSpecification: Record "Tracking Specification" temporary; var IsHandled: Boolean)
    begin
        // [general-whs] Nachgelagerte Lagerplatzpostenbuchung.
        FashionWhsePostingForWhseReceive(PostedWhseReceiptHeader, PostedWhseReceiptLine, WhseReceiptLine, TempTrackingSpecification, IsHandled);
    end;

    local procedure ClearWhseJnlBuffer()
    begin
        if not TempWarehouseJournalLineGlobal.IsTemporary() then
            Error(RecordIsNotTemporaryErr, 'TempWarehouseJournalLine', 'ClearWhseJnlBuffer');

        TempWarehouseJournalLineGlobal.Reset();
        TempWarehouseJournalLineGlobal.DeleteAll();
    end;

    /// <summary>
    /// Fashion Prüfungen vor Buchung.
    /// </summary>
    /// <param name="WarehouseReceiptHeader">Warehouse receipt header to validate before posting.</param>
    local procedure FashionChecks(var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    var
        BETFNLabelPrintJobMgt: Codeunit "BET FN Label Print Job Mgt";
        CannotBeErr: Label 'cannot be %1', Comment = '%1';
    begin
        // [quality-check] [advice]
        CheckQty2Quality(WarehouseReceiptHeader);

        if WarehouseReceiptHeader."BET FN Source Type" = Database::"Purchase Line" then begin
            WarehouseReceiptHeader.TestField("Vendor Shipment No.");

            if CreateInvoice then
                WarehouseReceiptHeader.TestField("BET FN Vendor Invoice No");
        end;

        // [advice]
        if WarehouseReceiptHeader."BET FN Source Type" = Database::"BET FN Advice Line" then begin
            WarehouseReceiptHeader.TestField("BET FN Create Advice", false);

            if CreateInvoice then
                WarehouseReceiptHeader.FieldError("BET FN Source Type", StrSubstNo(CannotBeErr, Database::"BET FN Advice Line"));
        end else
            WarehouseReceiptHeader.TestField("BET FN Finish Advice", false);

        if WarehouseReceiptHeader."BET FN Create Advice" then
            WarehouseReceiptHeader.TestField("BET FN Expected Receipt Date");

        // [label-print-job] Prüfen, ob Etikettendruckauftrag erstellt wurde
        BETFNLabelPrintJobMgt.BETFNCheckPrintJobWhsReceipt(WarehouseReceiptHeader);
    end;

    local procedure CheckQty2Quality(WhsRecHeader_PT: Record "Warehouse Receipt Header")
    var
        WhsRecLine: Record "Warehouse Receipt Line";
        MustBeZeroInAllLinesErr: Label '''%1'' must be 0 in all lines if an advice should be created.', Comment = '%1';
    begin
        if not WhsRecHeader_PT."BET FN Create Advice" then
            exit;

        WhsRecLine.Reset();
        WhsRecLine.SetRange("No.", WhsRecHeader_PT."No.");
        WhsRecLine.SetFilter("BET FN Quantity To Rc Part QM", '<>%1', 0);

        if not WhsRecLine.IsEmpty() then
            Error(MustBeZeroInAllLinesErr, WhsRecLine.FieldCaption("BET FN Quantity To Rc Part QM"));
    end;

    /// <summary>
    /// Fashion Funktionen nach Buchung
    /// </summary>
    /// <param name="WarehouseReceiptHeader">Warehouse receipt header to process after posting.</param>
    local procedure ProcessAfterPosting(var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    var
        PostedWhseRcptHeader: Record "Posted Whse. Receipt Header";
        AdviceMgt: Codeunit "BET FN Advice Mgt";
        ICPostingMgt: Codeunit "BET FN Intercompany Post Mgt";
    begin
        // Nachgelagerte Lagerplatzpostenbuchung
        RegisterWhseJnlLines();

        if WarehouseReceiptHeader."Receiving No." <> '' then
            PostedWhseRcptHeader.Get(WarehouseReceiptHeader."Receiving No.")
        else
            PostedWhseRcptHeader.Get(WarehouseReceiptHeader."Last Receiving No.");

        // Einkaufsrechnung erstellen
        if CreateInvoice then
            CreateInvoiceFromPstdWhseRcpt(PostedWhseRcptHeader, GuiAllowed());

        // [advice]
        if WarehouseReceiptHeader."BET FN Create Advice" then
            AdviceMgt.CreateAdvDocFromPostedWhseRcpt(PostedWhseRcptHeader."No.");

        // [quality-check] Umlagerung QS für Bestellungen und Avise
        Transfer2Quality(PostedWhseRcptHeader."No.");
        CreateQSDocument(PostedWhseRcptHeader."No.");

        // [intercompany]
        if WarehouseReceiptHeader."BET FN Crtd Frm ICInbx Transac" then begin
            ICPostingMgt.CheckIfInvoicesToUnpark(PostedWhseRcptHeader);
            ICPostingMgt.RescheduleInboxTransactionJobQueues(PostedWhseRcptHeader);
        end;

        // [advice] Avis automatisch abschließen
        AdviceMgt.FinishAdviceAfterPostingWhsReceipt(PostedWhseRcptHeader);

        OnAfterProcessAfterPosting(WarehouseReceiptHeader, PostedWhseRcptHeader);
    end;

    local procedure RegisterWhseJnlLines()
    var
        WhseJnlRegisterLine: Codeunit "Whse. Jnl.-Register Line";
    begin
        if not TempWarehouseJournalLineGlobal.IsTemporary() then
            Error(RecordIsNotTemporaryErr, 'TempWarehouseJournalLine', 'RegisterWhseJnlLines');

        TempWarehouseJournalLineGlobal.Reset();

        if TempWarehouseJournalLineGlobal.Find('-') then begin
            repeat
                Clear(WhseJnlRegisterLine);
                WhseJnlRegisterLine.RegisterWhseJnlLine(TempWarehouseJournalLineGlobal);
            until TempWarehouseJournalLineGlobal.Next() = 0;

            ClearWhseJnlBuffer();
        end;
    end;

    /// <summary>
    /// CreateInvoiceFromPstdWhseRcpt.
    /// </summary>
    /// <param name="PostedWhseRcptHeader">Record "Posted Whse. Receipt Header".</param>
    /// <param name="OpenPage">Boolean.</param>
    procedure CreateInvoiceFromPstdWhseRcpt(PostedWhseRcptHeader: Record "Posted Whse. Receipt Header"; OpenPage: Boolean)
    var
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        TempPurchRcptHeader: Record "Purch. Rcpt. Header" temporary;
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchaseHeader: Record "Purchase Header";
        SourcePurchaseHeader: Record "Purchase Header";
        TempPurchaseHeaderCreated: Record "Purchase Header" temporary;
        PurchGetReceipt: Codeunit "Purch.-Get Receipt";
        PurchaseInvoices: Page "Purchase Invoices";
    begin
        // Einkaufsrechnung erstellen
        PostedWhseReceiptLine.Reset();
        PostedWhseReceiptLine.SetRange("No.", PostedWhseRcptHeader."No.");
        PostedWhseReceiptLine.SetRange("Posted Source Document", PostedWhseReceiptLine."Posted Source Document"::"Posted Receipt");

        if not PostedWhseReceiptLine.FindSet(false) then
            exit;

        repeat
            if not TempPurchRcptHeader.Get(PostedWhseReceiptLine."Posted Source No.") then begin
                Clear(TempPurchRcptHeader);
                TempPurchRcptHeader."No." := PostedWhseReceiptLine."Posted Source No.";
                TempPurchRcptHeader.Insert();

                // WE kann verschiedene Zahlung an Kreditoren haben
                // WE kann unterschiedliche Zahlungbedingungen haben
                SourcePurchaseHeader.Get(SourcePurchaseHeader."Document Type"::Order, PostedWhseReceiptLine."Source No.");

                TempPurchaseHeaderCreated.Reset();
                TempPurchaseHeaderCreated.SetRange("Document Type", TempPurchaseHeaderCreated."Document Type"::Invoice);
                TempPurchaseHeaderCreated.SetRange("Pay-to Vendor No.", SourcePurchaseHeader."Pay-to Vendor No.");
                TempPurchaseHeaderCreated.SetRange("Payment Terms Code", SourcePurchaseHeader."Payment Terms Code");
                TempPurchaseHeaderCreated.SetRange("Payment Method Code", SourcePurchaseHeader."Payment Method Code");

                if not TempPurchaseHeaderCreated.FindFirst() then begin
                    Clear(PurchaseHeader);
                    PurchaseHeader."No." := '';
                    PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::Invoice;
                    PurchaseHeader.Insert(true);

                    PurchaseHeader.TransferFields(SourcePurchaseHeader, false);

                    PurchaseHeader.Status := PurchaseHeader.Status::Open;
                    PurchaseHeader."Document Date" := WorkDate();
                    PurchaseHeader."Posting Date" := WorkDate();
                    PurchaseHeader.Validate("Buy-from Vendor No.", SourcePurchaseHeader."Buy-from Vendor No.");

                    if PurchaseHeader."Pay-to Vendor No." <> SourcePurchaseHeader."Pay-to Vendor No." then
                        PurchaseHeader.Validate("Pay-to Vendor No.", SourcePurchaseHeader."Pay-to Vendor No.");

                    if PurchaseHeader."Currency Code" <> SourcePurchaseHeader."Currency Code" then
                        PurchaseHeader.Validate("Currency Code", SourcePurchaseHeader."Currency Code");

                    PurchaseHeader.Validate("Payment Terms Code", SourcePurchaseHeader."Payment Terms Code");
                    PurchaseHeader.Validate("Payment Method Code", SourcePurchaseHeader."Payment Method Code");

                    PurchaseHeader."Ship-to Code" := SourcePurchaseHeader."Ship-to Code";
                    PurchaseHeader."Ship-to Name" := SourcePurchaseHeader."Ship-to Name";
                    PurchaseHeader."Ship-to Name 2" := SourcePurchaseHeader."Ship-to Name 2";
                    PurchaseHeader."Ship-to Address" := SourcePurchaseHeader."Ship-to Address";
                    PurchaseHeader."Ship-to Address 2" := SourcePurchaseHeader."Ship-to Address 2";
                    PurchaseHeader."Ship-to City" := SourcePurchaseHeader."Ship-to City";
                    PurchaseHeader."Ship-to Contact" := SourcePurchaseHeader."Ship-to Contact";
                    PurchaseHeader."Ship-to Post Code" := SourcePurchaseHeader."Ship-to Post Code";
                    PurchaseHeader."Ship-to County" := SourcePurchaseHeader."Ship-to County";
                    PurchaseHeader."Ship-to Country/Region Code" := SourcePurchaseHeader."Ship-to Country/Region Code";
                    PurchaseHeader."Sell-to Customer No." := SourcePurchaseHeader."Sell-to Customer No.";

                    PurchaseHeader."Pay-to Name" := SourcePurchaseHeader."Pay-to Name";
                    PurchaseHeader."Pay-to Name 2" := SourcePurchaseHeader."Pay-to Name 2";
                    PurchaseHeader."Pay-to Address" := SourcePurchaseHeader."Pay-to Address";
                    PurchaseHeader."Pay-to Address 2" := SourcePurchaseHeader."Pay-to Address 2";
                    PurchaseHeader."Pay-to City" := SourcePurchaseHeader."Pay-to City";
                    PurchaseHeader."Pay-to Contact" := SourcePurchaseHeader."Pay-to Contact";
                    PurchaseHeader."Pay-to Post Code" := SourcePurchaseHeader."Pay-to Post Code";
                    PurchaseHeader."Pay-to County" := SourcePurchaseHeader."Pay-to County";
                    PurchaseHeader."Pay-to Country/Region Code" := SourcePurchaseHeader."Pay-to Country/Region Code";

                    PurchaseHeader."Buy-from Vendor Name" := SourcePurchaseHeader."Buy-from Vendor Name";
                    PurchaseHeader."Buy-from Vendor Name 2" := SourcePurchaseHeader."Buy-from Vendor Name 2";
                    PurchaseHeader."Buy-from Address" := SourcePurchaseHeader."Buy-from Address";
                    PurchaseHeader."Buy-from Address 2" := SourcePurchaseHeader."Buy-from Address 2";
                    PurchaseHeader."Buy-from City" := SourcePurchaseHeader."Buy-from City";
                    PurchaseHeader."Buy-from Contact" := SourcePurchaseHeader."Buy-from Contact";
                    PurchaseHeader."Buy-from Post Code" := SourcePurchaseHeader."Buy-from Post Code";
                    PurchaseHeader."Buy-from County" := SourcePurchaseHeader."Buy-from County";
                    PurchaseHeader."Buy-from Country/Region Code" := SourcePurchaseHeader."Buy-from Country/Region Code";

                    if SourcePurchaseHeader."BET FN Value Date Days" <> 0 then
                        PurchaseHeader.Validate("BET FN Value Date Days", SourcePurchaseHeader."BET FN Value Date Days");

                    PurchaseHeader."BET FN Shipping Agent Code" := SourcePurchaseHeader."BET FN Shipping Agent Code";
                    PurchaseHeader."BET FN Shipping Agt Serv Code" := SourcePurchaseHeader."BET FN Shipping Agt Serv Code";
                    PurchaseHeader."Shipment Method Code" := SourcePurchaseHeader."Shipment Method Code";
                    PurchaseHeader."BET FN Order Season" := SourcePurchaseHeader."BET FN Order Season";
                    PurchaseHeader."BET FN Order Type Variable" := SourcePurchaseHeader."BET FN Order Type Variable";

                    PurchaseHeader."Vendor Invoice No." := PostedWhseRcptHeader."BET FN Vendor Invoice No";
                    PurchaseHeader."BET FN Warehouse Receipt No" := PostedWhseRcptHeader."Whse. Receipt No.";

                    PurchaseHeader.Validate("Shortcut Dimension 1 Code", SourcePurchaseHeader."Shortcut Dimension 1 Code");
                    PurchaseHeader.Validate("Shortcut Dimension 2 Code", SourcePurchaseHeader."Shortcut Dimension 2 Code");
                    PurchaseHeader.Validate("Posting Date", WorkDate());

#pragma warning disable AL0432
                    OnBeforeInsertInvoice(PurchaseHeader, PostedWhseRcptHeader);
#pragma warning restore AL0432

                    OnBeforeInsInvoice(PurchaseHeader, PostedWhseRcptHeader, SourcePurchaseHeader);

                    PurchaseHeader.Modify();

                    Clear(TempPurchaseHeaderCreated);
                    TempPurchaseHeaderCreated := PurchaseHeader;
                    TempPurchaseHeaderCreated.Insert();
                end else
                    PurchaseHeader.Get(TempPurchaseHeaderCreated."Document Type", TempPurchaseHeaderCreated."No.");

                PurchRcptLine.Reset();
                PurchRcptLine.SetRange("Document No.", PostedWhseReceiptLine."Posted Source No.");
                PurchRcptLine.SetRange("Pay-to Vendor No.", PurchaseHeader."Pay-to Vendor No.");
                PurchRcptLine.SetRange("BET FN Complete In Invoice", false);
                PurchRcptLine.SetRange("Currency Code", PurchaseHeader."Currency Code");

                if not PurchRcptLine.IsEmpty() then begin
                    PurchGetReceipt.SetPurchHeader(PurchaseHeader);
                    PurchGetReceipt.CreateInvLines(PurchRcptLine);
                end;
            end;
        until PostedWhseReceiptLine.Next() = 0;

        OnBeforeOpenPurchaseInvoices(OpenPage);

        if OpenPage then begin
            PurchaseHeader.Reset();
            PurchaseHeader.SetRange("Document Type", PurchaseHeader."Document Type"::Invoice);
            PurchaseHeader.SetRange("BET FN Warehouse Receipt No", PostedWhseRcptHeader."Whse. Receipt No.");

            PurchaseInvoices.SetTableView(PurchaseHeader);
            PurchaseInvoices.Run();
        end;
    end;

    /// <summary>
    /// Umlagerung QS für Bestellungen und Avise
    /// [quality-check] [advice]
    /// </summary>
    /// <param name="PostedWhsRecNo">Code[20].</param>
    procedure Transfer2Quality(PostedWhsRecNo: Code[20])
    var
        TempAdviceHeader: Record "BET FN Advice Header" temporary;
        AdviceLine: Record "BET FN Advice Line";
        TempAdviceLine: Record "BET FN Advice Line" temporary;
        ItemJnlLine: Record "Item Journal Line";
        PostedWhsRecHeader: Record "Posted Whse. Receipt Header";
        PostedWhsRecLine: Record "Posted Whse. Receipt Line";
        TempWarehouseReceiptHeader: Record "Warehouse Receipt Header" temporary;
        AdviceMgt: Codeunit "BET FN Advice Mgt";
        ItemJnlPostLine: Codeunit "Item Jnl.-Post Line";
        Dialog: Dialog;
        Count: Integer;
        Index: Integer;
        PostTransferQmLbl: Label 'Post transfer QM/2.Quality @1@@@@@@@@@@@@@';
    begin
        PostedWhsRecHeader.Get(PostedWhsRecNo);
        if PostedWhsRecHeader."BET FN Create Advice" then
            exit;

        PostedWhsRecLine.Reset();
        PostedWhsRecLine.SetRange("No.", PostedWhsRecHeader."No.");
        PostedWhsRecLine.SetFilter("BET FN Quantity To Rc Part QM", '>%1', 0);
        PostedWhsRecLine.SetFilter("Source Type", '%1|%2', Database::"Purchase Line", Database::"BET FN Advice Line");
        if PostedWhsRecLine.Find('-') then begin
            Dialog.Open(PostTransferQmLbl);
            Count := PostedWhsRecLine.Count();
            repeat
                Index := Index + 1;
                Dialog.Update(1, Round(Index / Count * 10000, 1));

                Clear(TempAdviceHeader);
                Clear(TempAdviceLine);

                TempAdviceHeader."Target Location Code" := PostedWhsRecLine."Location Code";

                TempAdviceLine."Document No." := PostedWhsRecLine."No.";
                TempAdviceLine."Item No." := PostedWhsRecLine."Item No.";
                TempAdviceLine."Variant Code" := PostedWhsRecLine."Variant Code";
                TempAdviceLine."Qty.to Receive Part QM" := PostedWhsRecLine."BET FN Quantity To Rc Part QM";
                TempAdviceLine."Line No." := PostedWhsRecLine."Line No.";
                TempAdviceLine."Origin Order No." := PostedWhsRecLine."BET FN Order No";

                Clear(AdviceMgt);
                Clear(ItemJnlLine);
                Clear(TempWarehouseReceiptHeader);
                TempWarehouseReceiptHeader."Posting Date" := PostedWhsRecHeader."Posting Date";
                AdviceMgt.SetWhseReceiptHeader(TempWarehouseReceiptHeader);
                AdviceMgt.CreateItemJnlLineTransferQM(TempAdviceHeader, TempAdviceLine, ItemJnlLine, TempAdviceLine."Document No.");
                Clear(ItemJnlPostLine);
                ItemJnlPostLine.Run(ItemJnlLine);

                if PostedWhsRecLine."Source Type" = Database::"BET FN Advice Line" then begin
                    AdviceLine.ReadIsolation := AdviceLine.ReadIsolation::UpdLock;

                    if AdviceLine.Get(PostedWhsRecLine."Source No.", PostedWhsRecLine."Source Line No.") then begin
                        AdviceLine.Validate("Qty. Received Part QM", AdviceLine."Qty. Received Part QM" + PostedWhsRecLine."BET FN Quantity To Rc Part QM");
                        AdviceLine."Qty.to Receive Part QM" := 0;
                        AdviceLine."Qty.to Receive Part QM (Base)" := 0;
                        AdviceLine.Modify();
                    end;
                end;
            until PostedWhsRecLine.Next() = 0;

            Dialog.Close();
        end;
    end;

    /// <summary>
    /// QS-Beleg erstellen
    /// [quality-check]
    /// </summary>
    /// <param name="PostedWhsRecNo"></param>
    local procedure CreateQSDocument(PostedWhsRecNo: Code[20])
    var
        PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header";
        WhseReceiptQualityMgt: Codeunit "BET FN Warehouse Rcpt Qlty Mgt";
    begin
        if not PostedWhseReceiptHeader.Get(PostedWhsRecNo) then
            exit;

        Clear(WhseReceiptQualityMgt);
        WhseReceiptQualityMgt.CreateQualityCheckDocumentFromPostedWhseReceipt(PostedWhseReceiptHeader);
    end;

    var
        TempWhseItemEntryRelation: Record "Whse. Item Entry Relation" temporary;
        ItemEntryRelationCreated: Boolean;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Receipt", OnBeforeCreatePostedRcptLineFromWhseRcptLine, '', false, false)]
    local procedure CreatePostedRcptLineFromWhseRcptLine(var TransRcptLine: Record "Transfer Receipt Line"; var WhseRcptLine: Record "Warehouse Receipt Line"; var PostedWhseRcptHeader: Record "Posted Whse. Receipt Header"; var PostedWhseRcptLine: Record "Posted Whse. Receipt Line"; var TempWhseSplitSpecification: Record "Tracking Specification" temporary; var IsHandled: Boolean; var WhsePostReceipt: Codeunit "Whse.-Post Receipt"; var TempItemEntryRelation2: Record "Item Entry Relation" temporary)
    begin
        if TempItemEntryRelation2.Find('-') then begin
            TempWhseItemEntryRelation.DeleteAll();
            repeat
                TempWhseItemEntryRelation.Init();
                TempWhseItemEntryRelation.TransferFields(TempItemEntryRelation2);
                TempWhseItemEntryRelation.SetSource(
                  Database::"Posted Whse. Receipt Line", 0, PostedWhseRcptHeader."No.", PostedWhseRcptLine."Line No.");
                TempWhseItemEntryRelation.Insert();
            until TempItemEntryRelation2.Next() = 0;
            ItemEntryRelationCreated := true;
        end;
    end;

    /// <summary>
    /// FashionWhsePostingForWhseReceive.
    /// </summary>
    /// <param name="PostedWhseReceiptHeader">VAR Record "Posted Whse. Receipt Header".</param>
    /// <param name="PostedWhseReceiptLine">VAR Record "Posted Whse. Receipt Line".</param>
    /// <param name="WhseReceiptLine">VAR Record "Warehouse Receipt Line".</param>
    /// <param name="TempTrackingSpecification">Temporary VAR Record "Tracking Specification".</param>
    /// <param name="IsHandled">VAR Boolean.</param>
    procedure FashionWhsePostingForWhseReceive(var PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header"; var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; var WhseReceiptLine: Record "Warehouse Receipt Line"; var TempTrackingSpecification: Record "Tracking Specification" temporary; var IsHandled: Boolean)
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        Location: Record Location;
        TempWarehouseJournalLine: Record "Warehouse Journal Line" temporary;
        TempWarehouseJournalLine2: Record "Warehouse Journal Line" temporary;
        ItemTrackingManagement: Codeunit "Item Tracking Management";
        NextLineNo: Integer;
    begin
        // Nachgelagerte Whse Buchung: Buffer füllen für WA-Buchung. Aufruf erfolgt in Purch-Post
        // Analog "Whse.-Post Receipt" PostWhseJnlLine()
        if IsHandled then
            exit;

        BETFNBEWarehouseSetup.Get();

        if not BETFNBEWarehouseSetup."Fashion Whse. Entry Posting" then begin
            IsHandled := false;
            exit;
        end;

        if not TempWarehouseJournalLineGlobal.IsTemporary() then
            Error(RecordIsNotTemporaryErr, 'TempWarehouseJournalLine', 'RegisterWhseJnlLines');

        IsHandled := true;

        Location.Get(PostedWhseReceiptLine."Location Code");    // must exist

        InsertWhseItemEntryRelation(PostedWhseReceiptHeader, PostedWhseReceiptLine, TempTrackingSpecification);

        if Location."Bin Mandatory" then begin
            InsertTempWhseJnlLine(PostedWhseReceiptLine, TempWarehouseJournalLine);

            TempWarehouseJournalLine.Get('', '', PostedWhseReceiptLine."Location Code", PostedWhseReceiptLine."Line No.");
            TempWarehouseJournalLine."Line No." := 0;
            TempWarehouseJournalLine."Reference No." := PostedWhseReceiptLine."Posted Source No.";
            TempWarehouseJournalLine."Registering Date" := PostedWhseReceiptLine."Posting Date";
            TempWarehouseJournalLine."Whse. Document Type" := TempWarehouseJournalLine."Whse. Document Type"::Receipt;
            TempWarehouseJournalLine."Whse. Document No." := PostedWhseReceiptLine."No.";
            TempWarehouseJournalLine."Whse. Document Line No." := PostedWhseReceiptLine."Line No.";
            TempWarehouseJournalLine."Registering No. Series" := PostedWhseReceiptHeader."No. Series";
            OnBeforeRegisterWhseJnlLines(TempWarehouseJournalLine2, PostedWhseReceiptHeader, PostedWhseReceiptLine);

            ItemTrackingManagement.SplitWhseJnlLine(TempWarehouseJournalLine, TempWarehouseJournalLine2, TempTrackingSpecification, false);

            if TempWarehouseJournalLine2.Find('-') then begin
                TempWarehouseJournalLineGlobal.Reset();

                if TempWarehouseJournalLineGlobal.FindLast() then
                    NextLineNo := TempWarehouseJournalLineGlobal."Line No." + 10000
                else
                    NextLineNo := 10000;

                repeat
                    TempWarehouseJournalLineGlobal := TempWarehouseJournalLine2;
                    TempWarehouseJournalLineGlobal."Line No." := NextLineNo;
                    NextLineNo := NextLineNo + 10000;

                    TempWarehouseJournalLineGlobal.Insert();
                until TempWarehouseJournalLine2.Next() = 0;
            end;
        end;
    end;

    local procedure InsertWhseItemEntryRelation(var PostedWhseRcptHeader: Record "Posted Whse. Receipt Header"; var PostedWhseRcptLine: Record "Posted Whse. Receipt Line"; var TempWhseSplitSpecification: Record "Tracking Specification" temporary)
    var
        WhseItemEntryRelation: Record "Whse. Item Entry Relation";
        IsHandled: Boolean;
    begin
        if ItemEntryRelationCreated then begin
            if TempWhseItemEntryRelation.Find('-') then begin
                repeat
                    WhseItemEntryRelation := TempWhseItemEntryRelation;
                    WhseItemEntryRelation.SetSource(
                      Database::"Posted Whse. Receipt Line", 0, PostedWhseRcptHeader."No.", PostedWhseRcptLine."Line No.");
                    IsHandled := false;
                    OnInsertWhseItemEntryRelationOnBeforeInsertFromTempWhseItemEntryRelation(WhseItemEntryRelation, IsHandled);
                    if not IsHandled then
                        WhseItemEntryRelation.Insert();
                until TempWhseItemEntryRelation.Next() = 0;
                ItemEntryRelationCreated := false;
            end;
            exit;
        end;
        TempWhseSplitSpecification.Reset();
        if TempWhseSplitSpecification.Find('-') then
            repeat
                WhseItemEntryRelation.InitFromTrackingSpec(TempWhseSplitSpecification);
                WhseItemEntryRelation.SetSource(
                  Database::"Posted Whse. Receipt Line", 0, PostedWhseRcptHeader."No.", PostedWhseRcptLine."Line No.");
                IsHandled := false;
                OnInsertWhseItemEntryRelationOnBeforeInsertFromTempWhseSplitSpecification(WhseItemEntryRelation, TempWhseSplitSpecification, IsHandled);
                if not IsHandled then
                    WhseItemEntryRelation.Insert();
            until TempWhseSplitSpecification.Next() = 0;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInsertWhseItemEntryRelationOnBeforeInsertFromTempWhseItemEntryRelation(var WhseItemEntryRelation: Record "Whse. Item Entry Relation"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInsertWhseItemEntryRelationOnBeforeInsertFromTempWhseSplitSpecification(var WhseItemEntryRelation: Record "Whse. Item Entry Relation"; var TempWhseSplitSpecification: Record "Tracking Specification" temporary; var IsHandled: Boolean)
    begin
    end;

    local procedure InsertTempWhseJnlLine(PostedWhseRcptLine: Record "Posted Whse. Receipt Line"; var WarehouseJournalLine: Record "Warehouse Journal Line" temporary)
    var
        WhseItemTrackingSetup: Record "Item Tracking Setup";
        ItemUnitofMeasure: Record "Item Unit of Measure";
        Location: Record Location;
        SourceCodeSetup: Record "Source Code Setup";
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
        ItemTrackingManagement: Codeunit "Item Tracking Management";
        WMSManagement: Codeunit "WMS Management";
    begin
        // Analog "Whse.-Post Receipt" InsertTempWhseJnlLine()
        WarehouseJournalLine.Init();
        WarehouseJournalLine."Entry Type" := WarehouseJournalLine."Entry Type"::"Positive Adjmt.";
        WarehouseJournalLine."Line No." := PostedWhseRcptLine."Line No.";
        WarehouseJournalLine."Location Code" := PostedWhseRcptLine."Location Code";
        WarehouseJournalLine."To Zone Code" := PostedWhseRcptLine."Zone Code";
        WarehouseJournalLine."To Bin Code" := PostedWhseRcptLine."Bin Code";
        WarehouseJournalLine."Item No." := PostedWhseRcptLine."Item No.";
        WarehouseJournalLine.Description := PostedWhseRcptLine.Description;

        Location.Get(PostedWhseRcptLine."Location Code");   // must exist

        if Location."Directed Put-away and Pick" then begin
            WarehouseJournalLine."Qty. (Absolute)" := PostedWhseRcptLine.Quantity;
            WarehouseJournalLine."Unit of Measure Code" := PostedWhseRcptLine."Unit of Measure Code";
            WarehouseJournalLine."Qty. per Unit of Measure" := PostedWhseRcptLine."Qty. per Unit of Measure";

            if not ItemUnitofMeasure.Get(PostedWhseRcptLine."Item No.", PostedWhseRcptLine."Unit of Measure Code") then
                ItemUnitofMeasure.Init();

            WarehouseJournalLine.Cubage := Abs(WarehouseJournalLine."Qty. (Absolute)") * ItemUnitofMeasure.Cubage;
            WarehouseJournalLine.Weight := Abs(WarehouseJournalLine."Qty. (Absolute)") * ItemUnitofMeasure.Weight;
        end else begin
            WarehouseJournalLine."Qty. (Absolute)" := PostedWhseRcptLine."Qty. (Base)";
            WarehouseJournalLine."Unit of Measure Code" := WMSManagement.GetBaseUOM(PostedWhseRcptLine."Item No.");
            WarehouseJournalLine."Qty. per Unit of Measure" := 1;
        end;

        WarehouseJournalLine."Qty. (Absolute, Base)" := PostedWhseRcptLine."Qty. (Base)";
        WarehouseJournalLine."User ID" := BETFNHelpersGeneral.ReturnUserId();
        WarehouseJournalLine."Variant Code" := PostedWhseRcptLine."Variant Code";
        WarehouseJournalLine.SetSource(PostedWhseRcptLine."Source Type", PostedWhseRcptLine."Source Subtype", PostedWhseRcptLine."Source No.", PostedWhseRcptLine."Source Line No.", 0);
        WarehouseJournalLine."Source Document" := PostedWhseRcptLine."Source Document";

        SourceCodeSetup.Get();

        case PostedWhseRcptLine."Source Document" of
            PostedWhseRcptLine."Source Document"::"Purchase Order":
                begin
                    WarehouseJournalLine."Source Code" := SourceCodeSetup.Purchases;
                    WarehouseJournalLine."Reference Document" := WarehouseJournalLine."Reference Document"::"Posted Rcpt.";
                end;
            PostedWhseRcptLine."Source Document"::"Sales Order":
                begin
                    WarehouseJournalLine."Source Code" := SourceCodeSetup.Sales;
                    WarehouseJournalLine."Reference Document" := WarehouseJournalLine."Reference Document"::"Posted Shipment";
                end;
            PostedWhseRcptLine."Source Document"::"Purchase Return Order":
                begin
                    WarehouseJournalLine."Source Code" := SourceCodeSetup.Purchases;
                    WarehouseJournalLine."Reference Document" := WarehouseJournalLine."Reference Document"::"Posted Rtrn. Shipment";
                end;
            PostedWhseRcptLine."Source Document"::"Sales Return Order":
                begin
                    WarehouseJournalLine."Source Code" := SourceCodeSetup.Sales;
                    WarehouseJournalLine."Reference Document" := WarehouseJournalLine."Reference Document"::"Posted Rtrn. Rcpt.";
                end;
            PostedWhseRcptLine."Source Document"::"Inbound Transfer":
                begin
                    WarehouseJournalLine."Source Code" := SourceCodeSetup.Transfer;
                    WarehouseJournalLine."Reference Document" := WarehouseJournalLine."Reference Document"::"Posted T. Receipt";
                end;
        end;

        // analog COD5760 CreateWhseJnlLine
        BETFNWhsePostRcptFuncs.BETFNFillFNFieldsOnWarehouseJournalLine(WarehouseJournalLine, PostedWhseRcptLine);
        OnBeforeInsertTempWhseJnlLine(WarehouseJournalLine, PostedWhseRcptLine);

        ItemTrackingManagement.GetWhseItemTrkgSetup(PostedWhseRcptLine."Item No.", WhseItemTrackingSetup);

        if WhseItemTrackingSetup."Serial No. Required" then
            PostedWhseRcptLine.TestField("Qty. per Unit of Measure", 1);

        CheckWhseJnlLine(WarehouseJournalLine);
        WarehouseJournalLine.Insert();
    end;

    local procedure CheckWhseJnlLine(var TempWhseJnlLine: Record "Warehouse Journal Line" temporary)
    var
        WMSManagement: Codeunit "WMS Management";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCheckWhseJnlLine(TempWhseJnlLine, IsHandled);

        if IsHandled then
            exit;

        WMSManagement.CheckWhseJnlLine(TempWhseJnlLine, 0, 0, false);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckWhseJnlLine(var TempWhseJnlLine: Record "Warehouse Journal Line" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertTempWhseJnlLine(var TempWarehouseJournalLine: Record "Warehouse Journal Line" temporary; PostedWhseReceiptLine: Record "Posted Whse. Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeRegisterWhseJnlLines(var TempWarehouseJournalLine: Record "Warehouse Journal Line" temporary; var PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header"; var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOpenPurchaseInvoices(var OpenPage: Boolean)
    begin
    end;

    [Obsolete('#39927 Pending removal - New Publisher "OnBeforeInsInvoice" with one more parameter (29.0)', '26.5')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertInvoice(var PurchaseHeader: Record "Purchase Header"; PostedWhseRcptHeader: Record "Posted Whse. Receipt Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsInvoice(var PurchaseHeader: Record "Purchase Header"; PostedWhseRcptHeader: Record "Posted Whse. Receipt Header"; SourcePurchaseHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterProcessAfterPosting(WarehouseReceiptHeader: Record "Warehouse Receipt Header"; PostedWhseRcptHeader: Record "Posted Whse. Receipt Header")
    begin
    end;

    var
        TempWarehouseJournalLineGlobal: Record "Warehouse Journal Line" temporary;
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        CreateInvoice: Boolean;
        RecordIsNotTemporaryErr: Label 'The record variable ''%1'' in function ''%2'' must be temporary.', Comment = '%1, %2';
}