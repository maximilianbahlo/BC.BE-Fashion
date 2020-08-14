codeunit 5138681 "Undo Purch. Receipt Line Fcts."
{
    // beterna SKe 12.07.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInPostItemJnlLine(var ItemJournalLine_PT: Record "Item Journal Line"; PurchRcptHeader_PT: Record "Purch. Rcpt. Header"; PurchRcptLine_PT: Record "Purch. Rcpt. Line")
    var
        Item_LT: Record Item;
    begin
        // beterna SKe 12.07.2019
        // FN-Felder füllen in COD5813 Undo Purchase Receipt Line PostItemJournalLine()
        ItemJournalLine_PT."Item Category Code" := PurchRcptLine_PT."Item Category Code";
        //ItemJournalLine_PT."Product Group Code" := "Product Group Code";  // beterna CLI 09.12.2018
        ItemJournalLine_PT.Colour := PurchRcptLine_PT.Colour;
        ItemJournalLine_PT."Statistic Colour Code" := PurchRcptLine_PT."Statistic Colour Code";
        // BEDAV USC 16.10.15
        ItemJournalLine_PT."Size Run" := PurchRcptLine_PT."Size Run";
        ItemJournalLine_PT.Size := PurchRcptLine_PT.Size;
        ItemJournalLine_PT."Ident Numbers Type" := PurchRcptLine_PT."Ident Numbers Type";
        ItemJournalLine_PT."Gross Sales Price (LCY)" := PurchRcptLine_PT."Gross Sales Price (LCY)";
        ItemJournalLine_PT."Label Price (LCY)" := PurchRcptLine_PT."Label Price (LCY)";
        ItemJournalLine_PT."EAN-Code" := PurchRcptLine_PT."EAN-Code";
        ItemJournalLine_PT.Season := PurchRcptLine_PT.Season;
        ItemJournalLine_PT."Order Season" := PurchRcptLine_PT."Order Season";
        ItemJournalLine_PT.Brand := PurchRcptLine_PT.Brand;
        ItemJournalLine_PT.Division := PurchRcptLine_PT.Division;
        ItemJournalLine_PT."Main Waregroup" := PurchRcptLine_PT."Main Waregroup";
        ItemJournalLine_PT."Campaign No." := PurchRcptLine_PT."Campaign No.";
        ItemJournalLine_PT."Label Type" := PurchRcptLine_PT."Label Type";
        ItemJournalLine_PT."Vendor Item No." := PurchRcptLine_PT."Vendor Item No.";
        ItemJournalLine_PT."Vendor No." := PurchRcptLine_PT."Buy-from Vendor No.";
        ItemJournalLine_PT."Source Document No." := PurchRcptLine_PT."Document No.";
        ItemJournalLine_PT."Source Purchaser Code" := PurchRcptLine_PT."Purchaser Code";
        ItemJournalLine_PT."Order Type (fix)" := PurchRcptLine_PT."Order Type (fix)";
        ItemJournalLine_PT."Order Type (variable)" := PurchRcptLine_PT."Order Type (variable)";
        ItemJournalLine_PT."Purchase Type" := PurchRcptLine_PT."Purchase Type";
        ItemJournalLine_PT."Sales Zone" := PurchRcptLine_PT."Sales Zone";
        ItemJournalLine_PT.FDim1 := PurchRcptLine_PT.FDim1;
        ItemJournalLine_PT.FDim2 := PurchRcptLine_PT.FDim2;
        ItemJournalLine_PT.FDim3 := PurchRcptLine_PT.FDim3;
        ItemJournalLine_PT.FDim4 := PurchRcptLine_PT.FDim4;
        ItemJournalLine_PT.FDim5 := PurchRcptLine_PT.FDim5;
        ItemJournalLine_PT.FDim6 := PurchRcptLine_PT.FDim6;
        ItemJournalLine_PT.FDim7 := PurchRcptLine_PT.FDim7;
        ItemJournalLine_PT.FDim8 := PurchRcptLine_PT.FDim8;
        ItemJournalLine_PT.FDim9 := PurchRcptLine_PT.FDim9;
        ItemJournalLine_PT.FDim10 := PurchRcptLine_PT.FDim10;
        Item_LT.Get(PurchRcptLine_PT."No.");
        ItemJournalLine_PT."VAT Bus. Posting Gr. (Price)" := Item_LT."VAT Bus. Posting Gr. (Price)";

    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInInsertNewReceiptLine(var NewPurchRcptLine_PT: Record "Purch. Rcpt. Line"; OldPurchRcptLine_PT: Record "Purch. Rcpt. Line")
    begin
        // beterna SKe 12.07.2019
        // FN-Felder füllen in COD5813 Undo Purchase Receipt Line InsertNewReceiptLine()
        NewPurchRcptLine_PT.Amount := -OldPurchRcptLine_PT.Amount;
        NewPurchRcptLine_PT."Amount (LCY)" := -OldPurchRcptLine_PT."Amount (LCY)";

    end;

    [Scope('OnPrem')]
    procedure CheckIfUncanceledAdviceExists(var PurchRcptLine_PT: Record "Purch. Rcpt. Line"; PostedWhseReceiptLine_PT: Record "Posted Whse. Receipt Line"; var PostedWhseRcptLineFound_P: Boolean; DocLineNo_P: Integer)
    var
        AdviceMgt_LC: Codeunit "Advice Mgt.";
        ReceiptBelongsToAdviceErr: Label 'For Receipt %1 belongs to an Advice. Please use the Cancel function at Advice.', Comment = '%1';
    begin
        // beterna SKe 15.07.2019
        // Prüfen, ob nicht stornierte Avise existieren
        if PostedWhseRcptLineFound_P then
            if AdviceMgt_LC.CheckUncanceledAdviceExists(PostedWhseReceiptLine_PT) then
                Error(ReceiptBelongsToAdviceErr, PurchRcptLine_PT."Document No.");
    end;

    [Scope('OnPrem')]
    procedure UpdateReceivedNotInvoicedOnWhseRecHeader(var PurchRcptLine_PT: Record "Purch. Rcpt. Line")
    var
        PurchRcptHeader_LTT: Record "Purch. Rcpt. Header" temporary;
    begin
        // beterna SKe 15.07.2019
        // Setzt "Received Not Invoiced" bei Storno der Einkauslieferzeile
        GetCanceledWhseReceiveHeaders(PurchRcptLine_PT, PurchRcptHeader_LTT);
        ModifyWhseReceiveHeaders(PurchRcptLine_PT, PurchRcptHeader_LTT);
    end;

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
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
                    if PurchRcptHeader_LT."Received Not Invoiced" then begin
                        PurchRcptHeader_LT."Received Not Invoiced" := false;
                        PurchRcptHeader_LT.Modify();
                    end;
                end;
            until PurchRcptHeader_PTT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CheckPurchRcptLine_FN(var PurchRcptLine_PT: Record "Purch. Rcpt. Line")
    begin
        // beterna SKe 15.07.2019
        // Fashion Checks
        PurchRcptLine_PT.TestField("Quantity in Invoice", 0);
    end;
}

