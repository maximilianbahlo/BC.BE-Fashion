/// <summary>
/// Codeunit contains event subscribers for codeunit 5763 "Whse.-Post Shipment".
/// Modules: [warehouse-shipment] [fashion-documents] 
/// </summary>
codeunit 5407868 "BET FN C5763WhsePostShipmentEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", 'OnBeforePostWhseJnlLine', '', false, false)]
    local procedure OnBeforePostWhseJnlLine_FN(var PostedWhseShipmentLine: Record "Posted Whse. Shipment Line"; var TempTrackingSpecification: Record "Tracking Specification" temporary; var IsHandled: Boolean)
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // Handler that decides if the whse entries will be posted.
        BETFNWhsePostShptFuncs.CheckIfPostWhseJnlLine(PostedWhseShipmentLine, TempTrackingSpecification, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", 'OnBeforeDeleteUpdateWhseShptLine', '', false, false)]
    local procedure OnBeforeDeleteUpdateWhseShptLine_FN(WhseShptLine: Record "Warehouse Shipment Line"; var DeleteWhseShptLine: Boolean)
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // [warehouse-shipment] Delete warehouse shipment line after posting.
        BETFNWhsePostShptFuncs.SetDeleteWhseShptLine(WhseShptLine, DeleteWhseShptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", 'OnBeforePostUpdateWhseShptLineModify', '', false, false)]
    local procedure OnBeforePostUpdateWhseShptLineModify_FN(var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // [warehouse-shipment] Fill FN fields from sales line.
        BETFNWhsePostShptFuncs.FillWhseShpmtLineFields(WarehouseShipmentLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", 'OnPostUpdateWhseDocumentsOnBeforeUpdateWhseShptHeader', '', false, false)]
    local procedure OnPostUpdateWhseDocumentsOnBeforeUpdateWhseShptHeader_FN(var WhseShptHeaderParam: Record "Warehouse Shipment Header")
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // [warehouse-shipment] Delete warehouse shipment lines (optional keine WE-Teillieferungen).
        BETFNWhsePostShptFuncs.DeleteWhseShptLines(WhseShptHeaderParam);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", 'OnCreatePostedShptLineOnBeforePostedWhseShptLineInsert', '', false, false)]
    local procedure OnCreatePostedShptLineOnBeforePostedWhseShptLineInsert_FN(var PostedWhseShptLine: Record "Posted Whse. Shipment Line"; WhseShptLine: Record "Warehouse Shipment Line")
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // [warehouse-shipment] Fill FN fields.
        BETFNWhsePostShptFuncs.FillFNFieldsInPostedWhseShptLine(PostedWhseShptLine, WhseShptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", 'OnAfterCreateWhseJnlLine', '', false, false)]
    local procedure OnAfterCreateWhseJnlLine_FN(var WarehouseJournalLine: Record "Warehouse Journal Line"; PostedWhseShipmentLine: Record "Posted Whse. Shipment Line")
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // [warehouse-shipment] Fill FN fields.
        BETFNWhsePostShptFuncs.FillFNFieldsOnWarehouseJournalLine(WarehouseJournalLine, PostedWhseShipmentLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", 'OnBeforePostedWhseShptHeaderInsert', '', false, false)]
    local procedure OnBeforePostedWhseShptHeaderInsert_FN(var PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header"; WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        WhsePostShipmentFunctions_LC: Codeunit "BET FN Whse Post Shpt Funcs";
        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
    begin
        // [cronus-object-functions] FN-Felder füllen in Posted Whse. Ship. Header CreatePostedShptHeader()
        WhsePostShipmentFunctions_LC.FillFNFieldsInCreatePostedShptHeader(PostedWhseShipmentHeader, WarehouseShipmentHeader);

        // [fashion-documents] Externe Dokumente kopieren.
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

