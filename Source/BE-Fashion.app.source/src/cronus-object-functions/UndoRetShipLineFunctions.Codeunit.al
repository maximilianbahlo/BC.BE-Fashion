/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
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
        ItemJnlLine_PT."Item Category Code" := ReturnShptLine_PT."Item Category Code";
        //ItemJnlLine_PT."Product Group Code" := "Product Group Code";  // beterna CLI 09.12.2018
        ItemJnlLine_PT.Colour := ReturnShptLine_PT.Colour;
        ItemJnlLine_PT."Statistic Colour Code" := ReturnShptLine_PT."Statistic Colour Code";
        // BEDAV USC 16.10.15
        ItemJnlLine_PT."Size Run" := ReturnShptLine_PT."Size Run";
        ItemJnlLine_PT.Size := ReturnShptLine_PT.Size;
        ItemJnlLine_PT."Ident Numbers Type" := ReturnShptLine_PT."Ident Numbers Type";
        ItemJnlLine_PT."Gross Sales Price (LCY)" := ReturnShptLine_PT."Gross Sales Price (LCY)";
        ItemJnlLine_PT."Label Price (LCY)" := ReturnShptLine_PT."Label Price (LCY)";
        ItemJnlLine_PT."EAN-Code" := ReturnShptLine_PT."EAN-Code";
        ItemJnlLine_PT.Season := ReturnShptLine_PT.Season;
        ItemJnlLine_PT."Order Season" := ReturnShptLine_PT."Order Season";
        ItemJnlLine_PT.Brand := ReturnShptLine_PT.Brand;
        ItemJnlLine_PT.Division := ReturnShptLine_PT.Division;
        ItemJnlLine_PT."Main Waregroup" := ReturnShptLine_PT."Main Waregroup";
        ItemJnlLine_PT."Campaign No." := ReturnShptLine_PT."Campaign No.";
        ItemJnlLine_PT."Label Type" := ReturnShptLine_PT."Label Type";
        ItemJnlLine_PT."Vendor Item No." := ReturnShptLine_PT."Vendor Item No.";
        ItemJnlLine_PT."Vendor No." := ReturnShptLine_PT."Buy-from Vendor No.";
        ItemJnlLine_PT."Source Document No." := ReturnShptLine_PT."Document No.";
        ItemJnlLine_PT."Source Purchaser Code" := ReturnShptLine_PT."Purchaser Code";
        ItemJnlLine_PT."Order Type (fix)" := ReturnShptLine_PT."Order Type (fix)";
        ItemJnlLine_PT."Order Type (variable)" := ReturnShptLine_PT."Order Type (variable)";
        ItemJnlLine_PT.FDim1 := ReturnShptLine_PT.FDim1;
        ItemJnlLine_PT.FDim2 := ReturnShptLine_PT.FDim2;
        ItemJnlLine_PT.FDim3 := ReturnShptLine_PT.FDim3;
        ItemJnlLine_PT.FDim4 := ReturnShptLine_PT.FDim4;
        ItemJnlLine_PT.FDim5 := ReturnShptLine_PT.FDim5;
        ItemJnlLine_PT.FDim6 := ReturnShptLine_PT.FDim6;
        ItemJnlLine_PT.FDim7 := ReturnShptLine_PT.FDim7;
        ItemJnlLine_PT.FDim8 := ReturnShptLine_PT.FDim8;
        ItemJnlLine_PT.FDim9 := ReturnShptLine_PT.FDim9;
        ItemJnlLine_PT.FDim10 := ReturnShptLine_PT.FDim10;
        // BEDAV TK 29.10.2015 ... Ticket 537
        ItemJnlLine_PT."VAT Bus. Posting Gr. (Price)" := ReturnShptLine_PT."VAT Bus. Posting Group";
        ItemJnlLine_PT."VAT Prod. Posting Group" := ReturnShptLine_PT."VAT Prod. Posting Group";

    end;
}

