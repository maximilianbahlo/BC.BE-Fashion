/// <summary>
/// Codeunit contains event subscribers for codeunit 5760 "Whse.-Post Receipt".
/// </summary>
codeunit 5407869 C_5760_WhsePostReceipt_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", 'OnBeforePostWhseJnlLine', '', false, false)]
    local procedure OnBeforePostWhseJnlLine_FN(var PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header"; var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; var WhseReceiptLine: Record "Warehouse Receipt Line"; var TempTrackingSpecification: Record "Tracking Specification" temporary; var IsHandled: Boolean)
    var
        WarehouseJournalLineBuffer_LC: Codeunit "Warehouse Journal Line Buffer";
    begin
        // beterna SKe 14.06.2019
        // Nachgelagerte Lagerplatzpostenbuchung
        WarehouseJournalLineBuffer_LC.FashionWhsePostingForWhseReceive_FN(PostedWhseReceiptHeader, PostedWhseReceiptLine, WhseReceiptLine, TempTrackingSpecification, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", 'OnBeforeInsertTempWhseJnlLine', '', false, false)]
    local procedure OnBeforeRegisterWhseJnlLines_FN(var TempWarehouseJournalLine: Record "Warehouse Journal Line" temporary; PostedWhseReceiptLine: Record "Posted Whse. Receipt Line")
    var
        WhsePostReceiptFN_LC: Codeunit "Whse.-Post Receipt FN";
    begin
        // beterna SKe 21.04.2020
        // Fill fashion attributes on Warehouse Journal Line
        WhsePostReceiptFN_LC.FillFNFieldsOnWarehouseJournalLine(TempWarehouseJournalLine, PostedWhseReceiptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", 'OnBeforePostUpdateWhseRcptLine', '', false, false)]
    local procedure OnBeforePostUpdateWhseRcptLine_FN(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; var WarehouseReceiptLineBuf: Record "Warehouse Receipt Line"; var DeleteWhseRcptLine: Boolean)
    var
        WhsePostReceiptFN_LC: Codeunit "Whse.-Post Receipt FN";
    begin
        // beterna SKe 22.04.2020
        // Set DeleteWhseRcptLine (optional keine WE-Teillieferungen)
        WhsePostReceiptFN_LC.SetDeleteWhseRcptLine(DeleteWhseRcptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", 'OnPostUpdateWhseDocumentsOnBeforeDeleteAll', '', false, false)]
    local procedure OnPostUpdateWhseDocumentsOnBeforeDeleteAll_FN(var WhseReceiptHeader: Record "Warehouse Receipt Header"; var WhseReceiptLine: Record "Warehouse Receipt Line")
    var
        WhsePostReceiptFN_LC: Codeunit "Whse.-Post Receipt FN";
    begin
        // beterna SKe 22.04.2020
        // Delete warehouse receipt lines (optional keine WE-Teillieferungen)
        WhsePostReceiptFN_LC.DeleteWhseRcptLines(WhseReceiptHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", 'OnPostUpdateWhseDocumentsOnBeforeWhseRcptLineModify', '', false, false)]
    local procedure OnPostUpdateWhseDocumentsOnBeforeWhseRcptLineModify_FN(var WarehouseReceiptLine: Record "Warehouse Receipt Line")
    var
        WhseRcptLineFunctions_LC: Codeunit "Whse. Rcpt. Line Functions";
    begin
        // beterna SKe 22.04.2020
        WhseRcptLineFunctions_LC.UpdateAmount_FN(WarehouseReceiptLine);
        WhseRcptLineFunctions_LC.ClearQtyToRecPartQM(WarehouseReceiptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", 'OnAfterPostUpdateWhseDocuments', '', false, false)]
    local procedure OnAfterPostUpdateWhseDocuments_FN(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var WhsePutAwayRequest: Record "Whse. Put-away Request")
    var
        WhsePostReceiptFN_LC: Codeunit "Whse.-Post Receipt FN";
    begin
        // beterna SKe 22.04.2020
        WhsePostReceiptFN_LC.UpdateDESADV_FN(WarehouseReceiptHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", 'OnBeforePostedWhseRcptLineInsert', '', false, false)]
    local procedure OnBeforePostedWhseRcptLineInsert_FN(var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; WarehouseReceiptLine: Record "Warehouse Receipt Line")
    var
        WhsePostReceiptFN_LC: Codeunit "Whse.-Post Receipt FN";
    begin
        // beterna SKe 08.05.2020
        // Fill fn fields in COD5760 CreatePostedRcptLine()
        WhsePostReceiptFN_LC.FillFNFieldsInPostedWhseRcptLine(PostedWhseReceiptLine, WarehouseReceiptLine);
    end;
}

