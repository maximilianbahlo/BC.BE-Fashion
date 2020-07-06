codeunit 5232638 T_6661_ReturnReceiptLine_EH
{
    // beterna KWE 02.09.2019 - angelegt
    // beterna KWE 06.01.2020 - Events aus bc15cu2 übernommen


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Receipt Line", 'OnAfterCopyFieldsFromReturnReceiptLine', '', false, false)]
    local procedure OnAfterCopyFieldsFromReturnReceiptLine(var ReturnReceiptLine: Record "Return Receipt Line"; var SalesLine: Record "Sales Line")
    var
        ReturnReceiptLineFunctions_LC: Codeunit "Return Receipt Line Functions";
    begin
        // beterna KWE 02.09.2019
        ReturnReceiptLineFunctions_LC.OnAfterCopyFieldsFromReturnReceiptLine_FN(ReturnReceiptLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Receipt Line", 'OnInsertInvLineFromRetRcptLineOnBeforeValidateSalesLineQuantity', '', false, false)]
    local procedure OnInsertInvLineFromRetRcptLineOnBeforeValidateSalesLineQuantity(var ReturnReceiptLine: Record "Return Receipt Line"; var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        ReturnReceiptLineFunctions_LC: Codeunit "Return Receipt Line Functions";
    begin
        // beterna KWE 02.09.2019
        ReturnReceiptLineFunctions_LC.OnInsertInvLineFromRetRcptLineOnBeforeValidateSalesLineQuantity_FN(ReturnReceiptLine, SalesLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Receipt Line", 'OnBeforeInsertInvLineFromRetRcptLine', '', false, false)]
    local procedure OnBeforeInsertInvLineFromRetRcptLine(var SalesLine: Record "Sales Line"; SalesOrderLine: Record "Sales Line"; var ReturnReceiptLine: Record "Return Receipt Line"; var IsHandled: Boolean)
    var
        ReturnReceiptLineFunctions_LC: Codeunit "Return Receipt Line Functions";
    begin
        // beterna KWE 02.09.2019
        ReturnReceiptLineFunctions_LC.OnBeforeInsertInvLineFromRetRcptLine_FN(SalesLine, SalesOrderLine, ReturnReceiptLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Receipt Line", 'OnAftertInsertInvLineFromRetRcptLine', '', false, false)]
    local procedure OnAftertInsertInvLineFromRetRcptLine(var SalesLine: Record "Sales Line"; var SalesOrderLine: Record "Sales Line"; var ReturnReceiptLine: Record "Return Receipt Line")
    var
        ReturnReceiptLineFunctions_LC: Codeunit "Return Receipt Line Functions";
    begin
        // beterna KWE 02.09.2019
        ReturnReceiptLineFunctions_LC.OnAftertInsertInvLineFromRetRcptLine_FN(SalesLine, SalesOrderLine, ReturnReceiptLine);
    end;

    [EventSubscriber(ObjectType::Table, 6661, 'OnInsertInvLineFromRetRcptLineOnBeforeInitSalesLine', '', false, false)]
    local procedure OnInsertInvLineFromRetRcptLineOnBeforeInitSalesLine(var ReturnReceiptLine: Record "Return Receipt Line"; SalesLine: Record "Sales Line")
    var
        ReturnReceiptLineFunctions_LC: Codeunit "Return Receipt Line Functions";
    begin
        // beterna KWE 02.09.2019
        ReturnReceiptLineFunctions_LC.OnBeforeInitSalesLine_FN(ReturnReceiptLine, SalesLine);
    end;
}

