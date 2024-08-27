/// <summary>
/// [commission]
/// Modules: 
/// </summary>
codeunit 5407641 "BET FN Document Comm Ln Buf"
{
    // Single Instance
    // 
    // beterna SKe 05.09.2019 - created.

    SingleInstance = true;


    var
        TempDocumentCommissionLine_GTT: Record "BET FN Document Commission Ln" temporary;

    /// <summary>
    /// ClearBuffer.
    /// </summary>
    procedure ClearBuffer()
    begin
        // beterna SKe 05.09.2019
        // clear global buffer
        TempDocumentCommissionLine_GTT.Reset();
        TempDocumentCommissionLine_GTT.DeleteAll();
    end;

    /// <summary>
    /// GetDocComLinesFromBuffer.
    /// </summary>
    /// <param name="DocumentCommissionLine_PTT">Temporary VAR Record "BET FN Document Commission Ln".</param>
    /// <param name="OldSalesLine_PT">Record "Sales Line".</param>
    procedure GetDocComLinesFromBuffer(var DocumentCommissionLine_PTT: Record "BET FN Document Commission Ln" temporary; OldSalesLine_PT: Record "Sales Line")
    begin
        // beterna SKe 05.09.2019
        // get lines from buffer
        TempDocumentCommissionLine_GTT.Reset();
        TempDocumentCommissionLine_GTT.SetRange("Document Line No.", OldSalesLine_PT."Line No.");
        if TempDocumentCommissionLine_GTT.FindSet() then
            repeat
                DocumentCommissionLine_PTT := TempDocumentCommissionLine_GTT;
                DocumentCommissionLine_PTT.Insert()
            until TempDocumentCommissionLine_GTT.Next() = 0;
    end;

    /// <summary>
    /// GetDocComLinesFromBuffer.
    /// </summary>
    /// <param name="DocumentCommissionLine_PTT">Temporary VAR Record "BET FN Document Commission Ln".</param>
    /// <param name="OldPurchaseLine_PT">Record "Purchase Line".</param>
    procedure GetDocComLinesFromBuffer(var DocumentCommissionLine_PTT: Record "BET FN Document Commission Ln" temporary; OldPurchaseLine_PT: Record "Purchase Line")
    begin
        // beterna SKe 05.09.2019
        // get lines from buffer
        TempDocumentCommissionLine_GTT.Reset();
        TempDocumentCommissionLine_GTT.SetRange("Document Line No.", OldPurchaseLine_PT."Line No.");
        if TempDocumentCommissionLine_GTT.FindSet() then
            repeat
                DocumentCommissionLine_PTT := TempDocumentCommissionLine_GTT;
                DocumentCommissionLine_PTT.Insert()
            until TempDocumentCommissionLine_GTT.Next() = 0;
    end;

    /// <summary>
    /// SetDocComLinesToBuffer.
    /// </summary>
    /// <param name="DocumentCommissionLine_PTT">Temporary VAR Record "BET FN Document Commission Ln".</param>
    procedure SetDocComLinesToBuffer(var DocumentCommissionLine_PTT: Record "BET FN Document Commission Ln" temporary)
    begin
        // beterna SKe 05.09.2019
        // set lines to buffer
        if DocumentCommissionLine_PTT.FindSet() then
            repeat
                TempDocumentCommissionLine_GTT.Init();
                TempDocumentCommissionLine_GTT := DocumentCommissionLine_PTT;
                TempDocumentCommissionLine_GTT.Insert();
            until DocumentCommissionLine_PTT.Next() = 0;
    end;
}

