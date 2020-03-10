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
        with PurchRcptLine_PT do begin
            ItemJournalLine_PT."Item Category Code" := "Item Category Code";
            //ItemJournalLine_PT."Product Group Code" := "Product Group Code";  // beterna CLI 09.12.2018
            ItemJournalLine_PT.Colour := Colour;
            ItemJournalLine_PT."Statistic Colour Code" := "Statistic Colour Code";  // BEDAV USC 16.10.15
            ItemJournalLine_PT."Size Run" := "Size Run";
            ItemJournalLine_PT.Size := Size;
            ItemJournalLine_PT."Ident Numbers Type" := "Ident Numbers Type";
            ItemJournalLine_PT."Gross Sales Price (LCY)" := "Gross Sales Price (LCY)";
            ItemJournalLine_PT."Label Price (LCY)" := "Label Price (LCY)";
            ItemJournalLine_PT."EAN-Code" := "EAN-Code";
            ItemJournalLine_PT.Season := Season;
            ItemJournalLine_PT."Order Season" := "Order Season";
            ItemJournalLine_PT.Brand := Brand;
            ItemJournalLine_PT.Division := Division;
            ItemJournalLine_PT."Main Waregroup" := "Main Waregroup";
            ItemJournalLine_PT."Campaign No." := "Campaign No.";
            ItemJournalLine_PT."Label Type" := "Label Type";
            ItemJournalLine_PT."Vendor Item No." := "Vendor Item No.";
            ItemJournalLine_PT."Vendor No." := "Buy-from Vendor No.";
            ItemJournalLine_PT."Source Document No." := "Document No.";
            ItemJournalLine_PT."Source Purchaser Code" := "Purchaser Code";
            ItemJournalLine_PT."Order Type (fix)" := "Order Type (fix)";
            ItemJournalLine_PT."Order Type (variable)" := "Order Type (variable)";
            ItemJournalLine_PT."Purchase Type" := "Purchase Type";
            ItemJournalLine_PT."Sales Zone" := "Sales Zone";
            ItemJournalLine_PT.FDim1 := FDim1;
            ItemJournalLine_PT.FDim2 := FDim2;
            ItemJournalLine_PT.FDim3 := FDim3;
            ItemJournalLine_PT.FDim4 := FDim4;
            ItemJournalLine_PT.FDim5 := FDim5;
            ItemJournalLine_PT.FDim6 := FDim6;
            ItemJournalLine_PT.FDim7 := FDim7;
            ItemJournalLine_PT.FDim8 := FDim8;
            ItemJournalLine_PT.FDim9 := FDim9;
            ItemJournalLine_PT.FDim10 := FDim10;
            Item_LT.Get("No.");
            ItemJournalLine_PT."VAT Bus. Posting Gr. (Price)" := Item_LT."VAT Bus. Posting Gr. (Price)";
        end;
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInInsertNewReceiptLine(var NewPurchRcptLine_PT: Record "Purch. Rcpt. Line"; OldPurchRcptLine_PT: Record "Purch. Rcpt. Line")
    begin
        // beterna SKe 12.07.2019
        // FN-Felder füllen in COD5813 Undo Purchase Receipt Line InsertNewReceiptLine()
        with OldPurchRcptLine_PT do begin
            NewPurchRcptLine_PT.Amount := -Amount;
            NewPurchRcptLine_PT."Amount (LCY)" := -"Amount (LCY)";
        end;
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

