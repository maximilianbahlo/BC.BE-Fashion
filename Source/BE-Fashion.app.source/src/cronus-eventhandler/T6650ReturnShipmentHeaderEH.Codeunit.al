/// <summary>
/// Codeunit contains event subscribers for table 6650 "Return Shipment Header".
/// </summary>
codeunit 5407746 T_6650_ReturnShipmentHeader_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Return Shipment Header", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertEvent_FN(var Rec: Record "Return Shipment Header"; RunTrigger: Boolean)
    var
        ReturnShptHeaderExtended_LT: Record "Return Shpt. Header Extended";
    begin
        // beterna CLI 15.05.19
        if not Rec.IsTemporary() then
            ReturnShptHeaderExtended_LT.InsertReturnShptHeaderExtFromReturnShptHeader(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Shipment Header", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDeleteEvent_FN(var Rec: Record "Return Shipment Header"; RunTrigger: Boolean)
    var
        ReturnShptHeaderExtended_LT: Record "Return Shpt. Header Extended";
    begin
        // beterna CLI 15.05.19
        if not Rec.IsTemporary() then
            ReturnShptHeaderExtended_LT.DeleteReturnShptHeaderExtFromReturnShptHeader(Rec);
    end;
}

