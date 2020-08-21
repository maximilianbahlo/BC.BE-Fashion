/// <summary>
/// Codeunit contains event subscribers for codeunit 5763 "Whse.-Post Shipment".
/// </summary>
codeunit 5407868 C_5763_WhsePostShipment_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", 'OnBeforePostWhseJnlLine', '', false, false)]
    local procedure OnBeforePostWhseJnlLine_FN(var PostedWhseShipmentLine: Record "Posted Whse. Shipment Line"; var TempTrackingSpecification: Record "Tracking Specification" temporary; var IsHandled: Boolean)
    var
        WarehouseJournalLineBuffer_LC: Codeunit "Warehouse Journal Line Buffer";
    begin
        // beterna SKe 13.06.2019
        // Nachgelagerte Lagerplatzpostenbuchung
        WarehouseJournalLineBuffer_LC.FashionWhsePostingForWhseShipment_FN(PostedWhseShipmentLine, TempTrackingSpecification, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", 'OnBeforeDeleteUpdateWhseShptLine', '', false, false)]
    local procedure OnBeforeDeleteUpdateWhseShptLine_FN(WhseShptLine: Record "Warehouse Shipment Line"; var DeleteWhseShptLine: Boolean)
    var
        WhsePostShipmentFN_LC: Codeunit "Whse.-Post Shipment FN";
    begin
        // beterna SKe 11.05.2020
        WhsePostShipmentFN_LC.SetDeleteWhseShptLine(WhseShptLine, DeleteWhseShptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", 'OnBeforePostUpdateWhseShptLineModify', '', false, false)]
    local procedure OnBeforePostUpdateWhseShptLineModify_FN(var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    var
        WhsePostShipmentFN_LC: Codeunit "Whse.-Post Shipment FN";
    begin
        // beterna SKe 11.05.2020
        WhsePostShipmentFN_LC.FillWhseShpmtLineFields(WarehouseShipmentLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", 'OnPostUpdateWhseDocumentsOnBeforeUpdateWhseShptHeader', '', false, false)]
    local procedure OnPostUpdateWhseDocumentsOnBeforeUpdateWhseShptHeader_FN(var WhseShptHeaderParam: Record "Warehouse Shipment Header")
    var
        WhsePostShipmentFN_LC: Codeunit "Whse.-Post Shipment FN";
    begin
        // beterna SKe 11.05.2020
        // Delete warehouse shipment lines (optional keine WE-Teillieferungen)
        WhsePostShipmentFN_LC.DeleteWhseShptLines(WhseShptHeaderParam);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", 'OnCreatePostedShptLineOnBeforePostedWhseShptLineInsert', '', false, false)]
    local procedure OnCreatePostedShptLineOnBeforePostedWhseShptLineInsert_FN(var PostedWhseShptLine: Record "Posted Whse. Shipment Line"; WhseShptLine: Record "Warehouse Shipment Line")
    var
        WhsePostShipmentFN_LC: Codeunit "Whse.-Post Shipment FN";
    begin
        // beterna SKe 12.05.2020
        WhsePostShipmentFN_LC.FillFNFieldsInPostedWhseShptLine(PostedWhseShptLine, WhseShptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", 'OnAfterCreateWhseJnlLine', '', false, false)]
    local procedure OnAfterCreateWhseJnlLine_FN(var WarehouseJournalLine: Record "Warehouse Journal Line"; PostedWhseShipmentLine: Record "Posted Whse. Shipment Line")
    var
        WhsePostShipmentFN_LC: Codeunit "Whse.-Post Shipment FN";
    begin
        // beterna SKe 12.05.2020
        // Fashion WHS
        WhsePostShipmentFN_LC.FillFNFieldsOnWarehouseJournalLine(WarehouseJournalLine, PostedWhseShipmentLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", 'OnBeforePostedWhseShptHeaderInsert', '', false, false)]
    local procedure OnBeforePostedWhseShptHeaderInsert_FN(var PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header"; WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        WhsePostShipmentFunctions_LC: Codeunit "Whse.-Post Shipment Functions";
        FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
    begin
        // beterna SKe 10.05.2019
        // FN-Felder füllen in Posted Whse. Ship. Header CreatePostedShptHeader()
        WhsePostShipmentFunctions_LC.FillFNFieldsInCreatePostedShptHeader(PostedWhseShipmentHeader, WarehouseShipmentHeader);

        // Ext.Dokumente kopieren
        FashionDocumentMgt_LC.CopyFashionDocuments(Database::"Warehouse Shipment Header",
                                                   WarehouseShipmentHeader."No.",
                                                   '',
                                                   '',
                                                   '',
                                                   Database::"Posted Whse. Shipment Header",
                                                   PostedWhseShipmentHeader."No.",
                                                   '',
                                                   '',
                                                   '',
                                                   false,
                                                   true);
    end;
}

