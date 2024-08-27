/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138682 "BET FN Undo Ret Rcpt Ln Funcs"
{


    /// <summary>
    /// FillFNFieldsInPostItemJnlLine.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="ReturnReceiptLine_PT">Record "Return Receipt Line".</param>
    procedure FillFNFieldsInPostItemJnlLine(var ItemJournalLine_PT: Record "Item Journal Line"; ReturnReceiptLine_PT: Record "Return Receipt Line")
    begin
        // beterna SKe 15.07.2019
        //Fill fashion fields inCOD5816 Undo Return Receipt Line PostItemJournalLine()
        ItemJournalLine_PT."Item Category Code" := ReturnReceiptLine_PT."Item Category Code";
        //ItemJournalLine_PT."Product Group Code" := "Product Group Code";  // beterna CLI 09.12.2018
        ItemJournalLine_PT."BET FN Colour" := ReturnReceiptLine_PT."BET FN Colour";
        ItemJournalLine_PT."BET FN Size Run" := ReturnReceiptLine_PT."BET FN Size Run";
        ItemJournalLine_PT."BET FN Size" := ReturnReceiptLine_PT."BET FN Size";
        ItemJournalLine_PT."BET FN Identification Nos Type" := ReturnReceiptLine_PT."BET FN Identification Nos Type";
        ItemJournalLine_PT."BET FN Gross Sales Price LCY" := ReturnReceiptLine_PT."BET FN Gross Sales Price LCY";
        ItemJournalLine_PT."BET FN Label Price LCY" := ReturnReceiptLine_PT."BET FN Label Price LCY";
        ItemJournalLine_PT."BET FN EAN Code" := ReturnReceiptLine_PT."BET FN EAN Code";
        ItemJournalLine_PT."BET FN Season" := ReturnReceiptLine_PT."BET FN Season";
        ItemJournalLine_PT."BET FN Order Season" := ReturnReceiptLine_PT."BET FN Order Season";
        ItemJournalLine_PT."BET FN Brand" := ReturnReceiptLine_PT."BET FN Brand";
        ItemJournalLine_PT."BET FN Division" := ReturnReceiptLine_PT."BET FN Division";
        ItemJournalLine_PT."BET FN Main Waregroup" := ReturnReceiptLine_PT."BET FN Main Waregroup";
        ItemJournalLine_PT."BET FN Source Document No" := ReturnReceiptLine_PT."Document No.";
        ItemJournalLine_PT."BET FN Order Type Variable" := ReturnReceiptLine_PT."BET FN Order Type Variable";
        ItemJournalLine_PT."BET FN FDim1" := ReturnReceiptLine_PT."BET FN FDim1";
        ItemJournalLine_PT."BET FN FDim2" := ReturnReceiptLine_PT."BET FN FDim2";
        ItemJournalLine_PT."BET FN FDim3" := ReturnReceiptLine_PT."BET FN FDim3";
        ItemJournalLine_PT."BET FN FDim4" := ReturnReceiptLine_PT."BET FN FDim4";
        ItemJournalLine_PT."BET FN FDim5" := ReturnReceiptLine_PT."BET FN FDim5";
        ItemJournalLine_PT."BET FN FDim6" := ReturnReceiptLine_PT."BET FN FDim6";
        ItemJournalLine_PT."BET FN FDim7" := ReturnReceiptLine_PT."BET FN FDim7";
        ItemJournalLine_PT."BET FN FDim8" := ReturnReceiptLine_PT."BET FN FDim8";
        ItemJournalLine_PT."BET FN FDim9" := ReturnReceiptLine_PT."BET FN FDim9";
        ItemJournalLine_PT."BET FN FDim10" := ReturnReceiptLine_PT."BET FN FDim10";
        //BEDAV TK 29.10.2015 Ticket 537
        ItemJournalLine_PT."BET FN VAT Bus Posting Gr Pr" := ReturnReceiptLine_PT."VAT Bus. Posting Group";
        ItemJournalLine_PT."BET FN VAT Prod Posting Group" := ReturnReceiptLine_PT."VAT Prod. Posting Group";

    end;
}

