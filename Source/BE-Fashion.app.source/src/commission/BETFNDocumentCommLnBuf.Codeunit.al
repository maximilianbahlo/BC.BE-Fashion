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

    trigger OnRun()
    begin
    end;

    var
        TempDocumentCommissionLine_GTT: Record "BET FN Document Commission Ln" temporary;

    [Scope('OnPrem')]
    procedure ClearBuffer()
    begin
        // beterna SKe 05.09.2019
        // clear global buffer
        TempDocumentCommissionLine_GTT.Reset();
        TempDocumentCommissionLine_GTT.DeleteAll();
    end;

    [Scope('OnPrem')]
    procedure GetDocComLinesFromBuffer(var DocumentCommissionLine_PTT: Record "BET FN Document Commission Ln" temporary; OldSalesLine_PT: Record "Sales Line")
    begin
        // beterna SKe 05.09.2019
        // get lines from buffer
        TempDocumentCommissionLine_GTT.Reset();
        TempDocumentCommissionLine_GTT.SetRange("Document Line No.", OldSalesLine_PT."Line No.");
        if TempDocumentCommissionLine_GTT.FindSet() then begin
            repeat
                DocumentCommissionLine_PTT := TempDocumentCommissionLine_GTT;
                DocumentCommissionLine_PTT.Insert()
            until TempDocumentCommissionLine_GTT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure GetDocComLinesFromBuffer(var DocumentCommissionLine_PTT: Record "BET FN Document Commission Ln" temporary; OldPurchaseLine_PT: Record "Purchase Line")
    begin
        // beterna SKe 05.09.2019
        // get lines from buffer
        TempDocumentCommissionLine_GTT.Reset();
        TempDocumentCommissionLine_GTT.SetRange("Document Line No.", OldPurchaseLine_PT."Line No.");
        if TempDocumentCommissionLine_GTT.FindSet() then begin
            repeat
                DocumentCommissionLine_PTT := TempDocumentCommissionLine_GTT;
                DocumentCommissionLine_PTT.Insert()
            until TempDocumentCommissionLine_GTT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure SetDocComLinesToBuffer(var DocumentCommissionLine_PTT: Record "BET FN Document Commission Ln" temporary)
    begin
        // beterna SKe 05.09.2019
        // set lines to buffer
        if DocumentCommissionLine_PTT.FindSet() then begin
            repeat
                TempDocumentCommissionLine_GTT.Init();
                TempDocumentCommissionLine_GTT := DocumentCommissionLine_PTT;
                TempDocumentCommissionLine_GTT.Insert();
            until DocumentCommissionLine_PTT.Next() = 0;
        end;
    end;
}

