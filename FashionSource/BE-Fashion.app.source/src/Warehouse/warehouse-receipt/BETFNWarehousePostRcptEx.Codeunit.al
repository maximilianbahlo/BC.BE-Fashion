/// <summary>
/// Diese Codeunit ist ein Wrapper für die Codeunit 5760 "BET FN Whse.-Post Receipt" aus Cronus. Es wird immer ohne Commit gebucht.
/// [warehouse-receipt]
/// Modules: 
/// </summary>
codeunit 5079322 "BET FN Warehouse Post Rcpt Ex"
{
    Access = Public;

    Permissions = tabledata "BET FN Advice Header" = r,
                              tabledata "BET FN Advice Line" = rm,
                              tabledata "Item Journal Line" = r,
                              tabledata "Posted Whse. Receipt Header" = ri,
                              tabledata "Posted Whse. Receipt Line" = ri,
                              tabledata "Purch. Rcpt. Header" = r,
                              tabledata "Purch. Rcpt. Line" = r,
                              tabledata "Purchase Header" = rmi,
                              tabledata "Warehouse Receipt Header" = r,
                              tabledata "Warehouse Receipt Line" = r,
                              tabledata "Whse. Item Entry Relation" = i;
    TableNo = "Warehouse Receipt Line";

    trigger OnRun()
    var
        BETFNC5760WhsePostRcManEH: Codeunit "BET FN C5760WhsePostRc Man EH";
    begin
        BindSubscription(BETFNC5760WhsePostRcManEH);
        BETFNC5760WhsePostRcManEH.SetCreateInvoice(CreateInvoice);
        WhsePostReceipt.SetSuppressCommit(true);
        WhsePostReceipt.Run(Rec);
        UnbindSubscription(BETFNC5760WhsePostRcManEH);
    end;

    var
        WhsePostReceipt: Codeunit "Whse.-Post Receipt";
        CreateInvoice: Boolean;

    /// <summary>
    /// GetResultMessage.
    /// </summary>
    procedure GetResultMessage()
    var
    begin
        WhsePostReceipt.GetResultMessage();
    end;

    /// <summary>
    /// GetFirstPutAwayDocument.
    /// </summary>
    /// <param name="WhseActivHeader">VAR Record "Warehouse Activity Header".</param>
    /// <returns>Return variable Result of type Boolean.</returns>
    procedure GetFirstPutAwayDocument(var WhseActivHeader: Record "Warehouse Activity Header") Result: Boolean
    begin
        exit(WhsePostReceipt.GetFirstPutAwayDocument(WhseActivHeader));
    end;

    /// <summary>
    /// GetNextPutAwayDocument.
    /// </summary>
    /// <param name="WhseActivHeader">VAR Record "Warehouse Activity Header".</param>
    /// <returns>Return variable Result of type Boolean.</returns>
    procedure GetNextPutAwayDocument(var WhseActivHeader: Record "Warehouse Activity Header") Result: Boolean
    begin
        exit(WhsePostReceipt.GetNextPutAwayDocument(WhseActivHeader));
    end;

    /// <summary>
    /// SetHideValidationDialog.
    /// </summary>
    /// <param name="NewHideValidationDialog">Boolean.</param>
    procedure SetHideValidationDialog(NewHideValidationDialog: Boolean)
    begin
        WhsePostReceipt.SetHideValidationDialog(NewHideValidationDialog);
    end;

    /// <summary>
    /// SetCreateInvoice_FN.
    /// </summary>
    /// <param name="NewCreateInvoice">Boolean.</param>
    procedure SetCreateInvoice_FN(NewCreateInvoice: Boolean)
    begin
        CreateInvoice := NewCreateInvoice;
    end;

    /// <summary>
    /// BETFNCreateInvoiceFromPstdWhseRcpt.
    /// </summary>
    /// <param name="PostedWhseRcptHeader_PT">Record "Posted Whse. Receipt Header".</param>
    /// <param name="OpenForm_P">Boolean.</param>
    [Obsolete('#39564 Pending removal - Code duplication of 5079319 "BET FN C5760WhsePostRc Man EH" (will be removed in version 27.6)', '27.4')]
    procedure BETFNCreateInvoiceFromPstdWhseRcpt(PostedWhseRcptHeader_PT: Record "Posted Whse. Receipt Header"; OpenForm_P: Boolean)
    var
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        TempPurchRcptHeader_LTT: Record "Purch. Rcpt. Header" temporary;
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchaseHeader_LT: Record "Purchase Header";
        SourcePurchaseHeader_LT: Record "Purchase Header";
        TempPurchaseHeaderCreated_LTT: Record "Purchase Header" temporary;
        PurchGetReceipt_LC: Codeunit "Purch.-Get Receipt";
        PurchaseInvoices_LP: Page "Purchase Invoices";
    begin
        // Einkaufsrechnung erstellen
        PostedWhseReceiptLine_LT.Reset();
        PostedWhseReceiptLine_LT.SetRange("No.", PostedWhseRcptHeader_PT."No.");
        PostedWhseReceiptLine_LT.SetRange("Posted Source Document", PostedWhseReceiptLine_LT."Posted Source Document"::"Posted Receipt");
        if PostedWhseReceiptLine_LT.Find('-') then
            repeat
                if not TempPurchRcptHeader_LTT.Get(PostedWhseReceiptLine_LT."Posted Source No.") then begin
                    TempPurchRcptHeader_LTT.Init();
                    TempPurchRcptHeader_LTT."No." := PostedWhseReceiptLine_LT."Posted Source No.";
                    TempPurchRcptHeader_LTT.Insert();
                    // WE kann verschiedene Zahlung an Kreditoren haben
                    // WE kann unterschiedliche Zahlungbedingungen haben
                    SourcePurchaseHeader_LT.Get(SourcePurchaseHeader_LT."Document Type"::Order, PostedWhseReceiptLine_LT."Source No.");

                    TempPurchaseHeaderCreated_LTT.Reset();
                    TempPurchaseHeaderCreated_LTT.SetRange("Document Type", TempPurchaseHeaderCreated_LTT."Document Type"::Invoice);
                    TempPurchaseHeaderCreated_LTT.SetRange("Pay-to Vendor No.", SourcePurchaseHeader_LT."Pay-to Vendor No.");
                    TempPurchaseHeaderCreated_LTT.SetRange("Payment Terms Code", SourcePurchaseHeader_LT."Payment Terms Code");
                    TempPurchaseHeaderCreated_LTT.SetRange("Payment Method Code", SourcePurchaseHeader_LT."Payment Method Code");
                    if not TempPurchaseHeaderCreated_LTT.FindFirst() then begin
                        Clear(PurchaseHeader_LT);
                        PurchaseHeader_LT.Init();
                        PurchaseHeader_LT."No." := '';
                        PurchaseHeader_LT."Document Type" := PurchaseHeader_LT."Document Type"::Invoice;
                        PurchaseHeader_LT.Insert(true);

                        PurchaseHeader_LT.TransferFields(SourcePurchaseHeader_LT, false);

                        PurchaseHeader_LT.Status := PurchaseHeader_LT.Status::Open;
                        PurchaseHeader_LT."Document Date" := WorkDate();
                        PurchaseHeader_LT."Posting Date" := WorkDate();
                        PurchaseHeader_LT.Validate("Buy-from Vendor No.", SourcePurchaseHeader_LT."Buy-from Vendor No.");

                        if PurchaseHeader_LT."Pay-to Vendor No." <> SourcePurchaseHeader_LT."Pay-to Vendor No." then
                            PurchaseHeader_LT.Validate("Pay-to Vendor No.", SourcePurchaseHeader_LT."Pay-to Vendor No.");

                        if PurchaseHeader_LT."Currency Code" <> SourcePurchaseHeader_LT."Currency Code" then
                            PurchaseHeader_LT.Validate("Currency Code", SourcePurchaseHeader_LT."Currency Code");

                        PurchaseHeader_LT.Validate("Payment Terms Code", SourcePurchaseHeader_LT."Payment Terms Code");
                        PurchaseHeader_LT.Validate("Payment Method Code", SourcePurchaseHeader_LT."Payment Method Code");

                        PurchaseHeader_LT."Ship-to Code" := SourcePurchaseHeader_LT."Ship-to Code";
                        PurchaseHeader_LT."Ship-to Name" := SourcePurchaseHeader_LT."Ship-to Name";
                        PurchaseHeader_LT."Ship-to Name 2" := SourcePurchaseHeader_LT."Ship-to Name 2";
                        PurchaseHeader_LT."Ship-to Address" := SourcePurchaseHeader_LT."Ship-to Address";
                        PurchaseHeader_LT."Ship-to Address 2" := SourcePurchaseHeader_LT."Ship-to Address 2";
                        PurchaseHeader_LT."Ship-to City" := SourcePurchaseHeader_LT."Ship-to City";
                        PurchaseHeader_LT."Ship-to Contact" := SourcePurchaseHeader_LT."Ship-to Contact";
                        PurchaseHeader_LT."Ship-to Post Code" := SourcePurchaseHeader_LT."Ship-to Post Code";
                        PurchaseHeader_LT."Ship-to County" := SourcePurchaseHeader_LT."Ship-to County";
                        PurchaseHeader_LT."Ship-to Country/Region Code" := SourcePurchaseHeader_LT."Ship-to Country/Region Code";
                        PurchaseHeader_LT."Sell-to Customer No." := SourcePurchaseHeader_LT."Sell-to Customer No.";

                        PurchaseHeader_LT."Pay-to Name" := SourcePurchaseHeader_LT."Pay-to Name";
                        PurchaseHeader_LT."Pay-to Name 2" := SourcePurchaseHeader_LT."Pay-to Name 2";
                        PurchaseHeader_LT."Pay-to Address" := SourcePurchaseHeader_LT."Pay-to Address";
                        PurchaseHeader_LT."Pay-to Address 2" := SourcePurchaseHeader_LT."Pay-to Address 2";
                        PurchaseHeader_LT."Pay-to City" := SourcePurchaseHeader_LT."Pay-to City";
                        PurchaseHeader_LT."Pay-to Contact" := SourcePurchaseHeader_LT."Pay-to Contact";
                        PurchaseHeader_LT."Pay-to Post Code" := SourcePurchaseHeader_LT."Pay-to Post Code";
                        PurchaseHeader_LT."Pay-to County" := SourcePurchaseHeader_LT."Pay-to County";
                        PurchaseHeader_LT."Pay-to Country/Region Code" := SourcePurchaseHeader_LT."Pay-to Country/Region Code";

                        PurchaseHeader_LT."Buy-from Vendor Name" := SourcePurchaseHeader_LT."Buy-from Vendor Name";
                        PurchaseHeader_LT."Buy-from Vendor Name 2" := SourcePurchaseHeader_LT."Buy-from Vendor Name 2";
                        PurchaseHeader_LT."Buy-from Address" := SourcePurchaseHeader_LT."Buy-from Address";
                        PurchaseHeader_LT."Buy-from Address 2" := SourcePurchaseHeader_LT."Buy-from Address 2";
                        PurchaseHeader_LT."Buy-from City" := SourcePurchaseHeader_LT."Buy-from City";
                        PurchaseHeader_LT."Buy-from Contact" := SourcePurchaseHeader_LT."Buy-from Contact";
                        PurchaseHeader_LT."Buy-from Post Code" := SourcePurchaseHeader_LT."Buy-from Post Code";
                        PurchaseHeader_LT."Buy-from County" := SourcePurchaseHeader_LT."Buy-from County";
                        PurchaseHeader_LT."Buy-from Country/Region Code" := SourcePurchaseHeader_LT."Buy-from Country/Region Code";

                        if SourcePurchaseHeader_LT."BET FN Value Date Days" <> 0 then
                            PurchaseHeader_LT.Validate("BET FN Value Date Days", SourcePurchaseHeader_LT."BET FN Value Date Days");

                        PurchaseHeader_LT."BET FN Shipping Agent Code" := SourcePurchaseHeader_LT."BET FN Shipping Agent Code";
                        PurchaseHeader_LT."BET FN Shipping Agt Serv Code" := SourcePurchaseHeader_LT."BET FN Shipping Agt Serv Code";
                        PurchaseHeader_LT."Shipment Method Code" := SourcePurchaseHeader_LT."Shipment Method Code";
                        PurchaseHeader_LT."BET FN Order Season" := SourcePurchaseHeader_LT."BET FN Order Season";
                        PurchaseHeader_LT."BET FN Order Type Variable" := SourcePurchaseHeader_LT."BET FN Order Type Variable";

                        PurchaseHeader_LT."Vendor Invoice No." := PostedWhseRcptHeader_PT."BET FN Vendor Invoice No";
                        PurchaseHeader_LT."BET FN Warehouse Receipt No" := PostedWhseRcptHeader_PT."Whse. Receipt No.";

                        PurchaseHeader_LT.Validate("Shortcut Dimension 1 Code", SourcePurchaseHeader_LT."Shortcut Dimension 1 Code");
                        PurchaseHeader_LT.Validate("Shortcut Dimension 2 Code", SourcePurchaseHeader_LT."Shortcut Dimension 2 Code");
                        PurchaseHeader_LT.Validate("Posting Date", WorkDate());

                        PurchaseHeader_LT.Modify();

                        TempPurchaseHeaderCreated_LTT.Init();
                        TempPurchaseHeaderCreated_LTT.TransferFields(PurchaseHeader_LT);
                        TempPurchaseHeaderCreated_LTT.Insert();
                    end else
                        PurchaseHeader_LT.Get(TempPurchaseHeaderCreated_LTT."Document Type", TempPurchaseHeaderCreated_LTT."No.");

                    PurchRcptLine_LT.Reset();
                    PurchRcptLine_LT.SetRange("Document No.", PostedWhseReceiptLine_LT."Posted Source No.");
                    PurchRcptLine_LT.SetRange("Pay-to Vendor No.", PurchaseHeader_LT."Pay-to Vendor No.");
                    PurchRcptLine_LT.SetRange("BET FN Complete In Invoice", false);
                    PurchRcptLine_LT.SetRange("Currency Code", PurchaseHeader_LT."Currency Code");
                    if not PurchRcptLine_LT.IsEmpty() then begin
                        PurchGetReceipt_LC.SetPurchHeader(PurchaseHeader_LT);
                        PurchGetReceipt_LC.CreateInvLines(PurchRcptLine_LT);
                    end;
                end;
            until PostedWhseReceiptLine_LT.Next() = 0;

        if OpenForm_P then begin
            Clear(PurchaseHeader_LT);
            PurchaseHeader_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type"::Invoice);
            PurchaseHeader_LT.SetRange("BET FN Warehouse Receipt No", PostedWhseRcptHeader_PT."Whse. Receipt No.");
            PurchaseInvoices_LP.SetTableView(PurchaseHeader_LT);
            PurchaseInvoices_LP.Run();
        end;
    end;

    /// <summary>
    /// "Gezählte Menge Anteil QS" muss 0 sein, wenn Avis errichtet werden soll.
    /// [quality-check] [advice]
    /// </summary>
    /// <param name="WhsRecHeader_PT"></param>
    procedure BETFNCheckQty2Quality(WhsRecHeader_PT: Record "Warehouse Receipt Header")
    var
        WhsRecLine_LT: Record "Warehouse Receipt Line";
        MustBeZeroInAllLinesErr: Label '''%1'' must be 0 in all lines if an advice should be created.', Comment = '%1';
    begin
        if not WhsRecHeader_PT."BET FN Create Advice" then
            exit;

        WhsRecLine_LT.Reset();
        WhsRecLine_LT.SetRange("No.", WhsRecHeader_PT."No.");
        WhsRecLine_LT.SetFilter("BET FN Quantity To Rc Part QM", '<>%1', 0);
        if not WhsRecLine_LT.IsEmpty() then
            Error(MustBeZeroInAllLinesErr, WhsRecLine_LT.FieldCaption("BET FN Quantity To Rc Part QM"));
    end;

    /// <summary>
    /// Umlagerung QS für Bestellungen und Avise
    /// [quality-check] [advice]
    /// </summary>
    /// <param name="PostedWhsRecNo_P"></param>
    procedure BETFNTransfer2Quality(PostedWhsRecNo_P: Code[20])
    var
        TempAdviceHeader_LTT: Record "BET FN Advice Header" temporary;
        AdviceLine_LT: Record "BET FN Advice Line";
        TempAdviceLine_LTT: Record "BET FN Advice Line" temporary;
        ItemJnlLine_LT: Record "Item Journal Line";
        PostedWhsRecHeader_LT: Record "Posted Whse. Receipt Header";
        PostedWhsRecLine_LT: Record "Posted Whse. Receipt Line";
        TempWarehouseReceiptHeader: Record "Warehouse Receipt Header" temporary;
        AdviceMgt_LC: Codeunit "BET FN Advice Mgt";
        ItemJnlPostLine_LC: Codeunit "Item Jnl.-Post Line";
        Dialog_L: Dialog;
        Count_L: Integer;
        Index_L: Integer;
        IsHandled: Boolean;
        PostTransferQmLbl: Label 'Post transfer QM/2.Quality @1@@@@@@@@@@@@@';
    begin
        PostedWhsRecHeader_LT.Get(PostedWhsRecNo_P);
        if PostedWhsRecHeader_LT."BET FN Create Advice" then
            exit;

        PostedWhsRecLine_LT.Reset();
        PostedWhsRecLine_LT.SetRange("No.", PostedWhsRecHeader_LT."No.");
        PostedWhsRecLine_LT.SetFilter("BET FN Quantity To Rc Part QM", '>%1', 0);
        PostedWhsRecLine_LT.SetFilter("Source Type", '%1|%2', Database::"Purchase Line", Database::"BET FN Advice Line");
        if PostedWhsRecLine_LT.Find('-') then begin
            Dialog_L.Open(PostTransferQmLbl);
            Count_L := PostedWhsRecLine_LT.Count();
            repeat
                Index_L := Index_L + 1;
                Dialog_L.Update(1, Round(Index_L / Count_L * 10000, 1));
                Clear(TempAdviceHeader_LTT);
                Clear(TempAdviceLine_LTT);

                TempAdviceHeader_LTT."Target Location Code" := PostedWhsRecLine_LT."Location Code";

                TempAdviceLine_LTT."Document No." := PostedWhsRecLine_LT."No.";
                TempAdviceLine_LTT."Item No." := PostedWhsRecLine_LT."Item No.";
                TempAdviceLine_LTT."Variant Code" := PostedWhsRecLine_LT."Variant Code";
                TempAdviceLine_LTT."Qty.to Receive Part QM" := PostedWhsRecLine_LT."BET FN Quantity To Rc Part QM";
                TempAdviceLine_LTT."Line No." := PostedWhsRecLine_LT."Line No.";
                TempAdviceLine_LTT."Origin Order No." := PostedWhsRecLine_LT."BET FN Order No";

                Clear(AdviceMgt_LC);
                Clear(ItemJnlLine_LT);
                Clear(TempWarehouseReceiptHeader);
                TempWarehouseReceiptHeader."Posting Date" := PostedWhsRecHeader_LT."Posting Date";
                AdviceMgt_LC.SetWhseReceiptHeader(TempWarehouseReceiptHeader);
                AdviceMgt_LC.CreateItemJnlLineTransferQM(TempAdviceHeader_LTT,
                                                            TempAdviceLine_LTT,
                                                            ItemJnlLine_LT,
                                                            TempAdviceLine_LTT."Document No.");

                IsHandled := false;
                OnBeforePostItemJnlLine(ItemJnlLine_LT, PostedWhsRecLine_LT, IsHandled);
                if not IsHandled then begin
                    Clear(ItemJnlPostLine_LC);
                    ItemJnlPostLine_LC.Run(ItemJnlLine_LT);
                end;

                if PostedWhsRecLine_LT."Source Type" = Database::"BET FN Advice Line" then begin
                    AdviceLine_LT.ReadIsolation := AdviceLine_LT.ReadIsolation::UpdLock;

                    if AdviceLine_LT.Get(PostedWhsRecLine_LT."Source No.", PostedWhsRecLine_LT."Source Line No.") then begin
                        AdviceLine_LT.Validate("Qty. Received Part QM", AdviceLine_LT."Qty. Received Part QM" + PostedWhsRecLine_LT."BET FN Quantity To Rc Part QM");
                        AdviceLine_LT."Qty.to Receive Part QM" := 0;
                        AdviceLine_LT."Qty.to Receive Part QM (Base)" := 0;
                        AdviceLine_LT.Modify();
                    end;
                end;
            until PostedWhsRecLine_LT.Next() = 0;

            Dialog_L.Close();
        end;
    end;

    procedure LookupItemNo2_FN(var PostedWhsRecLine: Record "Posted Whse. Receipt Line")
    var
        Item_LT: Record Item;
    begin
        Item_LT.Reset();
        Item_LT.Get(PostedWhsRecLine."Item No.");
        if Page.RunModal(0, Item_LT) = Action::LookupOK then;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostItemJnlLine(var ItemJnlLine: Record "Item Journal Line"; PostedWhsRecLine: Record "Posted Whse. Receipt Line"; var IsHandled: Boolean)
    begin
    end;
}

