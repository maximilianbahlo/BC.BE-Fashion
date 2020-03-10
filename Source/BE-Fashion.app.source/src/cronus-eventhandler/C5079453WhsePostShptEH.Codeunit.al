codeunit 5407805 C_5079453_WhsePostShpt_EH
{

    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 5138662, 'OnBeforeRun', '', false, false)]
    local procedure OnBeforeRun_FN(var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    var
        WhsePostShipmentFunctions_LC: Codeunit "Whse.-Post Shipment Functions";
    begin
        // beterna SKe 10.05.2019
        // FN-Prüfungen vor WA-Buchung
        WhsePostShipmentFunctions_LC.CheckBeforePosting(WarehouseShipmentLine);

        // "Zu liefern" initialisieren, Frachtkosten berechnen
        WhsePostShipmentFunctions_LC.PreparePosting_FN(WarehouseShipmentLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, 5138662, 'OnBeforePostedWhseShptHeaderInsert', '', false, false)]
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

    [EventSubscriber(ObjectType::Codeunit, 5138662, 'OnAfterPostWhseShipment', '', false, false)]
    local procedure OnAfterPostWhseShipment_FN3(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        WhsePostShipmentFunctions_LC: Codeunit "Whse.-Post Shipment Functions";
    begin
        // beterna SKe 10.05.2019
        // FN-Funktionalität nach WA-Buchung
        WhsePostShipmentFunctions_LC.AfterPostWhseShipment_FN(WarehouseShipmentHeader);
    end;
}

