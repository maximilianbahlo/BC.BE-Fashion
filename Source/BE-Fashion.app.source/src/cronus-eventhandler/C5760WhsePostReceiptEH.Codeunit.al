codeunit 5407869 C_5760_WhsePostReceipt_EH
{
    // beterna SKe 14.06.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 5760, 'OnBeforePostWhseJnlLine', '', false, false)]
    local procedure OnBeforePostWhseJnlLine_FN(var PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header"; var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; var WhseReceiptLine: Record "Warehouse Receipt Line"; var TempTrackingSpecification: Record "Tracking Specification" temporary; var IsHandled: Boolean)
    var
        WarehouseJournalLineBuffer_LC: Codeunit "Warehouse Journal Line Buffer";
    begin
        // beterna SKe 14.06.2019
        // Nachgelagerte Lagerplatzpostenbuchung
        WarehouseJournalLineBuffer_LC.FashionWhsePostingForWhseReceive_FN(PostedWhseReceiptHeader, PostedWhseReceiptLine, WhseReceiptLine, TempTrackingSpecification, IsHandled);
    end;
}

