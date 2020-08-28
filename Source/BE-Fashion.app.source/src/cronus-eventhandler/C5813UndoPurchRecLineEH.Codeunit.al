/// <summary>
/// Codeunit contains event subscribers for codeunit 5813 "Undo Purchase Receipt Line".
/// Modules: [cronus-object-functions] [advice]
/// </summary>
codeunit 5407880 C_5813_UndoPurchRecLine_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Purchase Receipt Line", 'OnAfterCopyItemJnlLineFromPurchRcpt', '', false, false)]
    local procedure OnAfterCopyItemJnlLineFromPurchRcpt_FN(var ItemJournalLine: Record "Item Journal Line"; PurchRcptHeader: Record "Purch. Rcpt. Header"; PurchRcptLine: Record "Purch. Rcpt. Line")
    var
        UndoPurchReceiptLineFcts_LC: Codeunit "Undo Purch. Receipt Line Fcts.";
    begin
        // [cronus-object-functions] FN-Felder füllen in COD5813 Undo Purchase Receipt Line PostItemJournalLine_PT().
        UndoPurchReceiptLineFcts_LC.FillFNFieldsInPostItemJnlLine(ItemJournalLine, PurchRcptHeader, PurchRcptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Purchase Receipt Line", 'OnBeforeNewPurchRcptLineInsert', '', false, false)]
    local procedure OnBeforeNewPurchRcptLineInsert_FN(var NewPurchRcptLine: Record "Purch. Rcpt. Line"; OldPurchRcptLine: Record "Purch. Rcpt. Line")
    var
        UndoPurchReceiptLineFcts_LC: Codeunit "Undo Purch. Receipt Line Fcts.";
    begin
        // [cronus-object-functions] FN-Felder füllen in COD5813 Undo Purchase Receipt Line InsertNewReceiptLine().
        UndoPurchReceiptLineFcts_LC.FillFNFieldsInInsertNewReceiptLine(NewPurchRcptLine, OldPurchRcptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Purchase Receipt Line", 'OnAfterInsertNewReceiptLine', '', false, false)]
    local procedure OnAfterInsertNewReceiptLine_FN(var PurchRcptLine: Record "Purch. Rcpt. Line"; PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; var PostedWhseRcptLineFound: Boolean; DocLineNo: Integer)
    var
        UndoPurchReceiptLineFcts_LC: Codeunit "Undo Purch. Receipt Line Fcts.";
        AdviceMgt_LC: Codeunit "Advice Mgt.";
    begin
        // [advice] Prüfen, ob nicht storniertes Avis existiert.
        AdviceMgt_LC.CheckIfUncanceledAdviceExists(PurchRcptLine, PostedWhseReceiptLine, PostedWhseRcptLineFound, DocLineNo);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Purchase Receipt Line", 'OnAfterCode', '', false, false)]
    local procedure OnAfterCode_FN(var PurchRcptLine: Record "Purch. Rcpt. Line")
    var
        UndoPurchReceiptLineFcts_LC: Codeunit "Undo Purch. Receipt Line Fcts.";
    begin
        // [cronus-object-functions] Setzt "Received Not Invoiced" bei Storno der Einkauslieferzeile.
        UndoPurchReceiptLineFcts_LC.UpdateReceivedNotInvoicedOnWhseRecHeader(PurchRcptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Purchase Receipt Line", 'OnBeforeCheckPurchRcptLine', '', false, false)]
    local procedure OnBeforeCheckPurchRcptLine_FN(var PurchRcptLine: Record "Purch. Rcpt. Line")
    var
        UndoPurchReceiptLineFcts_LC: Codeunit "Undo Purch. Receipt Line Fcts.";
    begin
        // [cronus-object-functions] Fashion checks.
        UndoPurchReceiptLineFcts_LC.CheckPurchRcptLine_FN(PurchRcptLine);
    end;
}

