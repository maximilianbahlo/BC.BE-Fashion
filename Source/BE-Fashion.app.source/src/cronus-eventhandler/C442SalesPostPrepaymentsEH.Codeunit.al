codeunit 5407841 C_442_SalesPostPrepayments_EH
{
    // betera USC 02.02.2018 - Objekt angelegt
    // beterna CLI 16.05.19 Code-Isolierung: FN-Code aus COD442 ausgelagert
    // beterna CLI 17.05.19 Code-Isolierung: FN-Code aus COD442 ausgelagert
    // beterna CLI 24.05.19 Upgrade BC140RTM: - Variablen auf neue Objekt-IDs gesetzt
    // beterna CLI 13.08.19 Funktionsname (alt: OnFillInvLineBuffer_FN), Event und Parameter angepasst


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post Prepayments", 'OnBeforeSalesInvLineInsert', '', false, false)]
    local procedure OnBeforeSalesInvLineInsert_FN(var SalesInvLine: Record "Sales Invoice Line"; SalesInvHeader: Record "Sales Invoice Header"; PrepmtInvLineBuffer: Record "Prepayment Inv. Line Buffer")
    var
        SalesPostPrepaymentFunctions_LC: Codeunit "SalesPost Prepayment Functions";
    begin
        SalesPostPrepaymentFunctions_LC.BeforeInsertInvLineFromPrepayment_FN(SalesInvLine, PrepmtInvLineBuffer);  // beterna USC 02.02.2018
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post Prepayments", 'OnBeforeSalesCrMemoLineInsert', '', false, false)]
    local procedure OnBeforeSalesCrMemoLineInsert_FN(var SalesCrMemoLine: Record "Sales Cr.Memo Line"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; PrepmtInvLineBuffer: Record "Prepayment Inv. Line Buffer")
    var
        SalesPostPrepaymentFunctions_LC: Codeunit "SalesPost Prepayment Functions";
    begin
        SalesPostPrepaymentFunctions_LC.BeforeInsertCrMemoLineFromPrepayment_FN(SalesCrMemoLine, PrepmtInvLineBuffer);  // beterna USC 02.02.2018
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post Prepayments", 'OnBeforeFillInvLineBuffer', '', false, false)]
    local procedure OnBeforeFillInvLineBuffer_FN(var PrepaymentInvLineBuffer: Record "Prepayment Inv. Line Buffer"; SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line")
    var
        SalesPostPrepaymentFunctions_LC: Codeunit "SalesPost Prepayment Functions";
    begin
        // beterna CLI 13.08.19
        SalesPostPrepaymentFunctions_LC.OnFillInvLineBuffer_FN(PrepaymentInvLineBuffer, SalesHeader, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post Prepayments", 'OnBeforeInvoice', '', false, false)]
    local procedure OnBeforeInvoice_FN(var SalesHeader: Record "Sales Header"; var Handled: Boolean)
    var
        SalesPostPrepaymentFunctions_LC: Codeunit "SalesPost Prepayment Functions";
    begin
        // beterna CLI 24.05.19
        SalesPostPrepaymentFunctions_LC.OnBeforeInvoice_FN(SalesHeader, Handled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post Prepayments", 'OnBeforeCreditMemo', '', false, false)]
    local procedure OnBeforeCreditMemo_FN(var SalesHeader: Record "Sales Header"; var Handled: Boolean)
    var
        SalesPostPrepaymentFunctions_LC: Codeunit "SalesPost Prepayment Functions";
    begin
        // beterna CLI 24.05.19
        SalesPostPrepaymentFunctions_LC.OnBeforeCreditMemo_FN(SalesHeader, Handled);
    end;
}

