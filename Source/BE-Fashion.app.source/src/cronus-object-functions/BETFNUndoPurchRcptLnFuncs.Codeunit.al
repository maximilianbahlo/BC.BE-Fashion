/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138681 "BET FN Undo PurchRcpt Ln Funcs"
{


    /// <summary>
    /// FillFNFieldsInPostItemJnlLine.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="PurchRcptHeader_PT">Record "Purch. Rcpt. Header".</param>
    /// <param name="PurchRcptLine_PT">Record "Purch. Rcpt. Line".</param>
    procedure FillFNFieldsInPostItemJnlLine(var ItemJournalLine_PT: Record "Item Journal Line"; PurchRcptHeader_PT: Record "Purch. Rcpt. Header"; PurchRcptLine_PT: Record "Purch. Rcpt. Line")
    var
        Item_LT: Record Item;
    begin
        // beterna SKe 12.07.2019
        //Fill fashion fields inCOD5813 Undo Purchase Receipt Line PostItemJournalLine()
        ItemJournalLine_PT."Item Category Code" := PurchRcptLine_PT."Item Category Code";
        //ItemJournalLine_PT."Product Group Code" := "Product Group Code";  // beterna CLI 09.12.2018
        ItemJournalLine_PT."BET FN Colour" := PurchRcptLine_PT."BET FN Colour";
        ItemJournalLine_PT."BET FN Statistic Colour Code" := PurchRcptLine_PT."BET FN Statistic Colour Code";
        // BEDAV USC 16.10.15
        ItemJournalLine_PT."BET FN Size Run" := PurchRcptLine_PT."BET FN Size Run";
        ItemJournalLine_PT."BET FN Size" := PurchRcptLine_PT."BET FN Size";
        ItemJournalLine_PT."BET FN Identification Nos Type" := PurchRcptLine_PT."BET FN Identification Nos Type";
        ItemJournalLine_PT."BET FN Gross Sales Price LCY" := PurchRcptLine_PT."BET FN Gross Sales Price LCY";
        ItemJournalLine_PT."BET FN Label Price LCY" := PurchRcptLine_PT."BET FN Label Price LCY";
        ItemJournalLine_PT."BET FN EAN Code" := PurchRcptLine_PT."BET FN EAN Code";
        ItemJournalLine_PT."BET FN Season" := PurchRcptLine_PT."BET FN Season";
        ItemJournalLine_PT."BET FN Order Season" := PurchRcptLine_PT."BET FN Order Season";
        ItemJournalLine_PT."BET FN Brand" := PurchRcptLine_PT."BET FN Brand";
        ItemJournalLine_PT."BET FN Division" := PurchRcptLine_PT."BET FN Division";
        ItemJournalLine_PT."BET FN Main Waregroup" := PurchRcptLine_PT."BET FN Main Waregroup";
        ItemJournalLine_PT."BET FN Campaign No" := PurchRcptLine_PT."BET FN Campaign No";
        ItemJournalLine_PT."BET FN Label Type" := PurchRcptLine_PT."BET FN Label Type";
#pragma warning disable AL0432
        ItemJournalLine_PT."BET FN Vendor Item No" := CopyStr(PurchRcptLine_PT."Vendor Item No.", 1, MaxStrLen(ItemJournalLine_PT."BET FN Vendor Item No"));
#pragma warning restore AL0432
        ItemJournalLine_PT."BET FN Vendor Item No 50" := PurchRcptLine_PT."Vendor Item No.";
        ItemJournalLine_PT."BET FN Vendor No" := PurchRcptLine_PT."Buy-from Vendor No.";
        ItemJournalLine_PT."BET FN Source Document No" := PurchRcptLine_PT."Document No.";
        ItemJournalLine_PT."BET FN Source Purchaser Code" := PurchRcptLine_PT."BET FN Purchaser Code";
        ItemJournalLine_PT."BET FN Order Type Variable" := PurchRcptLine_PT."BET FN Order Type Variable";
        ItemJournalLine_PT."BET FN Purchase Type" := PurchRcptLine_PT."BET FN Purchase Type";
        ItemJournalLine_PT."BET FN Sales Zone" := PurchRcptLine_PT."BET FN Sales Zone";
        ItemJournalLine_PT."BET FN FDim1" := PurchRcptLine_PT."BET FN FDim1";
        ItemJournalLine_PT."BET FN FDim2" := PurchRcptLine_PT."BET FN FDim2";
        ItemJournalLine_PT."BET FN FDim3" := PurchRcptLine_PT."BET FN FDim3";
        ItemJournalLine_PT."BET FN FDim4" := PurchRcptLine_PT."BET FN FDim4";
        ItemJournalLine_PT."BET FN FDim5" := PurchRcptLine_PT."BET FN FDim5";
        ItemJournalLine_PT."BET FN FDim6" := PurchRcptLine_PT."BET FN FDim6";
        ItemJournalLine_PT."BET FN FDim7" := PurchRcptLine_PT."BET FN FDim7";
        ItemJournalLine_PT."BET FN FDim8" := PurchRcptLine_PT."BET FN FDim8";
        ItemJournalLine_PT."BET FN FDim9" := PurchRcptLine_PT."BET FN FDim9";
        ItemJournalLine_PT."BET FN FDim10" := PurchRcptLine_PT."BET FN FDim10";
        Item_LT.Get(PurchRcptLine_PT."No.");
        ItemJournalLine_PT."BET FN VAT Bus Posting Gr Pr" := Item_LT."VAT Bus. Posting Gr. (Price)";

    end;

    /// <summary>
    /// FillFNFieldsInInsertNewReceiptLine.
    /// </summary>
    /// <param name="NewPurchRcptLine_PT">VAR Record "Purch. Rcpt. Line".</param>
    /// <param name="OldPurchRcptLine_PT">Record "Purch. Rcpt. Line".</param>
    procedure FillFNFieldsInInsertNewReceiptLine(var NewPurchRcptLine_PT: Record "Purch. Rcpt. Line"; OldPurchRcptLine_PT: Record "Purch. Rcpt. Line")
    begin
        // beterna SKe 12.07.2019
        //Fill fashion fields inCOD5813 Undo Purchase Receipt Line InsertNewReceiptLine()
        NewPurchRcptLine_PT."BET FN Amount" := -OldPurchRcptLine_PT."BET FN Amount";
        NewPurchRcptLine_PT."BET FN Amount LCY" := -OldPurchRcptLine_PT."BET FN Amount LCY";

    end;

    /// <summary>
    /// UpdateReceivedNotInvoicedOnWhseRecHeader.
    /// </summary>
    /// <param name="PurchRcptLine_PT">VAR Record "Purch. Rcpt. Line".</param>
    procedure UpdateReceivedNotInvoicedOnWhseRecHeader(var PurchRcptLine_PT: Record "Purch. Rcpt. Line")
    var
        TempPurchRcptHeader_LTT: Record "Purch. Rcpt. Header" temporary;
    begin
        // beterna SKe 15.07.2019
        // Setzt "Received Not Invoiced" bei Storno der Einkauslieferzeile
        GetCanceledWhseReceiveHeaders(PurchRcptLine_PT, TempPurchRcptHeader_LTT);
        ModifyWhseReceiveHeaders(PurchRcptLine_PT, TempPurchRcptHeader_LTT);
    end;

    /// <summary>
    /// GetCanceledWhseReceiveHeaders.
    /// </summary>
    /// <param name="PurchRcptLine_PT">VAR Record "Purch. Rcpt. Line".</param>
    /// <param name="PurchRcptHeader_PTT">Temporary VAR Record "Purch. Rcpt. Header".</param>
    procedure GetCanceledWhseReceiveHeaders(var PurchRcptLine_PT: Record "Purch. Rcpt. Line"; var PurchRcptHeader_PTT: Record "Purch. Rcpt. Header" temporary)
    var
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
    begin
        // beterna SKe 15.07.2019
        // Einkaufslieferköpfe aus stornierten Einkaufslieferzeilen sammeln.
        PurchRcptLine_LT.CopyFilters(PurchRcptLine_LT);
        PurchRcptLine_LT.SetRange(Correction, true); // beterna SKe 15.07.2019 todo
        if PurchRcptLine_LT.FindSet() then
            repeat
                if not PurchRcptHeader_PTT.Get(PurchRcptLine_LT."Document No.") then begin
                    PurchRcptHeader_PTT.Init();
                    PurchRcptHeader_PTT."No." := PurchRcptLine_LT."Document No.";
                    PurchRcptHeader_PTT.Insert();
                end;
            until PurchRcptLine_LT.Next() = 0;
    end;

    /// <summary>
    /// ModifyWhseReceiveHeaders.
    /// </summary>
    /// <param name="PurchRcptLine_PT">VAR Record "Purch. Rcpt. Line".</param>
    /// <param name="PurchRcptHeader_PTT">Temporary VAR Record "Purch. Rcpt. Header".</param>
    procedure ModifyWhseReceiveHeaders(var PurchRcptLine_PT: Record "Purch. Rcpt. Line"; var PurchRcptHeader_PTT: Record "Purch. Rcpt. Header" temporary)
    var
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
    begin
        // beterna SKe 15.07.2019
        // "Received not Invoiced" auf EK-Lieferkopf setzen.
        PurchRcptHeader_PTT.Reset();
        if PurchRcptHeader_PTT.FindSet() then
            repeat
                PurchRcptLine_PT.Reset();
                PurchRcptLine_PT.SetRange("Document No.", PurchRcptHeader_PTT."No.");
                PurchRcptLine_PT.SetFilter("Qty. Rcd. Not Invoiced", '<>%1', 0);
                if PurchRcptLine_PT.IsEmpty() then begin
                    PurchRcptHeader_LT.Get(PurchRcptHeader_PTT."No.");
                    if PurchRcptHeader_LT."BET FN Received Not Invoiced" then begin
                        PurchRcptHeader_LT."BET FN Received Not Invoiced" := false;
                        PurchRcptHeader_LT.Modify();
                    end;
                end;
            until PurchRcptHeader_PTT.Next() = 0;
    end;

    /// <summary>
    /// CheckPurchRcptLine_FN.
    /// </summary>
    /// <param name="PurchRcptLine_PT">VAR Record "Purch. Rcpt. Line".</param>
    procedure CheckPurchRcptLine_FN(var PurchRcptLine_PT: Record "Purch. Rcpt. Line")
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        AutoRepostingErr: Label 'Automatic reposting must not be undone for consignment returns.';
    begin
        PurchRcptLine_PT.TestField("BET FN Quantity In Invoice", 0);

        if not BETFNEDISetup.Get() then
            exit;

        if (PurchRcptLine_PT."BET FN Order Type Variable" = '') and (BETFNEDISetup."Def. Order Type Purch. Diff" = '') then
            exit;

        if PurchRcptLine_PT."BET FN Order Type Variable" = BETFNEDISetup."Def. Order Type Purch. Diff" then
            Error(AutoRepostingErr);
    end;
}

