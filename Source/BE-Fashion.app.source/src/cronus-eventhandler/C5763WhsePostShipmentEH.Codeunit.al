codeunit 5407868 C_5763_WhsePostShipment_EH
{
    // beterna SKe 13.06.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 5763, 'OnBeforePostWhseJnlLine', '', false, false)]
    local procedure OnBeforePostWhseJnlLine_FN(var PostedWhseShipmentLine: Record "Posted Whse. Shipment Line"; var TempTrackingSpecification: Record "Tracking Specification" temporary; var IsHandled: Boolean)
    var
        WarehouseJournalLineBuffer_LC: Codeunit "Warehouse Journal Line Buffer";
    begin
        // beterna SKe 13.06.2019
        // Nachgelagerte Lagerplatzpostenbuchung
        WarehouseJournalLineBuffer_LC.FashionWhsePostingForWhseShipment_FN(PostedWhseShipmentLine, TempTrackingSpecification, IsHandled);
    end;
}

