/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138706 "Purch. Comment Line Functions"
{
    // beterna KWE 05.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure ShowPurchComment_FN(DocType_P: Integer; No_P: Code[20]; LineNo_P: Integer)
    var
        PurchCommentLine_LT: Record "Purch. Comment Line";
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB43
        PurchCommentLine_LT.Reset();
        PurchCommentLine_LT.SetRange("Document Type", DocType_P);
        PurchCommentLine_LT.SetRange("No.", No_P);
        PurchCommentLine_LT.SetRange("Document Line No.", LineNo_P);
        Page.Run(Page::"Purch. Comment Sheet", PurchCommentLine_LT);
    end;
}

