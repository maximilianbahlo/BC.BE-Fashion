codeunit 5232678 "BET FN Purch Post EH"
{
    Access = Internal;
    Permissions = tabledata "BET FN EDI Export Handler" = r,
                      tabledata "Sales Shipment Header" = r;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPostPurchaseDocDropShipment, '', false, false)]
    local procedure "Purch.-Post_OnAfterPostPurchaseDocDropShipment"(SalesShptNo: Code[20]; CommitIsSupressed: Boolean)
    var
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        SalesShipmentHeader: Record "Sales Shipment Header";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
    begin
        // [edi] Create OUT DESADV after posting Drop Shipment
        if SalesShipmentHeader.Get(SalesShptNo) then
            BETFNEDIExportMgt.CreateEdiExportHandlerEntryEx(Database::"Sales Shipment Header", 0, SalesShptNo, BETFNEDIExportHandler."EDI Document Type"::"OUT DESADV", BETFNEDIExportHandler, BETFNEDIExportHandler.Status::Create, false, Enum::"BET FN EDI OUT Processing Type"::" ");
    end;
}