namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Sales.Document;
using Microsoft.Utilities;
using System.Utilities;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Ledger;

/// <summary>
/// Subscribes to BET FN Sales Header Functions.OnUpdateCommissionLinesPerLine and
/// recreates commission lines for each eligible Sales Line during header update.
/// </summary>
codeunit 5595126 CommSalesHeaderFunctions
{
    Access = Internal;
    Permissions =
        tabledata DocumentCommissionLine = r,
        tabledata "Sales Header" = r;
    internal procedure UpdateCommissionFromSalesOrderList(var SalesHeader: Record "Sales Header"; ShowConfirm: Boolean)
    var
        TempSalesHeader: Record "Sales Header" temporary;
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        ConfirmManagement: Codeunit "Confirm Management";
        DocumentHeader: RecordRef;
        TempDocumentHeader: RecordRef;
        ConfirmQst: Label 'Would you like to update commission lines for %1 marked sales headers?', Comment = '%1 = No of Documents';
    begin
        if ShowConfirm then
            if not ConfirmManagement.GetResponse(StrSubstNo(ConfirmQst, SalesHeader.Count()), true) then
                exit;

        if SalesHeader.FindSet() then
            repeat
                DocumentHeader.GetTable(SalesHeader);
                TempDocumentHeader.GetTable(TempSalesHeader);
                CommissionLineMgrResolver.GetSalesLineMgr().UpdateCommissionLines(DocumentHeader, TempDocumentHeader);
                TempDocumentHeader.SetTable(TempSalesHeader);
            until SalesHeader.Next() = 0;

        OpenSalesOrdersWithoutCommissionLines(ShowConfirm, TempSalesHeader);
    end;

    internal procedure UpdateCommissionFromSalesOrder(var SalesHeader: Record "Sales Header"; ShowConfirm: Boolean)
    var
        TempSalesHeader: Record "Sales Header" temporary;
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        ConfirmManagement: Codeunit "Confirm Management";
        DocumentHeader: RecordRef;
        TempDocumentHeader: RecordRef;
        ConfirmQst: Label 'Would you like to update commission lines?';
    begin
        if ShowConfirm then
            if not ConfirmManagement.GetResponse(ConfirmQst, true) then
                exit;

        DocumentHeader.GetTable(SalesHeader);
        TempDocumentHeader.GetTable(TempSalesHeader);
        CommissionLineMgrResolver.GetSalesLineMgr().UpdateCommissionLines(DocumentHeader, TempDocumentHeader);
        TempDocumentHeader.SetTable(TempSalesHeader);

        OpenSalesOrdersWithoutCommissionLines(ShowConfirm, TempSalesHeader);
    end;

    /// <summary>
    /// Confirms an agent change when commission lines exist.
    /// </summary>
    /// <param name="SalesHeader"></param>
    /// <param name="UpdateSalesLines"></param>
    internal procedure ConfirmAgentUpdate(var SalesHeader: Record "Sales Header"; var UpdateSalesLines: Boolean)
    var
        BETFNDocumentCommissionLn: Record DocumentCommissionLine;
        ConfirmManagement: Codeunit "Confirm Management";
        RecreateProvLinesMsg: Label 'If you change %1, the existing commission lines will be deleted and new commission lines based on the new information on the header will be created.\\Do you want to continue?', Comment = '%1: FieldCaption';
    begin
        if not UpdateSalesLines then
            exit;

        BETFNDocumentCommissionLn.Reset();
        BETFNDocumentCommissionLn.SetRange("Source Document Type", SalesHeader."Document Type");
        BETFNDocumentCommissionLn.SetRange("Source Document No.", SalesHeader."No.");
        if BETFNDocumentCommissionLn.IsEmpty() or SalesHeader.GetHideValidationDialog() then
            exit;

        UpdateSalesLines := ConfirmManagement.GetResponse(StrSubstNo(RecreateProvLinesMsg, SalesHeader.FieldCaption("BET FN Agent No")), false);
    end;

    local procedure OpenSalesOrdersWithoutCommissionLines(ShowConfirm: Boolean; var TempSalesHeader: Record "Sales Header" temporary)
    var
        PageManagement: Codeunit "Page Management";
        ShowDocsMsg: Label 'Could not find commission lines for the following sales headers: ';
    begin
        TempSalesHeader.Reset();
        if TempSalesHeader.IsEmpty() then
            exit;

        if ShowConfirm then begin
            PageManagement.PageRun(TempSalesHeader);
            Message(ShowDocsMsg);
        end;
    end;

}
