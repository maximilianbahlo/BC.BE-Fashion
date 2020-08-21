/// <summary>
/// Codeunit contains event subscribers for table 110 "Sales Shipment Header".
/// </summary>
codeunit 5407813 T_110_SalesShipmentHeader_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Sales Shipment Header", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertEvent_FN(var Rec: Record "Sales Shipment Header"; RunTrigger: Boolean)
    var
        SalesShipmentHeaderExtended_LT: Record "Sales Shipment Header Extended";
    begin
        // beterna USC 26.04.2017 (#901) Insert Extended Sales Shipment Header
        if not Rec.IsTemporary() then
            SalesShipmentHeaderExtended_LT.InsertSalesShipHeaderExtFromSalesShipHeader(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Shipment Header", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDeleteEvent_FN(var Rec: Record "Sales Shipment Header"; RunTrigger: Boolean)
    var
        SalesShipmentHeaderExtended_LT: Record "Sales Shipment Header Extended";
    begin
        // beterna USC 26.04.2017 (#901) Delete Extended Sales Shipment Header
        if not Rec.IsTemporary() then
            SalesShipmentHeaderExtended_LT.DeleteSalesShipHeaderExtFromSalesShipHeader(Rec);
    end;
}

