/// <summary>
/// Codeunit contains event subscribers for codeunit 5813 "Undo Purchase Receipt Line".
/// Modules: [cronus-object-functions] [advice]
/// </summary>
codeunit 5407880 "BET FN C5813UndoPurchRcptLnEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Purchase Receipt Line", OnAfterCopyItemJnlLineFromPurchRcpt, '', false, false)]
    local procedure UndoPurchaseReceiptLine_OnAfterCopyItemJnlLineFromPurchRcpt(var ItemJournalLine: Record "Item Journal Line"; PurchRcptHeader: Record "Purch. Rcpt. Header"; var PurchRcptLine: Record "Purch. Rcpt. Line")
    var
        UndoPurchReceiptLineFcts_LC: Codeunit "BET FN Undo PurchRcpt Ln Funcs";
    begin
        // [cronus-object-functions]Fill fashion fields inCOD5813 Undo Purchase Receipt Line PostItemJournalLine_PT().
        UndoPurchReceiptLineFcts_LC.FillFNFieldsInPostItemJnlLine(ItemJournalLine, PurchRcptHeader, PurchRcptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Purchase Receipt Line", OnBeforeNewPurchRcptLineInsert, '', false, false)]
    local procedure UndoPurchaseReceiptLine_OnBeforeNewPurchRcptLineInsert(var NewPurchRcptLine: Record "Purch. Rcpt. Line"; OldPurchRcptLine: Record "Purch. Rcpt. Line")
    var
        UndoPurchReceiptLineFcts_LC: Codeunit "BET FN Undo PurchRcpt Ln Funcs";
    begin
        // [cronus-object-functions]Fill fashion fields inCOD5813 Undo Purchase Receipt Line InsertNewReceiptLine().
        UndoPurchReceiptLineFcts_LC.FillFNFieldsInInsertNewReceiptLine(NewPurchRcptLine, OldPurchRcptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Purchase Receipt Line", OnAfterInsertNewReceiptLine, '', false, false)]
    local procedure UndoPurchaseReceiptLine_OnAfterInsertNewReceiptLine(var PurchRcptLine: Record "Purch. Rcpt. Line"; PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; var PostedWhseRcptLineFound: Boolean; DocLineNo: Integer)
    var
        AdviceMgt_LC: Codeunit "BET FN Advice Mgt";
    begin
        // [advice] Prüfen, ob nicht storniertes Avis existiert.
        AdviceMgt_LC.CheckForUncanceledAdvice(PurchRcptLine, PostedWhseReceiptLine, PostedWhseRcptLineFound, DocLineNo);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Purchase Receipt Line", OnAfterCode, '', false, false)]
    local procedure UndoPurchaseReceiptLine_OnAfterCode(var PurchRcptLine: Record "Purch. Rcpt. Line")
    var
        UndoPurchReceiptLineFcts_LC: Codeunit "BET FN Undo PurchRcpt Ln Funcs";
    begin
        // [cronus-object-functions] Setzt "Received Not Invoiced" bei Storno der Einkauslieferzeile.
        UndoPurchReceiptLineFcts_LC.UpdateReceivedNotInvoicedOnWhseRecHeader(PurchRcptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Purchase Receipt Line", OnBeforeCheckPurchRcptLine, '', false, false)]
    local procedure UndoPurchaseReceiptLine_OnBeforeCheckPurchRcptLine(var PurchRcptLine: Record "Purch. Rcpt. Line")
    var
        UndoPurchReceiptLineFcts_LC: Codeunit "BET FN Undo PurchRcpt Ln Funcs";
    begin
        // [cronus-object-functions] Fashion checks.
        UndoPurchReceiptLineFcts_LC.CheckPurchRcptLine_FN(PurchRcptLine);
    end;
}

