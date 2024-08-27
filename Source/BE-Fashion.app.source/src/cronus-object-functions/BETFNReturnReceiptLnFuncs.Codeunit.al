/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232587 "BET FN Return Receipt Ln Funcs"
{


    /// <summary>
    /// CopyFNFieldsOnInvLineFromRetRcptLine.
    /// </summary>
    /// <param name="ReturnReceiptLine_PT">VAR Record "Return Receipt Line".</param>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    procedure CopyFNFieldsOnInvLineFromRetRcptLine(var ReturnReceiptLine_PT: Record "Return Receipt Line"; var SalesLine_PT: Record "Sales Line")
    var
        SalesHeader_LT: Record "Sales Header";
    begin
        // beterna KWE 02.09.2019
        // Übernommen aus TAB6661 "Return Receipt Line" InsertInvLineFromRetRcptLine().
        SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");
        SalesLine_PT."BET FN Status" := SalesHeader_LT.Status;  // Fashion BEDAV CLI 28.01.15
    end;

    /// <summary>
    /// OnBeforeInitSalesLine_FN.
    /// </summary>
    /// <param name="ReturnReceiptLine_PT">VAR Record "Return Receipt Line".</param>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    procedure OnBeforeInitSalesLine_FN(var ReturnReceiptLine_PT: Record "Return Receipt Line"; SalesLine_PT: Record "Sales Line")
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
        SalesCommentLineFunctions_LC: Codeunit "BET FN Sales Comment Ln Funcs";
    begin
        // beterna KWE 02.09.2019
        // Übernommen aus TAB6661 "Return Receipt Line" InsertInvLineFromRetRcptLine().
        SalesCommentLineFunctions_LC.CopyDiffDocsCommentLines_FN(SalesCommentLine_LT."Document Type"::"Return Order", SalesLine_PT."Document Type",
             ReturnReceiptLine_PT."Return Order No.", SalesLine_PT."Document No.");
    end;
}
