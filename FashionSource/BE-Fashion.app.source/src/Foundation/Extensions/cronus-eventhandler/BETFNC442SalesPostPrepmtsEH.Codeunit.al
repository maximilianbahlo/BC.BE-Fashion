/// <summary>
/// Codeunit contains event subscribers for code-unit 442 "Sales-Post Prepayments".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407841 "BET FN C442SalesPostPrepmtsEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post Prepayments", OnBeforeSalesInvLineInsert, '', false, false)]
    local procedure SalesPostPrepayments_OnBeforeSalesInvLineInsert(var SalesInvLine: Record "Sales Invoice Line"; PrepmtInvLineBuffer: Record "Prepayment Inv. Line Buffer")
    var
        SalesPostPrepaymentFunctions_LC: Codeunit "BET FN Sales Post Prepmt Funcs";
    begin
        // [cronus-object-functions] Fill FN fields in Sales Invoice Line.
        SalesPostPrepaymentFunctions_LC.FillFNFieldsInSalesInvLine(SalesInvLine, PrepmtInvLineBuffer);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post Prepayments", OnBeforeSalesCrMemoLineInsert, '', false, false)]
    local procedure SalesPostPrepayments_OnBeforeSalesCrMemoLineInsert(var SalesCrMemoLine: Record "Sales Cr.Memo Line"; PrepmtInvLineBuffer: Record "Prepayment Inv. Line Buffer")
    var
        SalesPostPrepaymentFunctions_LC: Codeunit "BET FN Sales Post Prepmt Funcs";
    begin
        // [cronus-object-functions] Fill FN fields in Sales Cr. Memo Line.
        SalesPostPrepaymentFunctions_LC.FillFNFieldsInSalesCrMemoLine(SalesCrMemoLine, PrepmtInvLineBuffer);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post Prepayments", OnBeforeFillInvLineBuffer, '', false, false)]
    local procedure SalesPostPrepayments_OnBeforeFillInvLineBuffer(var PrepaymentInvLineBuffer: Record "Prepayment Inv. Line Buffer"; SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line")
    var
        SalesPostPrepaymentFunctions_LC: Codeunit "BET FN Sales Post Prepmt Funcs";
    begin
        // [cronus-object-functions] Fill FN fields in perpayment invoice line buffer.
        SalesPostPrepaymentFunctions_LC.FillFNFieldsInLineBuffer(PrepaymentInvLineBuffer, SalesHeader, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post Prepayments", OnBeforeInvoice, '', false, false)]
    local procedure SalesPostPrepayments_OnBeforeInvoice(var SalesHeader: Record "Sales Header"; var Handled: Boolean)
    var
        BETFWPrepaymentMgt: Codeunit "BET FN Prepayment Fashion Mgt";
    begin
        BETFWPrepaymentMgt.OnBeforeInvoice(SalesHeader, Handled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post Prepayments", OnBeforePostPrepayments, '', false, false)]
    local procedure SalesPostPrepayments_OnBeforePostPrepayments(CommitIsSuppressed: Boolean)
    var
        SalesPostPrepaymentFunctions_LC: Codeunit "BET FN Sales Post Prepmt Funcs";
    begin
        // [fn-core] Show error if cronus posting codeunit is used without commit.
        SalesPostPrepaymentFunctions_LC.ShowNoSuppressCommitError(CommitIsSuppressed);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post Prepayments", OnAfterSalesInvHeaderInsert, '', false, false)]
    local procedure SalesPostPrepayments_OnAfterSalesInvHeaderInsert(var SalesInvoiceHeader: Record "Sales Invoice Header")
    var
        BETFNEmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
    begin
        if SalesInvoiceHeader.IsTemporary() then
            exit;
        BETFNEmailDocumentMgt.CreateEmailDocumentEntryWithSourceNo(SalesInvoiceHeader."No.", Database::"Sales Invoice Header", SalesInvoiceHeader.SystemId, false, "BET FN Email Doc. Entry Type"::Invoice);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post Prepayments", OnAfterSalesCrMemoHeaderInsert, '', false, false)]
    local procedure SalesPostPrepayments_OnAfterSalesCrMemoHeaderInsert(var SalesCrMemoHeader: Record "Sales Cr.Memo Header")
    var
        BETFNEmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
    begin
        if SalesCrMemoHeader.IsTemporary() then
            exit;
        BETFNEmailDocumentMgt.CreateEmailDocumentEntryWithSourceNo(SalesCrMemoHeader."No.", Database::"Sales Cr.Memo Header", SalesCrMemoHeader.SystemId, false, "BET FN Email Doc. Entry Type"::"Cr.Memo");
    end;
}

