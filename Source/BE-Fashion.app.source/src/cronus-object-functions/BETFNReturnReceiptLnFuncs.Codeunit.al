/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232587 "BET FN Return Receipt Ln Funcs"
{
    // beterna KWE 02.09.2019 - angelegt
    // beterna KWE 06.01.2020 - Events aus bc15cu2 übernommen


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CopyFNFieldsOnInvLineFromRetRcptLine(var ReturnReceiptLine_PT: Record "Return Receipt Line"; var SalesLine_PT: Record "Sales Line")
    var
        SalesHeader_LT: Record "Sales Header";
    begin
        // beterna KWE 02.09.2019
        // Übernommen aus TAB6661 "Return Receipt Line" InsertInvLineFromRetRcptLine().
        SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");
        SalesLine_PT."BET FN Status" := SalesHeader_LT.Status;  // Fashion BEDAV CLI 28.01.15
    end;

    [Scope('OnPrem')]
    procedure CalcQtyForInvoiceLince(var ReturnReceiptLine_PT: Record "Return Receipt Line"; var SalesLine_PT: Record "Sales Line"; var IsHandled_P: Boolean)
    begin
        // beterna KWE 02.09.2019
        // Übernommen aus TAB6661 "Return Receipt Line" InsertInvLineFromRetRcptLine().
        // Fashion BEDAV CLI 01.04.16
        if (Abs(ReturnReceiptLine_PT.Quantity) - Abs(ReturnReceiptLine_PT."BET FN Quantity In Cr Memo")) > 0 then begin
            SalesLine_PT.Validate(Quantity, ReturnReceiptLine_PT.Quantity - ReturnReceiptLine_PT."BET FN Quantity In Cr Memo");
            IsHandled_P := true;
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckIfInvoiceLineShouldBeInserted(var SalesLine_PT: Record "Sales Line"; SalesOrderLine_PT: Record "Sales Line"; var ReturnReceiptLine_PT: Record "Return Receipt Line"; var IsHandled_P: Boolean)
    begin
        // beterna KWE 02.09.2019
        // Übernommen aus TAB6661 "Return Receipt Line" InsertInvLineFromRetRcptLine().
        // skip sales line insert if quantity is alreade in sales line
        if (Abs(ReturnReceiptLine_PT.Quantity) - Abs(ReturnReceiptLine_PT."BET FN Quantity In Cr Memo")) > 0 then
            IsHandled_P := false
        else
            IsHandled_P := true;
    end;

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
