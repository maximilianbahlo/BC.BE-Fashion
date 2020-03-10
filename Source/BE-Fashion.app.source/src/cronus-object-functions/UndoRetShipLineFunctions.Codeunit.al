codeunit 5079423 "Undo Ret. Ship. Line Functions"
{
    // beterna SKe 21.06.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInPostItemJnlLine(ReturnShptLine_PT: Record "Return Shipment Line"; var ItemJnlLine_PT: Record "Item Journal Line")
    begin
        // beterna SKe 21.06.2019
        // FN-Felder füllen in PostItemJnlLine_PT().
        with ReturnShptLine_PT do begin
            ItemJnlLine_PT."Item Category Code" := "Item Category Code";
            //ItemJnlLine_PT."Product Group Code" := "Product Group Code";  // beterna CLI 09.12.2018
            ItemJnlLine_PT.Colour := Colour;
            ItemJnlLine_PT."Statistic Colour Code" := "Statistic Colour Code";  // BEDAV USC 16.10.15
            ItemJnlLine_PT."Size Run" := "Size Run";
            ItemJnlLine_PT.Size := Size;
            ItemJnlLine_PT."Ident Numbers Type" := "Ident Numbers Type";
            ItemJnlLine_PT."Gross Sales Price (LCY)" := "Gross Sales Price (LCY)";
            ItemJnlLine_PT."Label Price (LCY)" := "Label Price (LCY)";
            ItemJnlLine_PT."EAN-Code" := "EAN-Code";
            ItemJnlLine_PT.Season := Season;
            ItemJnlLine_PT."Order Season" := "Order Season";
            ItemJnlLine_PT.Brand := Brand;
            ItemJnlLine_PT.Division := Division;
            ItemJnlLine_PT."Main Waregroup" := "Main Waregroup";
            ItemJnlLine_PT."Campaign No." := "Campaign No.";
            ItemJnlLine_PT."Label Type" := "Label Type";
            ItemJnlLine_PT."Vendor Item No." := "Vendor Item No.";
            ItemJnlLine_PT."Vendor No." := "Buy-from Vendor No.";
            ItemJnlLine_PT."Source Document No." := "Document No.";
            ItemJnlLine_PT."Source Purchaser Code" := "Purchaser Code";
            ItemJnlLine_PT."Order Type (fix)" := "Order Type (fix)";
            ItemJnlLine_PT."Order Type (variable)" := "Order Type (variable)";
            ItemJnlLine_PT.FDim1 := FDim1;
            ItemJnlLine_PT.FDim2 := FDim2;
            ItemJnlLine_PT.FDim3 := FDim3;
            ItemJnlLine_PT.FDim4 := FDim4;
            ItemJnlLine_PT.FDim5 := FDim5;
            ItemJnlLine_PT.FDim6 := FDim6;
            ItemJnlLine_PT.FDim7 := FDim7;
            ItemJnlLine_PT.FDim8 := FDim8;
            ItemJnlLine_PT.FDim9 := FDim9;
            ItemJnlLine_PT.FDim10 := FDim10;
            // BEDAV TK 29.10.2015 ... Ticket 537
            ItemJnlLine_PT."VAT Bus. Posting Gr. (Price)" := "VAT Bus. Posting Group";
            ItemJnlLine_PT."VAT Prod. Posting Group" := "VAT Prod. Posting Group";
            // ... BEDAV TK 29.10.2015
        end;
    end;
}

