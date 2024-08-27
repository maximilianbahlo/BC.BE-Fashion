/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079438 "BET FN Undo Sales Shpt Ln Func"
{
    // beterna SKe 16.04.2019 - erstellt.

    Permissions = tabledata "Sales Shipment Header" = rm;


    /// <summary>
    /// CancelGLAndResourceLines.
    /// </summary>
    /// <param name="SalesShipmentLine_PT">VAR Record "Sales Shipment Line".</param>
    /// <param name="IsHandled_P">Boolean.</param>
    procedure CancelGLAndResourceLines(var SalesShipmentLine_PT: Record "Sales Shipment Line"; var IsHandled_P: Boolean)
    begin
        // beterna SKe 16.04.2019
        // Stornofunktion von Resourcen- und Sachkontozeilen in der VK-Lieferung. Funktionalität in Fashion bisher nicht funktionsfähig
    end;

    /// <summary>
    /// UpdateShippedNotInvoicedOnSalesShptHeader.
    /// </summary>
    /// <param name="SalesShptLine_PT">VAR Record "Sales Shipment Line".</param>
    procedure UpdateShippedNotInvoicedOnSalesShptHeader(var SalesShptLine_PT: Record "Sales Shipment Line")
    var
        TempSalesShptHeaderBuffer_LTT: Record "Sales Shipment Header" temporary;
    begin
        // beterna SKe 16.04.2019
        // Setzt "Shipped Not Invoiced" bei Storno der Verkaufslieferzeile
        // Ersetzt das Konzept über temp. Tabelle "SalesShptHeaderTemp_GTT" Fkt. ModifySalesShpmtHeaders_FN() in CU 5815.
        GetCanceledSalesShipHeaders(SalesShptLine_PT, TempSalesShptHeaderBuffer_LTT);
        ModifySalesShpmtHeaders_FN(TempSalesShptHeaderBuffer_LTT);
    end;

    /// <summary>
    /// GetCanceledSalesShipHeaders.
    /// </summary>
    /// <param name="SalesShipmentLine_PT">VAR Record "Sales Shipment Line".</param>
    /// <param name="SalesShptHeaderBuffer_PTT">Temporary VAR Record "Sales Shipment Header".</param>
    procedure GetCanceledSalesShipHeaders(var SalesShipmentLine_PT: Record "Sales Shipment Line"; var SalesShptHeaderBuffer_PTT: Record "Sales Shipment Header" temporary)
    var
        SalesShipmentLine_LT: Record "Sales Shipment Line";
    begin
        // beterna SKe 16.04.2019
        // Verkaufslieferköpfe aus stornierten Verkaufslieferzeilen sammeln.
        SalesShipmentLine_LT.CopyFilters(SalesShipmentLine_PT);
        SalesShipmentLine_LT.SetRange(Correction, true); // wird bei Buchung in CU 5815 gefiltert/gesetzt
        if SalesShipmentLine_LT.FindSet() then
            repeat
                if not SalesShptHeaderBuffer_PTT.Get(SalesShipmentLine_PT."Document No.") then begin
                    SalesShptHeaderBuffer_PTT.Init();
                    SalesShptHeaderBuffer_PTT."No." := SalesShipmentLine_PT."Document No.";
                    SalesShptHeaderBuffer_PTT.Insert();
                end;
            until SalesShipmentLine_LT.Next() = 0;
    end;

    local procedure ModifySalesShpmtHeaders_FN(var SalesShptHeader_PTT: Record "Sales Shipment Header" temporary)
    var
        SalesShptHeader_LT: Record "Sales Shipment Header";
        SalesShptLine_LT: Record "Sales Shipment Line";
    begin
        // beterna SKe 16.04.2019
        // "Shipped Not Invoiced" auf VK-Lieferkopf setzen. Übernommen aus CU 80.
        SalesShptHeader_PTT.Reset();
        if SalesShptHeader_PTT.FindSet() then
            repeat
                SalesShptLine_LT.Reset();
                SalesShptLine_LT.SetCurrentKey("Bill-to Customer No.", "Sell-to Customer No.", "Document No.", "Line No.", "BET FN Complete In Invoice", "Qty. Shipped Not Invoiced", "Authorized for Credit Card"); // CRONUS Key
                SalesShptLine_LT.SetRange("Document No.", SalesShptHeader_PTT."No.");
                SalesShptLine_LT.SetFilter("Qty. Shipped Not Invoiced", '<>%1', 0);
                if SalesShptLine_LT.IsEmpty() then begin
                    SalesShptHeader_LT.Get(SalesShptHeader_PTT."No.");
                    if SalesShptHeader_LT."BET FN Shipped Not Invoiced" then begin
                        SalesShptHeader_LT."BET FN Shipped Not Invoiced" := false;
                        SalesShptHeader_LT.Modify();
                    end;
                end;
            until SalesShptHeader_PTT.Next() = 0;
    end;

    /// <summary>
    /// CheckSalesShptLine_FN.
    /// </summary>
    /// <param name="SalesShipmentLine_PT">VAR Record "Sales Shipment Line".</param>
    procedure CheckSalesShptLine_FN(var SalesShipmentLine_PT: Record "Sales Shipment Line")
    begin
        // beterna SKe 16.04.2019
        // Fashion Checks
        SalesShipmentLine_PT.TestField("BET FN Quantity In Invoice", 0);
    end;

    /// <summary>
    /// FillFashionFieldsOnItemJnlLine.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="SalesShipmentHeader_PT">Record "Sales Shipment Header".</param>
    /// <param name="SalesShipmentLine_PT">Record "Sales Shipment Line".</param>
    procedure FillFashionFieldsOnItemJnlLine(var ItemJournalLine_PT: Record "Item Journal Line"; SalesShipmentHeader_PT: Record "Sales Shipment Header"; SalesShipmentLine_PT: Record "Sales Shipment Line")
    var
        Item_LT: Record Item;
    begin
        // beterna SKe 16.04.2019
        // Fashion Felder auf Item Journal Line füllen
        ItemJournalLine_PT."Item Category Code" := SalesShipmentLine_PT."Item Category Code";
        //ItemJournalLine_PT."Product Group Code" := "Product Group Code";  // beterna CLI 09.12.2018
        ItemJournalLine_PT."BET FN Colour" := SalesShipmentLine_PT."BET FN Colour";
        ItemJournalLine_PT."BET FN Size Run" := SalesShipmentLine_PT."BET FN Size Run";
        ItemJournalLine_PT."BET FN Size" := SalesShipmentLine_PT."BET FN Size";
        ItemJournalLine_PT."BET FN Identification Nos Type" := SalesShipmentLine_PT."BET FN Identification Nos Type";
        ItemJournalLine_PT."BET FN Gross Sales Price LCY" := SalesShipmentLine_PT."BET FN Gross Sales Price LCY";
        ItemJournalLine_PT."BET FN Label Price LCY" := SalesShipmentLine_PT."BET FN Label Price LCY";
        ItemJournalLine_PT."BET FN EAN Code" := SalesShipmentLine_PT."BET FN EAN Code";
        ItemJournalLine_PT."BET FN Season" := SalesShipmentLine_PT."BET FN Season";
        ItemJournalLine_PT."BET FN Order Season" := SalesShipmentLine_PT."BET FN Order Season";
        ItemJournalLine_PT."BET FN Brand" := SalesShipmentLine_PT."BET FN Brand";
        ItemJournalLine_PT."BET FN Division" := SalesShipmentLine_PT."BET FN Division";
        ItemJournalLine_PT."BET FN Main Waregroup" := SalesShipmentLine_PT."BET FN Main Waregroup";
        ItemJournalLine_PT."BET FN Source Document No" := SalesShipmentLine_PT."Document No.";
        ItemJournalLine_PT."BET FN Order Type Variable" := SalesShipmentLine_PT."BET FN Order Type Variable";
        ItemJournalLine_PT."BET FN FDim1" := SalesShipmentLine_PT."BET FN FDim1";
        ItemJournalLine_PT."BET FN FDim2" := SalesShipmentLine_PT."BET FN FDim2";
        ItemJournalLine_PT."BET FN FDim3" := SalesShipmentLine_PT."BET FN FDim3";
        ItemJournalLine_PT."BET FN FDim4" := SalesShipmentLine_PT."BET FN FDim4";
        ItemJournalLine_PT."BET FN FDim5" := SalesShipmentLine_PT."BET FN FDim5";
        ItemJournalLine_PT."BET FN FDim6" := SalesShipmentLine_PT."BET FN FDim6";
        ItemJournalLine_PT."BET FN FDim7" := SalesShipmentLine_PT."BET FN FDim7";
        ItemJournalLine_PT."BET FN FDim8" := SalesShipmentLine_PT."BET FN FDim8";
        ItemJournalLine_PT."BET FN FDim9" := SalesShipmentLine_PT."BET FN FDim9";
        ItemJournalLine_PT."BET FN FDim10" := SalesShipmentLine_PT."BET FN FDim10";
        Item_LT.Get(SalesShipmentLine_PT."No.");
        ItemJournalLine_PT."BET FN VAT Bus Posting Gr Pr" := Item_LT."VAT Bus. Posting Gr. (Price)";

    end;

    /// <summary>
    /// FillFashionFieldsOnNewSalesShptLine.
    /// </summary>
    /// <param name="NewSalesShipmentLine_PT">VAR Record "Sales Shipment Line".</param>
    /// <param name="OldSalesShipmentLine_PT">Record "Sales Shipment Line".</param>
    procedure FillFashionFieldsOnNewSalesShptLine(var NewSalesShipmentLine_PT: Record "Sales Shipment Line"; OldSalesShipmentLine_PT: Record "Sales Shipment Line")
    begin
        // beterna SKe 16.04.2019
        // Fashion Felder auf neuer (Storno-) Verkaufslieferzeile füllen
        NewSalesShipmentLine_PT."BET FN Amount LCY" := -OldSalesShipmentLine_PT."BET FN Amount LCY";
        NewSalesShipmentLine_PT."BET FN Amount" := -OldSalesShipmentLine_PT."BET FN Amount";

    end;
}

