/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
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
        ItemJournalLine_PT."Item Category Code" := ReturnReceiptLine_PT."Item Category Code";
        //ItemJournalLine_PT."Product Group Code" := "Product Group Code";  // beterna CLI 09.12.2018
        ItemJournalLine_PT.Colour := ReturnReceiptLine_PT.Colour;
        ItemJournalLine_PT."Size Run" := ReturnReceiptLine_PT."Size Run";
        ItemJournalLine_PT.Size := ReturnReceiptLine_PT.Size;
        ItemJournalLine_PT."Ident Numbers Type" := ReturnReceiptLine_PT."Ident Numbers Type";
        ItemJournalLine_PT."Gross Sales Price (LCY)" := ReturnReceiptLine_PT."Gross Sales Price (LCY)";
        ItemJournalLine_PT."Label Price (LCY)" := ReturnReceiptLine_PT."Label Price (LCY)";
        ItemJournalLine_PT."EAN-Code" := ReturnReceiptLine_PT."EAN-Code";
        ItemJournalLine_PT.Season := ReturnReceiptLine_PT.Season;
        ItemJournalLine_PT."Order Season" := ReturnReceiptLine_PT."Order Season";
        ItemJournalLine_PT.Brand := ReturnReceiptLine_PT.Brand;
        ItemJournalLine_PT.Division := ReturnReceiptLine_PT.Division;
        ItemJournalLine_PT."Main Waregroup" := ReturnReceiptLine_PT."Main Waregroup";
        ItemJournalLine_PT."Source Document No." := ReturnReceiptLine_PT."Document No.";
        ItemJournalLine_PT."Order Type (fix)" := ReturnReceiptLine_PT."Order Type (fix)";
        ItemJournalLine_PT."Order Type (variable)" := ReturnReceiptLine_PT."Order Type (variable)";
        ItemJournalLine_PT.FDim1 := ReturnReceiptLine_PT.FDim1;
        ItemJournalLine_PT.FDim2 := ReturnReceiptLine_PT.FDim2;
        ItemJournalLine_PT.FDim3 := ReturnReceiptLine_PT.FDim3;
        ItemJournalLine_PT.FDim4 := ReturnReceiptLine_PT.FDim4;
        ItemJournalLine_PT.FDim5 := ReturnReceiptLine_PT.FDim5;
        ItemJournalLine_PT.FDim6 := ReturnReceiptLine_PT.FDim6;
        ItemJournalLine_PT.FDim7 := ReturnReceiptLine_PT.FDim7;
        ItemJournalLine_PT.FDim8 := ReturnReceiptLine_PT.FDim8;
        ItemJournalLine_PT.FDim9 := ReturnReceiptLine_PT.FDim9;
        ItemJournalLine_PT.FDim10 := ReturnReceiptLine_PT.FDim10;
        //BEDAV TK 29.10.2015 Ticket 537
        ItemJournalLine_PT."VAT Bus. Posting Gr. (Price)" := ReturnReceiptLine_PT."VAT Bus. Posting Group";
        ItemJournalLine_PT."VAT Prod. Posting Group" := ReturnReceiptLine_PT."VAT Prod. Posting Group";

    end;
}

