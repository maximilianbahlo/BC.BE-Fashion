/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079453 "SalesPost Prepayment Functions"
{
    // beterna CLI 16.05.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD442 ausgelagert
    // beterna CLI 17.05.19 Code-Isolierung: Aufruf COD442 mit unterdrücktem COMMIT


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInLineBuffer(var PrepmtInvLineBuf_PT: Record "Prepayment Inv. Line Buffer"; SalesHeader_PT: Record "Sales Header"; SalesLine_PT: Record "Sales Line")
    begin
        // beterna CLI 16.05.19
        // Fashion BEDAV SF 15.03.16
        if not SalesHeader_PT."Compress Prepayment" then begin
            PrepmtInvLineBuf_PT."Source Document No." := SalesLine_PT."Document No.";
            PrepmtInvLineBuf_PT."Source Document Line No." := SalesLine_PT."Line No.";
        end;
    end;

    [Scope('OnPrem')]
    procedure CallSalesPostPrepaymentsForInvoiceWithSuppressCommit(var SalesHeader: Record "Sales Header"; var Handled: Boolean)
    var
        SalesPostPrepayments_LC: Codeunit "Sales-Post Prepayments";
    begin
        // beterna CLI 17.05.19
        SalesPostPrepayments_LC.SetSuppressCommit(true);
        SalesPostPrepayments_LC.Invoice(SalesHeader);
        Handled := true;
    end;

    [Scope('OnPrem')]
    procedure CallSalesPostPrepaymentsForCrMemoWithSuppressCommit(var SalesHeader: Record "Sales Header"; var Handled: Boolean)
    var
        SalesPostPrepayments_LC: Codeunit "Sales-Post Prepayments";
    begin
        // beterna CLI 17.05.19
        SalesPostPrepayments_LC.SetSuppressCommit(true);
        SalesPostPrepayments_LC.CreditMemo(SalesHeader);
        Handled := true;
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInSalesInvLine(var SalesInvLine_PT: Record "Sales Invoice Line"; PrepmtInvLineBuffer_PT: Record "Prepayment Inv. Line Buffer")
    var
        SalesLine_LT: Record "Sales Line";
    begin
        // beterna USC 02.02.2018 aus C442
        // BEDAV SF 15.03.16 Nur zuweisen, optisch für den Kunden besser
        if SalesLine_LT.Get(
          SalesLine_LT."Document Type"::Order,
          PrepmtInvLineBuffer_PT."Source Document No.",
          PrepmtInvLineBuffer_PT."Source Document Line No.")
        then begin
            SalesInvLine_PT."No. 2" := SalesLine_LT."No. 2";
            SalesInvLine_PT."Variant Code" := SalesLine_LT."Variant Code";
            SalesInvLine_PT."Size Run" := SalesLine_LT."Size Run";
            SalesInvLine_PT.Size := SalesLine_LT.Size;
            SalesInvLine_PT.Colour := SalesLine_LT.Colour;
            SalesInvLine_PT."Colour Description" := SalesLine_LT."Colour Description";
            if SalesLine_LT."Prepayment %" = 100 then begin
                SalesInvLine_PT.Quantity := SalesLine_LT."Outstanding Quantity";
                SalesInvLine_PT."Unit Price" := SalesLine_LT."Unit Price";
                SalesInvLine_PT."Line Discount %" := SalesLine_LT."Line Discount %";
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInSalesCrMemoLine(var SalesCrMemoLine_PT: Record "Sales Cr.Memo Line"; PrepmtInvLineBuffer_PT: Record "Prepayment Inv. Line Buffer")
    var
        SalesLine_LT: Record "Sales Line";
    begin
        // beterna USC 02.02.2018 aus C442
        // BEDAV SF 15.03.16 Nur zuweisen, optisch für den Kunden besser
        if SalesLine_LT.Get(
          SalesLine_LT."Document Type"::Order,
          PrepmtInvLineBuffer_PT."Source Document No.",
          PrepmtInvLineBuffer_PT."Source Document Line No.")
        then begin
            SalesCrMemoLine_PT."No. 2" := SalesLine_LT."No. 2";
            SalesCrMemoLine_PT."Variant Code" := SalesLine_LT."Variant Code";
            SalesCrMemoLine_PT."Size Run" := SalesLine_LT."Size Run";
            SalesCrMemoLine_PT.Size := SalesLine_LT.Size;
            SalesCrMemoLine_PT.Colour := SalesLine_LT.Colour;
            SalesCrMemoLine_PT."Colour Description" := SalesLine_LT."Colour Description";
            if SalesLine_LT."Prepayment %" = 100 then begin
                SalesCrMemoLine_PT.Quantity := SalesLine_LT."Outstanding Quantity";
                SalesCrMemoLine_PT."Unit Price" := SalesLine_LT."Unit Price";
                SalesCrMemoLine_PT."Line Discount %" := SalesLine_LT."Line Discount %";
            end;
        end;
    end;
}

