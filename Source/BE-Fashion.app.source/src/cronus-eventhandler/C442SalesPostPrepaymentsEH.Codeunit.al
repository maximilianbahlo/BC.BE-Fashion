/// <summary>
/// Codeunit contains event subscribers for codeunit 442 "Sales-Post Prepayments".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407841 C_442_SalesPostPrepayments_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post Prepayments", 'OnBeforeSalesInvLineInsert', '', false, false)]
    local procedure OnBeforeSalesInvLineInsert_FN(var SalesInvLine: Record "Sales Invoice Line"; SalesInvHeader: Record "Sales Invoice Header"; PrepmtInvLineBuffer: Record "Prepayment Inv. Line Buffer")
    var
        SalesPostPrepaymentFunctions_LC: Codeunit "SalesPost Prepayment Functions";
    begin
        // [cronus-object-functions] Fill FN fields in Sales Invoice Line.
        SalesPostPrepaymentFunctions_LC.FillFNFieldsInSalesInvLine(SalesInvLine, PrepmtInvLineBuffer);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post Prepayments", 'OnBeforeSalesCrMemoLineInsert', '', false, false)]
    local procedure OnBeforeSalesCrMemoLineInsert_FN(var SalesCrMemoLine: Record "Sales Cr.Memo Line"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; PrepmtInvLineBuffer: Record "Prepayment Inv. Line Buffer")
    var
        SalesPostPrepaymentFunctions_LC: Codeunit "SalesPost Prepayment Functions";
    begin
        // [cronus-object-functions] Fill FN fields in Sales Cr. Memo Line.
        SalesPostPrepaymentFunctions_LC.FillFNFieldsInSalesCrMemoLine(SalesCrMemoLine, PrepmtInvLineBuffer);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post Prepayments", 'OnBeforeFillInvLineBuffer', '', false, false)]
    local procedure OnBeforeFillInvLineBuffer_FN(var PrepaymentInvLineBuffer: Record "Prepayment Inv. Line Buffer"; SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line")
    var
        SalesPostPrepaymentFunctions_LC: Codeunit "SalesPost Prepayment Functions";
    begin
        // [cronus-object-functions] Fill FN fields in perpayment invoice line buffer.
        SalesPostPrepaymentFunctions_LC.FillFNFieldsInLineBuffer(PrepaymentInvLineBuffer, SalesHeader, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post Prepayments", 'OnBeforeInvoice', '', false, false)]
    local procedure OnBeforeInvoice_FN(var SalesHeader: Record "Sales Header"; var Handled: Boolean)
    var
        SalesPostPrepaymentFunctions_LC: Codeunit "SalesPost Prepayment Functions";
    begin
        // [cronus-object-functions] Call posting codeunit with SuppressCommit.
        SalesPostPrepaymentFunctions_LC.CallSalesPostPrepaymentsForInvoiceWithSuppressCommit(SalesHeader, Handled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post Prepayments", 'OnBeforeCreditMemo', '', false, false)]
    local procedure OnBeforeCreditMemo_FN(var SalesHeader: Record "Sales Header"; var Handled: Boolean)
    var
        SalesPostPrepaymentFunctions_LC: Codeunit "SalesPost Prepayment Functions";
    begin
        // [cronus-object-functions] Call posting codeunit with SuppressCommit.
        SalesPostPrepaymentFunctions_LC.CallSalesPostPrepaymentsForCrMemoWithSuppressCommit(SalesHeader, Handled);
    end;
}

