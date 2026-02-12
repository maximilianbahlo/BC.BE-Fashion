/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138706 "BET FN Purchase Cmt Ln Funcs"
{
    Access = Public;
    Permissions = tabledata "Purch. Comment Line" = r;

    /// <summary>
    /// ShowPurchComment_FN.
    /// </summary>
    /// <param name="DocType_P">Integer.</param>
    /// <param name="No_P">Code[20].</param>
    /// <param name="LineNo_P">Integer.</param>
    procedure ShowPurchComment_FN(DocType_P: Integer; No_P: Code[20]; LineNo_P: Integer)
    var
        PurchCommentLine_LT: Record "Purch. Comment Line";
    begin
        // Übernommen aus TAB43
        PurchCommentLine_LT.Reset();
        PurchCommentLine_LT.SetRange("Document Type", DocType_P);
        PurchCommentLine_LT.SetRange("No.", No_P);
        PurchCommentLine_LT.SetRange("Document Line No.", LineNo_P);
        Page.Run(Page::"Purch. Comment Sheet", PurchCommentLine_LT);
    end;
}

