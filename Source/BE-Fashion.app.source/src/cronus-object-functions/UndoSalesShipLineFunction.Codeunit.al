/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079438 "Undo Sales Ship. Line Function"
{
    // beterna SKe 16.04.2019 - erstellt.

    Permissions = TableData "Sales Shipment Header" = rm;

    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CancelGLAndResourceLines(var SalesShipmentLine_PT: Record "Sales Shipment Line"; var IsHandled_P: Boolean)
    begin
        // beterna SKe 16.04.2019
        // Stornofunktion von Resourcen- und Sachkontozeilen in der VK-Lieferung. Funktionalität in Fashion bisher nicht funktionsfähig
    end;

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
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
        SalesShptLine_LT: Record "Sales Shipment Line";
        SalesShptHeader_LT: Record "Sales Shipment Header";
    begin
        // beterna SKe 16.04.2019
        // "Shipped Not Invoiced" auf VK-Lieferkopf setzen. Übernommen aus CU 80.
        SalesShptHeader_PTT.Reset();
        if SalesShptHeader_PTT.FindSet() then
            repeat
                SalesShptLine_LT.Reset();
                SalesShptLine_LT.SetCurrentKey("Bill-to Customer No.", "Sell-to Customer No.", "Document No.", "Line No.", "Complete in Invoice", "Qty. Shipped Not Invoiced", "Authorized for Credit Card"); // CRONUS Key
                SalesShptLine_LT.SetRange("Document No.", SalesShptHeader_PTT."No.");
                SalesShptLine_LT.SetFilter("Qty. Shipped Not Invoiced", '<>%1', 0);
                if SalesShptLine_LT.IsEmpty() then begin
                    SalesShptHeader_LT.Get(SalesShptHeader_PTT."No.");
                    if SalesShptHeader_LT."Shipped Not Invoiced" then begin
                        SalesShptHeader_LT."Shipped Not Invoiced" := false;
                        SalesShptHeader_LT.Modify();
                    end;
                end;
            until SalesShptHeader_PTT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CheckSalesShptLine_FN(var SalesShipmentLine_PT: Record "Sales Shipment Line")
    begin
        // beterna SKe 16.04.2019
        // Fashion Checks
        SalesShipmentLine_PT.TestField("Quantity in Invoice", 0);
    end;

    [Scope('OnPrem')]
    procedure FillFashionFieldsOnItemJnlLine(var ItemJournalLine_PT: Record "Item Journal Line"; SalesShipmentHeader_PT: Record "Sales Shipment Header"; SalesShipmentLine_PT: Record "Sales Shipment Line")
    var
        Item_LT: Record Item;
    begin
        // beterna SKe 16.04.2019
        // Fashion Felder auf Item Journal Line füllen
        ItemJournalLine_PT."Item Category Code" := SalesShipmentLine_PT."Item Category Code";
        //ItemJournalLine_PT."Product Group Code" := "Product Group Code";  // beterna CLI 09.12.2018
        ItemJournalLine_PT.Colour := SalesShipmentLine_PT.Colour;
        ItemJournalLine_PT."Size Run" := SalesShipmentLine_PT."Size Run";
        ItemJournalLine_PT.Size := SalesShipmentLine_PT.Size;
        ItemJournalLine_PT."Ident Numbers Type" := SalesShipmentLine_PT."Ident Numbers Type";
        ItemJournalLine_PT."Gross Sales Price (LCY)" := SalesShipmentLine_PT."Gross Sales Price (LCY)";
        ItemJournalLine_PT."Label Price (LCY)" := SalesShipmentLine_PT."Label Price (LCY)";
        ItemJournalLine_PT."EAN-Code" := SalesShipmentLine_PT."EAN-Code";
        ItemJournalLine_PT.Season := SalesShipmentLine_PT.Season;
        ItemJournalLine_PT."Order Season" := SalesShipmentLine_PT."Order Season";
        ItemJournalLine_PT.Brand := SalesShipmentLine_PT.Brand;
        ItemJournalLine_PT.Division := SalesShipmentLine_PT.Division;
        ItemJournalLine_PT."Main Waregroup" := SalesShipmentLine_PT."Main Waregroup";
        ItemJournalLine_PT."Source Document No." := SalesShipmentLine_PT."Document No.";
        ItemJournalLine_PT."Order Type (fix)" := SalesShipmentLine_PT."Order Type (fix)";
        ItemJournalLine_PT."Order Type (variable)" := SalesShipmentLine_PT."Order Type (variable)";
        ItemJournalLine_PT.FDim1 := SalesShipmentLine_PT.FDim1;
        ItemJournalLine_PT.FDim2 := SalesShipmentLine_PT.FDim2;
        ItemJournalLine_PT.FDim3 := SalesShipmentLine_PT.FDim3;
        ItemJournalLine_PT.FDim4 := SalesShipmentLine_PT.FDim4;
        ItemJournalLine_PT.FDim5 := SalesShipmentLine_PT.FDim5;
        ItemJournalLine_PT.FDim6 := SalesShipmentLine_PT.FDim6;
        ItemJournalLine_PT.FDim7 := SalesShipmentLine_PT.FDim7;
        ItemJournalLine_PT.FDim8 := SalesShipmentLine_PT.FDim8;
        ItemJournalLine_PT.FDim9 := SalesShipmentLine_PT.FDim9;
        ItemJournalLine_PT.FDim10 := SalesShipmentLine_PT.FDim10;
        Item_LT.Get(SalesShipmentLine_PT."No.");
        ItemJournalLine_PT."VAT Bus. Posting Gr. (Price)" := Item_LT."VAT Bus. Posting Gr. (Price)";

    end;

    [Scope('OnPrem')]
    procedure FillFashionFieldsOnNewSalesShptLine(var NewSalesShipmentLine_PT: Record "Sales Shipment Line"; OldSalesShipmentLine_PT: Record "Sales Shipment Line")
    begin
        // beterna SKe 16.04.2019
        // Fashion Felder auf neuer (Storno-) Verkaufslieferzeile füllen
        NewSalesShipmentLine_PT."Amount (LCY)" := -OldSalesShipmentLine_PT."Amount (LCY)";
        NewSalesShipmentLine_PT.Amount := -OldSalesShipmentLine_PT.Amount;

    end;
}

