namespace BeTerna.Fashion.Commission.Ledger;

using Microsoft.Purchases.Document;
using Microsoft.Sales.Document;
using Microsoft.Sales.History;

codeunit 5595066 CommLegacyEventProvider
{
    Access = Public;

    internal procedure Raise_OnBeforeReleasePurchInvoice_CreatePurchInvFromComDoc(var CommCalculationHeader: Record CommissionCalculationHeader; PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    begin
        OnBeforeReleasePurchInvoice_CreatePurchInvFromComDoc(CommCalculationHeader, PurchaseHeader, IsHandled)
    end;

    internal procedure Raise_OnBeforeModifyPurchaseLn_CreatePurchInvFromComDoc(var PurchaseLine: Record "Purchase Line"; var CommissionLine: Record CommissionCalculationLine)
    begin
        OnBeforeModifyPurchaseLn_CreatePurchInvFromComDoc(PurchaseLine, CommissionLine)
    end;

    internal procedure Raise_OnBeforeModifyPurchasHeader_CreatePurchInvFromComDoc(var PurchaseHeader: Record "Purchase Header"; var CommCalculationHeader: Record CommissionCalculationHeader)
    begin
        OnBeforeModifyPurchasHeader_CreatePurchInvFromComDoc(PurchaseHeader, CommCalculationHeader)
    end;

    internal procedure Raise_OnBeforeCommissionLineCalcSums_CreatePurchInvFromComDoc(var CommissionLine: Record CommissionCalculationLine; var CommCalculationHeader: Record CommissionCalculationHeader)
    begin
        OnBeforeCommissionLineCalcSums_CreatePurchInvFromComDoc(CommissionLine, CommCalculationHeader)
    end;

    internal procedure Raise_OnBeforeInsertCommissionEntry_CreateCommEntrySalesInv(var CommissionEntry: Record CommissionEntry; DocumentCommissionLine: Record DocumentCommissionLine; SalesInvLine: Record "Sales Invoice Line"; SalesInvHeader: Record "Sales Invoice Header"; SalesLine: Record "Sales Line")
    begin
        OnBeforeInsertCommissionEntry_CreateCommEntrySalesInv(CommissionEntry, DocumentCommissionLine, SalesInvLine, SalesInvHeader, SalesLine)
    end;

    internal procedure Raise_OnBeforeInsertCommissionEntry_CreateCommEntrySalesCrMemo(var CommissionEntry: Record CommissionEntry; DocumentCommissionLine: Record DocumentCommissionLine; SalesCrMemoLine: Record "Sales Cr.Memo Line"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesLine: Record "Sales Line")
    begin
        OnBeforeInsertCommissionEntry_CreateCommEntrySalesCrMemo(CommissionEntry, DocumentCommissionLine, SalesCrMemoLine, SalesCrMemoHeader, SalesLine)
    end;

    internal procedure Raise_OnCaseChangedFieldNameElse_UpdateSalesCommLines(ChangedFieldName: Text[100]; SalesLine: Record "Sales Line")
    begin
        OnCaseChangedFieldNameElse_UpdateSalesCommLines(ChangedFieldName, SalesLine)
    end;

    internal procedure Raise_OnAfterCalculateCommission_CalcSalesCommLines(var DocCommissionLine: Record DocumentCommissionLine; SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line")
    begin
        OnAfterCalculateCommission_CalcSalesCommLines(DocCommissionLine, SalesHeader, SalesLine)
    end;

    internal procedure Raise_OnBeforeCreateSalesCommissionLinesFromModify(var SalesLine: Record "Sales Line"; RunTrigger: Boolean; var IsHandled: Boolean)
    begin
        OnBeforeCreateSalesCommissionLinesFromModify(SalesLine, RunTrigger, IsHandled)
    end;

    internal procedure Raise_OnBeforeDocumentCommissionLineInsert_CreateSalesCommLines(var DocumentCommissionLine: Record DocumentCommissionLine; var SalesLine: Record "Sales Line"; Agent: Record "BET FN Agent")
    begin
        OnBeforeDocumentCommissionLineInsert_CreateSalesCommLines(DocumentCommissionLine, SalesLine, Agent)
    end;

    internal procedure Raise_OnBeforeCreateSalesCommissionLinesForLine(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
        OnBeforeCreateSalesCommissionLinesForLine(SalesLine, IsHandled)
    end;

    internal procedure Raise_OnBeforeCreateSalesCommissionLines(var SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line")
    begin
        OnBeforeCreateSalesCommissionLines(SalesHeader, SalesLine)
    end;

    internal procedure Raise_OnBeforeUpdateLines(var SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var UpdateLines: Boolean)
    begin
        OnBeforeUpdateLines(SalesHeader, SalesLine, UpdateLines)
    end;

    internal procedure Raise_OnBufferDocCommLineWasNotThere(var TempDocumentCommissionLineT: Record DocumentCommissionLine temporary; OldSalesLine: Record "Sales Line"; NewSalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
        OnBufferDocCommLineWasNotThere(TempDocumentCommissionLineT, OldSalesLine, NewSalesLine, IsHandled)
    end;

    internal procedure Raise_OnBufferDocCommLineIsAlreadyThere(DocumentCommissionLine: Record DocumentCommissionLine; var TempDocumentCommissionLineT: Record DocumentCommissionLine temporary; OldSalesLine: Record "Sales Line"; NewSalesLine: Record "Sales Line")
    begin
        OnBufferDocCommLineIsAlreadyThere(DocumentCommissionLine, TempDocumentCommissionLineT, OldSalesLine, NewSalesLine)
    end;

    internal procedure Raise_OnBeforeFindCommission_CalcCommissionFromCommEntry(CommissionEntry: Record CommissionEntry; var CommissionCalcLine: Record CommissionCalculationLine; DocAmtInclVATLCY: Decimal; DocAmtLCY: Decimal; var IsHandled: Boolean)
    begin
        OnBeforeFindCommission_CalcCommissionFromCommEntry(CommissionEntry, CommissionCalcLine, DocAmtInclVATLCY, DocAmtLCY, IsHandled)
    end;

    internal procedure Raise_OnBeforeCalcCommission_CalcCommissionFromDocComLine(var DocCommissionLine: Record DocumentCommissionLine; DocAmt: Decimal; DocAmtVAT: Decimal; DocDiscPercent: Decimal; var IsHandled: Boolean; var IsHandledExitValue: Decimal)
    begin
        OnBeforeCalcCommission_CalcCommissionFromDocComLine(DocCommissionLine, DocAmt, DocAmtVAT, DocDiscPercent, IsHandled, IsHandledExitValue)
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeReleasePurchInvoice_CreatePurchInvFromComDoc(var CommCalculationHeader: Record CommissionCalculationHeader; PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyPurchaseLn_CreatePurchInvFromComDoc(var PurchaseLine: Record "Purchase Line"; var CommissionLine: Record CommissionCalculationLine)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyPurchasHeader_CreatePurchInvFromComDoc(var PurchaseHeader: Record "Purchase Header"; var CommCalculationHeader: Record CommissionCalculationHeader)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCommissionLineCalcSums_CreatePurchInvFromComDoc(var CommissionLine: Record CommissionCalculationLine; var CommCalculationHeader: Record CommissionCalculationHeader)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertCommissionEntry_CreateCommEntrySalesInv(var CommissionEntry: Record CommissionEntry; DocumentCommissionLine: Record DocumentCommissionLine; SalesInvLine: Record "Sales Invoice Line"; SalesInvHeader: Record "Sales Invoice Header"; SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertCommissionEntry_CreateCommEntrySalesCrMemo(var CommissionEntry: Record CommissionEntry; DocumentCommissionLine: Record DocumentCommissionLine; SalesCrMemoLine: Record "Sales Cr.Memo Line"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCaseChangedFieldNameElse_UpdateSalesCommLines(ChangedFieldName: Text[100]; SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCalculateCommission_CalcSalesCommLines(var DocCommissionLine: Record DocumentCommissionLine; SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesCommissionLinesFromModify(var SalesLine: Record "Sales Line"; RunTrigger: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeDocumentCommissionLineInsert_CreateSalesCommLines(var DocumentCommissionLine: Record DocumentCommissionLine; var SalesLine: Record "Sales Line"; Agent: Record "BET FN Agent")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesCommissionLinesForLine(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesCommissionLines(var SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateLines(var SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var UpdateLines: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBufferDocCommLineWasNotThere(var TempDocumentCommissionLineT: Record DocumentCommissionLine temporary; OldSalesLine: Record "Sales Line"; NewSalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBufferDocCommLineIsAlreadyThere(DocumentCommissionLine: Record DocumentCommissionLine; var TempDocumentCommissionLineT: Record DocumentCommissionLine temporary; OldSalesLine: Record "Sales Line"; NewSalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindCommission_CalcCommissionFromCommEntry(CommissionEntry: Record CommissionEntry; var CommissionCalcLine: Record CommissionCalculationLine; DocAmtInclVATLCY: Decimal; DocAmtLCY: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalcCommission_CalcCommissionFromDocComLine(var DocCommissionLine: Record DocumentCommissionLine; DocAmt: Decimal; DocAmtVAT: Decimal; DocDiscPercent: Decimal; var IsHandled: Boolean; var IsHandledExitValue: Decimal)
    begin
    end;
}