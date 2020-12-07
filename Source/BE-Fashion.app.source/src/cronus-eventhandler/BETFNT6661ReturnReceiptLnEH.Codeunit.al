/// <summary>
/// Codeunit contains event subscribers for table 6661 "Return Receipt Line".
/// Modules: [cronus-object-functions] [commission]
/// </summary>
codeunit 5232638 "BET FN T6661ReturnReceiptLnEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Return Receipt Line", 'OnAfterCopyFieldsFromReturnReceiptLine', '', false, false)]
    local procedure OnAfterCopyFieldsFromReturnReceiptLine(var ReturnReceiptLine: Record "Return Receipt Line"; var SalesLine: Record "Sales Line")
    var
        ReturnReceiptLineFunctions_LC: Codeunit "BET FN Return Receipt Ln Funcs";
    begin
        // [cronus-object-functions] Copy FN fields from ReturnReceiptLine to SalesLine.
        ReturnReceiptLineFunctions_LC.CopyFNFieldsOnInvLineFromRetRcptLine(ReturnReceiptLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Receipt Line", 'OnInsertInvLineFromRetRcptLineOnBeforeValidateSalesLineQuantity', '', false, false)]
    local procedure OnInsertInvLineFromRetRcptLineOnBeforeValidateSalesLineQuantity(var ReturnReceiptLine: Record "Return Receipt Line"; var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        ReturnReceiptLineFunctions_LC: Codeunit "BET FN Return Receipt Ln Funcs";
    begin
        // [cronus-object-functions] Calc outstanding quantitiy for invoice line.
        ReturnReceiptLineFunctions_LC.CalcQtyForInvoiceLince(ReturnReceiptLine, SalesLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Receipt Line", 'OnBeforeInsertInvLineFromRetRcptLine', '', false, false)]
    local procedure OnBeforeInsertInvLineFromRetRcptLine(var SalesLine: Record "Sales Line"; SalesOrderLine: Record "Sales Line"; var ReturnReceiptLine: Record "Return Receipt Line"; var IsHandled: Boolean)
    var
        ReturnReceiptLineFunctions_LC: Codeunit "BET FN Return Receipt Ln Funcs";
    begin
        // [cronus-object-functions] Check if invoice line should be inserted.
        ReturnReceiptLineFunctions_LC.CheckIfInvoiceLineShouldBeInserted(SalesLine, SalesOrderLine, ReturnReceiptLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Receipt Line", 'OnAftertInsertInvLineFromRetRcptLine', '', false, false)]
    local procedure OnAftertInsertInvLineFromRetRcptLine(var SalesLine: Record "Sales Line"; var SalesOrderLine: Record "Sales Line"; var ReturnReceiptLine: Record "Return Receipt Line")
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
        SalesCommentLineFunctions_LC: Codeunit "BET FN Sales Comment Ln Funcs";
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // [cronus-object-functions] Copy SalesCommentLine.
        SalesCommentLineFunctions_LC.CopyExtCommentLines_FN(SalesCommentLine_LT."Document Type"::"Return Order", SalesLine."Document Type",
        ReturnReceiptLine."Return Order No.", SalesLine."Document No.", ReturnReceiptLine."Return Order Line No.", SalesLine."Line No.");

        // [commission] Copy commission.
        CommissionMgt_LC.CopySalesDocCommToDocComm(SalesOrderLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Table, 6661, 'OnInsertInvLineFromRetRcptLineOnBeforeInitSalesLine', '', false, false)]
    local procedure OnInsertInvLineFromRetRcptLineOnBeforeInitSalesLine(var ReturnReceiptLine: Record "Return Receipt Line"; SalesLine: Record "Sales Line")
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
        SalesCommentLineFunctions_LC: Codeunit "BET FN Sales Comment Ln Funcs";
    begin
        // [cronus-object-functions]
        SalesCommentLineFunctions_LC.CopyDiffDocsCommentLines_FN(SalesCommentLine_LT."Document Type"::"Return Order", SalesLine."Document Type",
             ReturnReceiptLine."Return Order No.", SalesLine."Document No.");
    end;
}

