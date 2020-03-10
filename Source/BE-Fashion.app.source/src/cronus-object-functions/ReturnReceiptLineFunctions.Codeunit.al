codeunit 5232587 "Return Receipt Line Functions"
{
    // beterna KWE 02.09.2019 - angelegt
    // beterna KWE 06.01.2020 - Events aus bc15cu2 übernommen


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure OnAfterCopyFieldsFromReturnReceiptLine_FN(var ReturnReceiptLine_PT: Record "Return Receipt Line"; var SalesLine_PT: Record "Sales Line")
    var
        SalesHeader_LT: Record "Sales Header";
    begin
        // beterna KWE 02.09.2019
        // Übernommen aus TAB6661 "Return Receipt Line" InsertInvLineFromRetRcptLine().
        SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");
        SalesLine_PT.Status := SalesHeader_LT.Status;  // Fashion BEDAV CLI 28.01.15
    end;

    [Scope('OnPrem')]
    procedure OnInsertInvLineFromRetRcptLineOnBeforeValidateSalesLineQuantity_FN(var ReturnReceiptLine_PT: Record "Return Receipt Line"; var SalesLine_PT: Record "Sales Line"; var IsHandled_P: Boolean)
    begin
        // beterna KWE 02.09.2019
        // Übernommen aus TAB6661 "Return Receipt Line" InsertInvLineFromRetRcptLine().
        // Fashion BEDAV CLI 01.04.16
        with ReturnReceiptLine_PT do
            if (Abs(Quantity) - Abs("Quantity in Cr. Memo")) > 0 then begin
                SalesLine_PT.Validate(Quantity, Quantity - "Quantity in Cr. Memo");
                IsHandled_P := true;
            end;
    end;

    [Scope('OnPrem')]
    procedure OnBeforeInsertInvLineFromRetRcptLine_FN(var SalesLine_PT: Record "Sales Line"; SalesOrderLine_PT: Record "Sales Line"; var ReturnReceiptLine_PT: Record "Return Receipt Line"; var IsHandled_P: Boolean)
    begin
        // beterna KWE 02.09.2019
        // Übernommen aus TAB6661 "Return Receipt Line" InsertInvLineFromRetRcptLine().
        // skip sales line insert if quantity is alreade in sales line
        with ReturnReceiptLine_PT do
            if (Abs(Quantity) - Abs("Quantity in Cr. Memo")) > 0 then
                IsHandled_P := false
            else
                IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure OnAftertInsertInvLineFromRetRcptLine_FN(var SalesLine_PT: Record "Sales Line"; var SalesOrderLine_PT: Record "Sales Line"; var ReturnReceiptLine_PT: Record "Return Receipt Line")
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
        SalesCommentLineFunctions_LC: Codeunit "Sales Comment Line Functions";
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        // beterna KWE 02.09.2019
        // Übernommen aus TAB6661 "Return Receipt Line" InsertInvLineFromRetRcptLine().

        with ReturnReceiptLine_PT do begin
            SalesCommentLineFunctions_LC.CopyExtCommentLines_FN(SalesCommentLine_LT."Document Type"::"Return Order", SalesLine_PT."Document Type",
              "Return Order No.", SalesLine_PT."Document No.", "Return Order Line No.", SalesLine_PT."Line No.");

            Clear(CommissionMgt_LC);
            CommissionMgt_LC.CopySalesDocCommToDocComm(SalesOrderLine_PT, SalesLine_PT);
        end;
    end;

    [Scope('OnPrem')]
    procedure OnInsertInvLineFromRetRcptLineOnBeforeValidateSalesLineQuantity_FN(var ReturnReceiptLine_PT: Record "Return Receipt Line"; var SalesLine_PT: Record "Sales Line")
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
        SalesCommentLineFunctions_LC: Codeunit "Sales Comment Line Functions";
    begin
        // beterna KWE 02.09.2019
        // Übernommen aus TAB6661 "Return Receipt Line" InsertInvLineFromRetRcptLine().

        with ReturnReceiptLine_PT do
            SalesCommentLineFunctions_LC.CopyDiffDocsCommentLines_FN(SalesCommentLine_LT."Document Type"::"Return Order", SalesLine_PT."Document Type",
             "Return Order No.", SalesLine_PT."Document No.");
    end;
}

