/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138708 "BET FN Sales Comment Ln Funcs"
{


    /// <summary>
    /// CopyDiffDocsCommentLines_FN.
    /// </summary>
    /// <param name="FromDocumentType_P">Enum "Sales Comment Document Type".</param>
    /// <param name="ToDocumentType_P">Enum "Sales Comment Document Type".</param>
    /// <param name="FromNo_P">Code[20].</param>
    /// <param name="ToNo_P">Code[20].</param>
    procedure CopyDiffDocsCommentLines_FN(FromDocumentType_P: Enum "Sales Comment Document Type"; ToDocumentType_P: Enum "Sales Comment Document Type"; FromNo_P: Code[20]; ToNo_P: Code[20])
    var
        NewSalesCommentLine_LT: Record "Sales Comment Line";
        SalesCommentLine_LT: Record "Sales Comment Line";
        NextLineNo_L: Integer;
        IsHandled: Boolean;
    begin
        OnBeforeCopyDiffDocsCommentLines_FN(FromDocumentType_P, ToDocumentType_P, FromNo_P, ToNo_P, IsHandled);
        if IsHandled then
            exit;

        // beterna KWE 05.08.2019
        // Übernommen aus TAB44
        NewSalesCommentLine_LT.Reset();
        NewSalesCommentLine_LT.SetRange("Document Type", ToDocumentType_P);
        NewSalesCommentLine_LT.SetRange("No.", ToNo_P);
        NewSalesCommentLine_LT.SetRange("Document Line No.", 0);
        NewSalesCommentLine_LT.SetRange("BET FN Source Document Type", FromDocumentType_P);
        NewSalesCommentLine_LT.SetRange("BET FN Source No", FromNo_P);
        if not NewSalesCommentLine_LT.IsEmpty() then
            exit;

        SalesCommentLine_LT.Reset();
        SalesCommentLine_LT.SetRange("Document Type", FromDocumentType_P);
        SalesCommentLine_LT.SetRange("No.", FromNo_P);
        SalesCommentLine_LT.SetRange("Document Line No.", 0);
        if SalesCommentLine_LT.Find('-') then begin
            NewSalesCommentLine_LT.Reset();
            NewSalesCommentLine_LT.SetRange("Document Type", ToDocumentType_P);
            NewSalesCommentLine_LT.SetRange("Document Line No.", 0);
            NewSalesCommentLine_LT.SetRange("No.", ToNo_P);
            if NewSalesCommentLine_LT.FindLast() then
                NextLineNo_L := NewSalesCommentLine_LT."Line No." + 10000
            else
                NextLineNo_L := 10000;

            repeat
                NewSalesCommentLine_LT := SalesCommentLine_LT;
                NewSalesCommentLine_LT."Document Type" := ToDocumentType_P;
                NewSalesCommentLine_LT."No." := ToNo_P;
                NewSalesCommentLine_LT."Line No." := NextLineNo_L;
                NextLineNo_L := NextLineNo_L + 10000;
                NewSalesCommentLine_LT."BET FN Source Document Type" := FromDocumentType_P;
                NewSalesCommentLine_LT."BET FN Source No" := FromNo_P;
                NewSalesCommentLine_LT.Insert();
            until SalesCommentLine_LT.Next() = 0;
        end;
    end;

    /// <summary>
    /// CopyExtCommentLines_FN.
    /// </summary>
    /// <param name="FromDocumentType_P">Enum "Sales Comment Document Type".</param>
    /// <param name="ToDocumentType_P">Enum "Sales Comment Document Type".</param>
    /// <param name="FromNo_P">Code[20].</param>
    /// <param name="ToNo_P">Code[20].</param>
    /// <param name="FromLineNo_P">Integer.</param>
    /// <param name="ToLineNo_P">Integer.</param>
    procedure CopyExtCommentLines_FN(FromDocumentType_P: Enum "Sales Comment Document Type"; ToDocumentType_P: Enum "Sales Comment Document Type"; FromNo_P: Code[20]; ToNo_P: Code[20]; FromLineNo_P: Integer; ToLineNo_P: Integer)
    var
        NewSalesCommentLine_LT: Record "Sales Comment Line";
        SalesCommentLine_LT: Record "Sales Comment Line";
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB44
        SalesCommentLine_LT.Reset();
        SalesCommentLine_LT.SetRange("Document Type", FromDocumentType_P);
        SalesCommentLine_LT.SetRange("No.", FromNo_P);
        SalesCommentLine_LT.SetRange("Document Line No.", FromLineNo_P);

        if SalesCommentLine_LT.Find('-') then
            repeat
                NewSalesCommentLine_LT := SalesCommentLine_LT;
                NewSalesCommentLine_LT."Document Type" := ToDocumentType_P;
                NewSalesCommentLine_LT."No." := ToNo_P;
                NewSalesCommentLine_LT."Document Line No." := ToLineNo_P;
                NewSalesCommentLine_LT.Insert();
            until SalesCommentLine_LT.Next() = 0;
    end;

    /// <summary>
    /// OnInsert_FN.
    /// </summary>
    /// <param name="SalesCommentLine_PT">VAR Record "Sales Comment Line".</param>
    procedure OnInsert_FN(var SalesCommentLine_PT: Record "Sales Comment Line")
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeOnInsertEvent(SalesCommentLine_PT, IsHandled);
        if IsHandled then
            exit;
        // beterna KWE 08.08.2019
        // Set FN categorization fields on Sales Comment Line
        case SalesCommentLine_PT."Document Type" of
            SalesCommentLine_PT."Document Type"::Order:
                begin
                    SalesCommentLine_PT."BET FN Order Confirmation" := true;
                    SalesCommentLine_PT."BET FN Delivery Note" := true;
                    SalesCommentLine_PT."BET FN Invoice" := true;
                    SalesCommentLine_PT."BET FN Picking Document" := true;
                end;
            SalesCommentLine_PT."Document Type"::Invoice:
                SalesCommentLine_PT."BET FN Invoice" := true;
            SalesCommentLine_PT."Document Type"::"Credit Memo":
                SalesCommentLine_PT."BET FN Credit Memo" := true;
            SalesCommentLine_PT."Document Type"::"Return Order":
                SalesCommentLine_PT."BET FN Credit Memo" := true;
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOnInsertEvent(var SalesCommentLine: Record "Sales Comment Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCopyDiffDocsCommentLines_FN(FromDocumentType_P: Enum Microsoft.Sales.Comment."Sales Comment Document Type"; ToDocumentType_P: Enum Microsoft.Sales.Comment."Sales Comment Document Type"; FromNo_P: Code[20]; ToNo_P: Code[20]; var IsHandled: Boolean)
    begin
    end;
}

