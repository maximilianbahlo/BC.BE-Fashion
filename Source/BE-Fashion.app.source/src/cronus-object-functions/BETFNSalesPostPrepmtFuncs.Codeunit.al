/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079453 "BET FN Sales Post Prepmt Funcs"
{


    /// <summary>
    /// FillFNFieldsInLineBuffer.
    /// </summary>
    /// <param name="PrepmtInvLineBuf_PT">VAR Record "Prepayment Inv. Line Buffer".</param>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    procedure FillFNFieldsInLineBuffer(var PrepmtInvLineBuf_PT: Record "Prepayment Inv. Line Buffer"; SalesHeader_PT: Record "Sales Header"; SalesLine_PT: Record "Sales Line")
    begin
        // beterna CLI 16.05.19
        // Fashion BEDAV SF 15.03.16
        if not SalesHeader_PT."Compress Prepayment" then begin
            PrepmtInvLineBuf_PT."BET FN Source Document No" := SalesLine_PT."Document No.";
            PrepmtInvLineBuf_PT."BET FN Source Document Line No" := SalesLine_PT."Line No.";
        end;
    end;

    /// <summary>
    /// ShowNoSuppressCommitError.
    /// </summary>
    /// <param name="SuppressCommit">Boolean.</param>
    procedure ShowNoSuppressCommitError(SuppressCommit: Boolean)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        NoSuppressCommitErr: Label 'The sales prepayment posting codeunit must be called with SuppressCommit set to true.';
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Suppress Commit" then
            exit;
        // [fn-core] Show error if cronus posting codeunit is used without suppress commit.
        if not SuppressCommit then
            Error(NoSuppressCommitErr);
    end;

    /// <summary>
    /// CallSalesPostPrepaymentsForInvoiceWithSuppressCommit.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    /// <param name="Handled">VAR Boolean.</param>
    [Obsolete('replaced with CallSalesPostPrepaymentsForInvoiceWithSuppressCommit without Handled param', '22.0')]
    procedure CallSalesPostPrepaymentsForInvoiceWithSuppressCommit(var SalesHeader: Record "Sales Header"; var Handled: Boolean)
    var
        SalesPostPrepayments_LC: Codeunit "Sales-Post Prepayments";
    begin
        // beterna CLI 17.05.19
        SalesPostPrepayments_LC.SetSuppressCommit(true);
        SalesPostPrepayments_LC.Invoice(SalesHeader);
        Handled := true;
    end;

    /// <summary>
    /// CallSalesPostPrepaymentsForCrMemoWithSuppressCommit.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    /// <param name="Handled">VAR Boolean.</param>
    [Obsolete('replaced with CallSalesPostPrepaymentsForCrMemoWithSuppressCommit without Handled param', '22.0')]
    procedure CallSalesPostPrepaymentsForCrMemoWithSuppressCommit(var SalesHeader: Record "Sales Header"; var Handled: Boolean)
    var
        SalesPostPrepayments_LC: Codeunit "Sales-Post Prepayments";
    begin
        // beterna CLI 17.05.19
        SalesPostPrepayments_LC.SetSuppressCommit(true);
        SalesPostPrepayments_LC.CreditMemo(SalesHeader);
        Handled := true;
    end;

    /// <summary>
    /// CallSalesPostPrepaymentsForInvoiceWithSuppressCommit.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    procedure CallSalesPostPrepaymentsForInvoiceWithSuppressCommit(var SalesHeader: Record "Sales Header")
    var
        SalesPostPrepayments: Codeunit "Sales-Post Prepayments";
    begin
        SalesPostPrepayments.SetSuppressCommit(true);
        SalesPostPrepayments.Invoice(SalesHeader);
    end;

    /// <summary>
    /// CallSalesPostPrepaymentsForCrMemoWithSuppressCommit.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    procedure CallSalesPostPrepaymentsForCrMemoWithSuppressCommit(var SalesHeader: Record "Sales Header")
    var
        SalesPostPrepayments: Codeunit "Sales-Post Prepayments";
    begin
        SalesPostPrepayments.SetSuppressCommit(true);
        SalesPostPrepayments.CreditMemo(SalesHeader);
    end;

    /// <summary>
    /// FillFNFieldsInSalesInvLine.
    /// </summary>
    /// <param name="SalesInvLine_PT">VAR Record "Sales Invoice Line".</param>
    /// <param name="PrepmtInvLineBuffer_PT">Record "Prepayment Inv. Line Buffer".</param>
    procedure FillFNFieldsInSalesInvLine(var SalesInvLine_PT: Record "Sales Invoice Line"; PrepmtInvLineBuffer_PT: Record "Prepayment Inv. Line Buffer")
    var
        SalesLine_LT: Record "Sales Line";
    begin
        // beterna USC 02.02.2018 aus C442
        // BEDAV SF 15.03.16 Nur zuweisen, optisch für den Kunden besser
        if SalesLine_LT.Get(
          SalesLine_LT."Document Type"::Order,
          PrepmtInvLineBuffer_PT."BET FN Source Document No",
          PrepmtInvLineBuffer_PT."BET FN Source Document Line No")
        then begin
            SalesInvLine_PT."BET FN No 2" := SalesLine_LT."BET FN No 2";
            SalesInvLine_PT."Variant Code" := SalesLine_LT."Variant Code";
            SalesInvLine_PT."BET FN Size Run" := SalesLine_LT."BET FN Size Run";
            SalesInvLine_PT."BET FN Size" := SalesLine_LT."BET FN Size";
            SalesInvLine_PT."BET FN Colour" := SalesLine_LT."BET FN Colour";
            SalesInvLine_PT."BET FN Colour Description" := SalesLine_LT."BET FN Colour Description";
            if SalesLine_LT."Prepayment %" = 100 then begin
                SalesInvLine_PT.Quantity := SalesLine_LT."Outstanding Quantity";
                SalesInvLine_PT."Unit Price" := SalesLine_LT."Unit Price";
                SalesInvLine_PT."Line Discount %" := SalesLine_LT."Line Discount %";
            end;
        end;
    end;

    /// <summary>
    /// FillFNFieldsInSalesCrMemoLine.
    /// </summary>
    /// <param name="SalesCrMemoLine_PT">VAR Record "Sales Cr.Memo Line".</param>
    /// <param name="PrepmtInvLineBuffer_PT">Record "Prepayment Inv. Line Buffer".</param>
    procedure FillFNFieldsInSalesCrMemoLine(var SalesCrMemoLine_PT: Record "Sales Cr.Memo Line"; PrepmtInvLineBuffer_PT: Record "Prepayment Inv. Line Buffer")
    var
        SalesLine_LT: Record "Sales Line";
    begin
        // beterna USC 02.02.2018 aus C442
        // BEDAV SF 15.03.16 Nur zuweisen, optisch für den Kunden besser
        if SalesLine_LT.Get(
          SalesLine_LT."Document Type"::Order,
          PrepmtInvLineBuffer_PT."BET FN Source Document No",
          PrepmtInvLineBuffer_PT."BET FN Source Document Line No")
        then begin
            SalesCrMemoLine_PT."BET FN No 2" := SalesLine_LT."BET FN No 2";
            SalesCrMemoLine_PT."Variant Code" := SalesLine_LT."Variant Code";
            SalesCrMemoLine_PT."BET FN Size Run" := SalesLine_LT."BET FN Size Run";
            SalesCrMemoLine_PT."BET FN Size" := SalesLine_LT."BET FN Size";
            SalesCrMemoLine_PT."BET FN Colour" := SalesLine_LT."BET FN Colour";
            SalesCrMemoLine_PT."BET FN Colour Description" := SalesLine_LT."BET FN Colour Description";
            if SalesLine_LT."Prepayment %" = 100 then begin
                SalesCrMemoLine_PT.Quantity := SalesLine_LT."Outstanding Quantity";
                SalesCrMemoLine_PT."Unit Price" := SalesLine_LT."Unit Price";
                SalesCrMemoLine_PT."Line Discount %" := SalesLine_LT."Line Discount %";
            end;
        end;
    end;
}

