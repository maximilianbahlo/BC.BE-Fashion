codeunit 5407746 T_6650_ReturnShipmentHeader_EH
{
    // beterna CLI 15.05.19 Objekt angelegt, #1309 Datensätze in Return Shpt. Header Extended-Tabelle mit anlegen und löschen


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Shipment Header", 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsertEvent_FN(var Rec: Record "Return Shipment Header"; RunTrigger: Boolean)
    begin
        // beterna CLI 30.04.20
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Shipment Header", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertEvent_FN(var Rec: Record "Return Shipment Header"; RunTrigger: Boolean)
    var
        ReturnShptHeaderExtended_LT: Record "Return Shpt. Header Extended";
    begin
        // beterna CLI 15.05.19
        if not Rec.IsTemporary() then
            ReturnShptHeaderExtended_LT.InsertReturnShptHeaderExtFromReturnShptHeader(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Shipment Header", 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModifyEvent_FN(var Rec: Record "Return Shipment Header"; RunTrigger: Boolean)
    begin
        // beterna CLI 30.04.20
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Shipment Header", 'OnAfterModifyEvent', '', false, false)]
    local procedure OnAfterModifyEvent_FN(var Rec: Record "Return Shipment Header"; RunTrigger: Boolean)
    begin
        // beterna CLI 30.04.20
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Shipment Header", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDeleteEvent_FN(var Rec: Record "Return Shipment Header"; RunTrigger: Boolean)
    begin
        // beterna CLI 30.04.20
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

