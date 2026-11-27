namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Purchases.Document;
using Microsoft.Sales.Document;
using BeTerna.Fashion.Commission.Ledger;

/// <summary>
/// [commission]
/// Modules: 
/// </summary>
codeunit 5595087 DocCommissionLineBuffer
{
    Access = Public;
    SingleInstance = true;

    var
        TempDocumentCommissionLine: Record DocumentCommissionLine temporary;

    /// <summary>
    /// ClearBuffer.
    /// </summary>
    procedure ClearBuffer()
    begin
        // clear global buffer
        TempDocumentCommissionLine.Reset();
        TempDocumentCommissionLine.DeleteAll(false);
    end;

    /// <summary>
    /// GetDocComLinesFromBuffer.
    /// </summary>
    /// <param name="DocumentCommissionLine_PTT">Temporary VAR Record "BET FN Document Commission Ln".</param>
    /// <param name="OldSalesLine_PT">Record "Sales Line".</param>
    procedure GetDocComLinesFromBuffer(var DocumentCommissionLine_PTT: Record DocumentCommissionLine temporary; OldSalesLine_PT: Record "Sales Line")
    begin
        // get lines from buffer
        TempDocumentCommissionLine.Reset();
        TempDocumentCommissionLine.SetRange("Source Document Line No.", OldSalesLine_PT."Line No.");
        if TempDocumentCommissionLine.FindSet() then
            repeat
                DocumentCommissionLine_PTT := TempDocumentCommissionLine;
                DocumentCommissionLine_PTT.Insert(false);
            until TempDocumentCommissionLine.Next() = 0;
    end;

    /// <summary>
    /// GetDocComLinesFromBuffer.
    /// </summary>
    /// <param name="DocumentCommissionLine_PTT">Temporary VAR Record "BET FN Document Commission Ln".</param>
    /// <param name="OldPurchaseLine_PT">Record "Purchase Line".</param>
    procedure GetDocComLinesFromBuffer(var DocumentCommissionLine_PTT: Record DocumentCommissionLine temporary; OldPurchaseLine_PT: Record "Purchase Line")
    begin
        // get lines from buffer
        TempDocumentCommissionLine.Reset();
        TempDocumentCommissionLine.SetRange("Source Document Line No.", OldPurchaseLine_PT."Line No.");
        if TempDocumentCommissionLine.FindSet() then
            repeat
                DocumentCommissionLine_PTT := TempDocumentCommissionLine;
                DocumentCommissionLine_PTT.Insert(false);
            until TempDocumentCommissionLine.Next() = 0;
    end;

    /// <summary>
    /// SetDocComLinesToBuffer.
    /// </summary>
    /// <param name="DocumentCommissionLine_PTT">Temporary VAR Record "BET FN Document Commission Ln".</param>
    procedure SetDocComLinesToBuffer(var DocumentCommissionLine_PTT: Record DocumentCommissionLine temporary)
    begin
        // set lines to buffer
        if DocumentCommissionLine_PTT.FindSet() then
            repeat
                TempDocumentCommissionLine.Init();
                TempDocumentCommissionLine := DocumentCommissionLine_PTT;
                TempDocumentCommissionLine.Insert(false);
            until DocumentCommissionLine_PTT.Next() = 0;
    end;
}

