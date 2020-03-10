codeunit 5138682 "Undo Return Receipt Line Fcts."
{
    // beterna SKe 15.07.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInPostItemJnlLine(var ItemJournalLine_PT: Record "Item Journal Line"; ReturnReceiptLine_PT: Record "Return Receipt Line")
    begin
        // beterna SKe 15.07.2019
        // FN-Felder füllen in COD5816 Undo Return Receipt Line PostItemJournalLine()
        with ReturnReceiptLine_PT do begin
            ItemJournalLine_PT."Item Category Code" := "Item Category Code";
            //ItemJournalLine_PT."Product Group Code" := "Product Group Code";  // beterna CLI 09.12.2018
            ItemJournalLine_PT.Colour := Colour;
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
            ItemJournalLine_PT."Source Document No." := "Document No.";
            ItemJournalLine_PT."Order Type (fix)" := "Order Type (fix)";
            ItemJournalLine_PT."Order Type (variable)" := "Order Type (variable)";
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
            //BEDAV TK 29.10.2015 Ticket 537
            ItemJournalLine_PT."VAT Bus. Posting Gr. (Price)" := "VAT Bus. Posting Group";
            ItemJournalLine_PT."VAT Prod. Posting Group" := "VAT Prod. Posting Group";
        end;
    end;
}

