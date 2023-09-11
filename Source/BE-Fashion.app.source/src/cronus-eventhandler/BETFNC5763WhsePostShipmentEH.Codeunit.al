/// <summary>
/// Codeunit contains event subscribers for codeunit 5763 "Whse.-Post Shipment".
/// Modules: [warehouse-shipment] [fashion-documents] [value-added-services]
/// </summary>
codeunit 5407868 "BET FN C5763WhsePostShipmentEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", "OnBeforePostWhseJnlLine", '', false, false)]
    local procedure OnBeforePostWhseJnlLine_FN(var PostedWhseShipmentLine: Record "Posted Whse. Shipment Line"; var TempTrackingSpecification: Record "Tracking Specification" temporary; var IsHandled: Boolean)
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // Handler that decides if the whse entries will be posted.
        BETFNWhsePostShptFuncs.CheckIfPostWhseJnlLine(PostedWhseShipmentLine, TempTrackingSpecification, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", "OnBeforeDeleteUpdateWhseShptLine", '', false, false)]
    local procedure OnBeforeDeleteUpdateWhseShptLine_FN(WhseShptLine: Record "Warehouse Shipment Line"; var DeleteWhseShptLine: Boolean)
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // [warehouse-shipment] Delete warehouse shipment line after posting.
        BETFNWhsePostShptFuncs.SetDeleteWhseShptLine(WhseShptLine, DeleteWhseShptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", "OnBeforePostUpdateWhseShptLineModify", '', false, false)]
    local procedure OnBeforePostUpdateWhseShptLineModify_FN(var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // [warehouse-shipment] Fill FN fields from sales line.
        BETFNWhsePostShptFuncs.FillWhseShpmtLineFields(WarehouseShipmentLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", "OnPostUpdateWhseDocumentsOnBeforeUpdateWhseShptHeader", '', false, false)]
    local procedure OnPostUpdateWhseDocumentsOnBeforeUpdateWhseShptHeader_FN(var WhseShptHeaderParam: Record "Warehouse Shipment Header")
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // [warehouse-shipment] Delete warehouse shipment lines (optional keine WE-Teillieferungen).
        BETFNWhsePostShptFuncs.DeleteWhseShptLines(WhseShptHeaderParam);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", "OnCreatePostedShptLineOnBeforePostedWhseShptLineInsert", '', false, false)]
    local procedure OnCreatePostedShptLineOnBeforePostedWhseShptLineInsert_FN(var PostedWhseShptLine: Record "Posted Whse. Shipment Line"; WhseShptLine: Record "Warehouse Shipment Line")
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // [warehouse-shipment] Fill FN fields.
        BETFNWhsePostShptFuncs.FillFNFieldsInPostedWhseShptLine(PostedWhseShptLine, WhseShptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", "OnCreatePostedShptLineOnBeforePostWhseJnlLine", '', false, false)]
    local procedure OnCreatePostedShptLineOnBeforePostWhseJnlLine_FN(var PostedWhseShipmentLine: Record "Posted Whse. Shipment Line"; var TempTrackingSpecification: Record "Tracking Specification" temporary; WarehouseShipmentLine: Record "Warehouse Shipment Line")
    var
        BETFNValueAddedServMgt_LC: Codeunit "BET FN Value Added Serv. Mgt.";
    begin
        // [value-added-services]
        BETFNValueAddedServMgt_LC.VASWhseShptLine2PostedWhseShptLine(WarehouseShipmentLine, PostedWhseShipmentLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", "OnAfterCreateWhseJnlLine", '', false, false)]
    local procedure OnAfterCreateWhseJnlLine_FN(var WarehouseJournalLine: Record "Warehouse Journal Line"; PostedWhseShipmentLine: Record "Posted Whse. Shipment Line")
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // [warehouse-shipment] Fill FN fields.
        BETFNWhsePostShptFuncs.FillFNFieldsOnWarehouseJournalLine(WarehouseJournalLine, PostedWhseShipmentLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", "OnBeforePostedWhseShptHeaderInsert", '', false, false)]
    local procedure OnBeforePostedWhseShptHeaderInsert_FN(var PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header"; WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
    begin
        // [cronus-object-functions]Fill fashion fields inPosted Whse. Ship. Header CreatePostedShptHeader()
        BETFNWhsePostShptFuncs.FillFNFieldsInCreatePostedShptHeader(PostedWhseShipmentHeader, WarehouseShipmentHeader);

        // [fashion-documents] Externe Dokumente kopieren.
        BETFNFashionDocumentMgt.CopyDocumentsEx(Database::"Warehouse Shipment Header",
            WarehouseShipmentHeader.SystemId,
            Database::"Posted Whse. Shipment Header",
            PostedWhseShipmentHeader.SystemId,
            false
        );
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", "OnAfterCreatePostedShptHeader", '', false, false)]
    local procedure OnAfterCreatePostedShptHeader_FN(var PostedWhseShptHeader: Record "Posted Whse. Shipment Header"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header");
    var
        BETFNValueAddedServMgt_LC: Codeunit "BET FN Value Added Serv. Mgt.";
        BETFNMultiChannelMgt: Codeunit "BET FN Multi-Channel Mgt.";
    begin
        // [value-added-services]
        BETFNValueAddedServMgt_LC.VASWhseShptHeader2PostedWhseShptHeader(WarehouseShipmentHeader, PostedWhseShptHeader);

        // [multi-channel]
        BETFNMultiChannelMgt.SendMailInhouseCollection(PostedWhseShptHeader, false);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", "OnBeforeRun", '', false, false)]
    local procedure OnBeforeRun_FN();
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // [fn-core] Show error if cronus posting codeunit is used.
        BETFNWhsePostShptFuncs.ShowErrorForWrongPostingCodeunit();
    end;


}

