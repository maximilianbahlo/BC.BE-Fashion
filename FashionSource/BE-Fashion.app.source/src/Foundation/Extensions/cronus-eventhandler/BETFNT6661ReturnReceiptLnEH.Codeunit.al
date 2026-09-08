/// <summary>
/// Codeunit contains event subscribers for table 6661 "Return Receipt Line".
/// Modules: [cronus-object-functions] [commission]
/// </summary>
codeunit 5232638 "BET FN T6661ReturnReceiptLnEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Return Receipt Line", OnAfterCopyFieldsFromReturnReceiptLine, '', false, false)]
    local procedure ReturnReceiptLine_OnAfterCopyFieldsFromReturnReceiptLine(var ReturnReceiptLine: Record "Return Receipt Line"; var SalesLine: Record "Sales Line")
    var
        ReturnReceiptLineFunctions_LC: Codeunit "BET FN Return Receipt Ln Funcs";
    begin
        // [cronus-object-functions] Copy FN fields from ReturnReceiptLine to SalesLine.
        ReturnReceiptLineFunctions_LC.CopyFNFieldsOnInvLineFromRetRcptLine(ReturnReceiptLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Receipt Line", OnInsertInvLineFromRetRcptLineOnBeforeValidateSalesLineQuantity, '', false, false)]
    local procedure ReturnReceiptLine_OnInsertInvLineFromRetRcptLineOnBeforeValidateSalesLineQuantity(var ReturnReceiptLine: Record "Return Receipt Line"; var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        BETFNInvoicedQtyMgt: Codeunit "BET FN Invoiced Qty Mgt";
    begin
        // [cronus-object-functions] Calc outstanding quantitiy for invoice line.
        BETFNInvoicedQtyMgt.CalcQtyForInvoiceLince(ReturnReceiptLine, SalesLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Receipt Line", OnBeforeInsertInvLineFromRetRcptLine, '', false, false)]
    local procedure ReturnReceiptLine_OnBeforeInsertInvLineFromRetRcptLine(var SalesLine: Record "Sales Line"; SalesOrderLine: Record "Sales Line"; var ReturnReceiptLine: Record "Return Receipt Line"; var IsHandled: Boolean)
    var
        BETFNInvoicedQtyMgt: Codeunit "BET FN Invoiced Qty Mgt";
    begin
        // [invoiced-qty] Check if invoice line should be inserted.
        BETFNInvoicedQtyMgt.CheckIfInvoiceLineShouldBeInserted(SalesLine, SalesOrderLine, ReturnReceiptLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Receipt Line", OnAftertInsertInvLineFromRetRcptLine, '', false, false)]
    local procedure ReturnReceiptLine_OnAftertInsertInvLineFromRetRcptLine(var SalesLine: Record "Sales Line"; var SalesOrderLine: Record "Sales Line"; var ReturnReceiptLine: Record "Return Receipt Line")
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
        SalesCommentLineFunctions_LC: Codeunit "BET FN Sales Comment Ln Funcs";
    begin
        // [cronus-object-functions] Copy SalesCommentLine.
        SalesCommentLineFunctions_LC.CopyExtCommentLines_FN(SalesCommentLine_LT."Document Type"::"Return Order", SalesLine."Document Type",
        ReturnReceiptLine."Return Order No.", SalesLine."Document No.", ReturnReceiptLine."Return Order Line No.", SalesLine."Line No.");

        // [commission] Copy commission.
        CommissionMgt_LC.CopySalesDocCommToDocComm(SalesOrderLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Receipt Line", OnInsertInvLineFromRetRcptLineOnBeforeInitSalesLine, '', false, false)]
    local procedure ReturnReceiptLine_OnInsertInvLineFromRetRcptLineOnBeforeInitSalesLine(var ReturnReceiptLine: Record "Return Receipt Line"; SalesLine: Record "Sales Line")
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
        SalesCommentLineFunctions_LC: Codeunit "BET FN Sales Comment Ln Funcs";
    begin
        // [cronus-object-functions]
        SalesCommentLineFunctions_LC.CopyDiffDocsCommentLines_FN(SalesCommentLine_LT."Document Type"::"Return Order", SalesLine."Document Type",
             ReturnReceiptLine."Return Order No.", SalesLine."Document No.");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Receipt Line", OnAfterInitFromSalesLine, '', false, false)]
    local procedure ReturnReceiptLine_OnAfterInitFromSalesLine(SalesLine: Record "Sales Line"; var ReturnRcptLine: Record "Return Receipt Line")
    var
        BETFNInvoicedQtyMgt: Codeunit "BET FN Invoiced Qty Mgt";
    begin
        // [invoiced-qty] Bei direkter Verkaufsgutschriftsbuchung ohne Lieferbezug auch Quantity in Cr. Memo füllen
        BETFNInvoicedQtyMgt.SetQtyInCrMemoFields(ReturnRcptLine, SalesLine);
    end;

}

