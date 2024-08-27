/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079423 "BET FN Undo Ret Shpt Ln Funcs"
{


    /// <summary>
    /// FillFNFieldsInPostItemJnlLine.
    /// </summary>
    /// <param name="ReturnShptLine_PT">Record "Return Shipment Line".</param>
    /// <param name="ItemJnlLine_PT">VAR Record "Item Journal Line".</param>
    procedure FillFNFieldsInPostItemJnlLine(ReturnShptLine_PT: Record "Return Shipment Line"; var ItemJnlLine_PT: Record "Item Journal Line")
    begin
        // beterna SKe 21.06.2019
        //Fill fashion fields inPostItemJnlLine_PT().
        ItemJnlLine_PT."Item Category Code" := ReturnShptLine_PT."Item Category Code";
        //ItemJnlLine_PT."Product Group Code" := "Product Group Code";  // beterna CLI 09.12.2018
        ItemJnlLine_PT."BET FN Colour" := ReturnShptLine_PT."BET FN Colour";
        ItemJnlLine_PT."BET FN Statistic Colour Code" := ReturnShptLine_PT."BET FN Statistic Colour Code";
        // BEDAV USC 16.10.15
        ItemJnlLine_PT."BET FN Size Run" := ReturnShptLine_PT."BET FN Size Run";
        ItemJnlLine_PT."BET FN Size" := ReturnShptLine_PT."BET FN Size";
        ItemJnlLine_PT."BET FN Identification Nos Type" := ReturnShptLine_PT."BET FN Identification Nos Type";
        ItemJnlLine_PT."BET FN Gross Sales Price LCY" := ReturnShptLine_PT."BET FN Gross Sales Price LCY";
        ItemJnlLine_PT."BET FN Label Price LCY" := ReturnShptLine_PT."BET FN Label Price LCY";
        ItemJnlLine_PT."BET FN EAN Code" := ReturnShptLine_PT."BET FN EAN Code";
        ItemJnlLine_PT."BET FN Season" := ReturnShptLine_PT."BET FN Season";
        ItemJnlLine_PT."BET FN Order Season" := ReturnShptLine_PT."BET FN Order Season";
        ItemJnlLine_PT."BET FN Brand" := ReturnShptLine_PT."BET FN Brand";
        ItemJnlLine_PT."BET FN Division" := ReturnShptLine_PT."BET FN Division";
        ItemJnlLine_PT."BET FN Main Waregroup" := ReturnShptLine_PT."BET FN Main Waregroup";
        ItemJnlLine_PT."BET FN Campaign No" := ReturnShptLine_PT."BET FN Campaign No";
        ItemJnlLine_PT."BET FN Label Type" := ReturnShptLine_PT."BET FN Label Type";
#pragma warning disable AL0432
        ItemJnlLine_PT."BET FN Vendor Item No" := CopyStr(ReturnShptLine_PT."Vendor Item No.", 1, MaxStrLen(ItemJnlLine_PT."BET FN Vendor Item No"));
#pragma warning restore AL0432
        ItemJnlLine_PT."BET FN Vendor Item No 50" := ReturnShptLine_PT."Vendor Item No.";
        ItemJnlLine_PT."BET FN Vendor No" := ReturnShptLine_PT."Buy-from Vendor No.";
        ItemJnlLine_PT."BET FN Source Document No" := ReturnShptLine_PT."Document No.";
        ItemJnlLine_PT."BET FN Source Purchaser Code" := ReturnShptLine_PT."BET FN Purchaser Code";
        ItemJnlLine_PT."BET FN Order Type Variable" := ReturnShptLine_PT."BET FN Order Type Variable";
        ItemJnlLine_PT."BET FN FDim1" := ReturnShptLine_PT."BET FN FDim1";
        ItemJnlLine_PT."BET FN FDim2" := ReturnShptLine_PT."BET FN FDim2";
        ItemJnlLine_PT."BET FN FDim3" := ReturnShptLine_PT."BET FN FDim3";
        ItemJnlLine_PT."BET FN FDim4" := ReturnShptLine_PT."BET FN FDim4";
        ItemJnlLine_PT."BET FN FDim5" := ReturnShptLine_PT."BET FN FDim5";
        ItemJnlLine_PT."BET FN FDim6" := ReturnShptLine_PT."BET FN FDim6";
        ItemJnlLine_PT."BET FN FDim7" := ReturnShptLine_PT."BET FN FDim7";
        ItemJnlLine_PT."BET FN FDim8" := ReturnShptLine_PT."BET FN FDim8";
        ItemJnlLine_PT."BET FN FDim9" := ReturnShptLine_PT."BET FN FDim9";
        ItemJnlLine_PT."BET FN FDim10" := ReturnShptLine_PT."BET FN FDim10";
        // BEDAV TK 29.10.2015 ... Ticket 537
        ItemJnlLine_PT."BET FN VAT Bus Posting Gr Pr" := ReturnShptLine_PT."VAT Bus. Posting Group";
        ItemJnlLine_PT."BET FN VAT Prod Posting Group" := ReturnShptLine_PT."VAT Prod. Posting Group";

    end;
}

