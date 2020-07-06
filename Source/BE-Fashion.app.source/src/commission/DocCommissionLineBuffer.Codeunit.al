codeunit 5407641 "Doc. Commission Line Buffer"
{
    // Single Instance
    // 
    // beterna SKe 05.09.2019 - created.

    SingleInstance = true;

    trigger OnRun()
    begin
    end;

    var
        DocumentCommissionLine_GTT: Record "Document Commission Line" temporary;

    [Scope('OnPrem')]
    procedure ClearBuffer()
    begin
        // beterna SKe 05.09.2019
        // clear global buffer
        DocumentCommissionLine_GTT.Reset();
        DocumentCommissionLine_GTT.DeleteAll();
    end;

    [Scope('OnPrem')]
    procedure GetDocComLinesFromBuffer(var DocumentCommissionLine_PTT: Record "Document Commission Line" temporary; OldSalesLine_PT: Record "Sales Line")
    begin
        // beterna SKe 05.09.2019
        // get lines from buffer
        DocumentCommissionLine_GTT.Reset();
        DocumentCommissionLine_GTT.SetRange("Document Line No.", OldSalesLine_PT."Line No.");
        if DocumentCommissionLine_GTT.FindSet() then
            repeat
                DocumentCommissionLine_PTT := DocumentCommissionLine_GTT;
                DocumentCommissionLine_PTT.Insert()
            until DocumentCommissionLine_GTT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure GetDocComLinesFromBuffer(var DocumentCommissionLine_PTT: Record "Document Commission Line" temporary; OldPurchaseLine_PT: Record "Purchase Line")
    begin
        // beterna SKe 05.09.2019
        // get lines from buffer
        DocumentCommissionLine_GTT.Reset();
        DocumentCommissionLine_GTT.SetRange("Document Line No.", OldPurchaseLine_PT."Line No.");
        if DocumentCommissionLine_GTT.FindSet() then
            repeat
                DocumentCommissionLine_PTT := DocumentCommissionLine_GTT;
                DocumentCommissionLine_PTT.Insert()
            until DocumentCommissionLine_GTT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure SetDocComLinesToBuffer(var DocumentCommissionLine_PTT: Record "Document Commission Line" temporary)
    begin
        // beterna SKe 05.09.2019
        // set lines to buffer
        if DocumentCommissionLine_PTT.FindSet() then
            repeat
                DocumentCommissionLine_GTT.Init();
                DocumentCommissionLine_GTT := DocumentCommissionLine_PTT;
                DocumentCommissionLine_GTT.Insert();
            until DocumentCommissionLine_PTT.Next() = 0;
    end;
}

