codeunit 5407746 T_5232550_ReturnShptHeadExt_EH
{
    // beterna CLI 15.05.19 Objekt angelegt, #1309 Datensätze in Return Shpt. Header Extended-Tabelle mit anlegen und löschen


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 6650, 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertEvent_FN(var Rec: Record "Return Shipment Header"; RunTrigger: Boolean)
    var
        ReturnShptHeaderExtended_LT: Record "Return Shpt. Header Extended";
    begin
        // beterna CLI 15.05.19
        if not Rec.IsTemporary() then
            ReturnShptHeaderExtended_LT.InsertReturnShptHeaderExtFromReturnShptHeader(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 6650, 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDeleteEvent_FN(var Rec: Record "Return Shipment Header"; RunTrigger: Boolean)
    var
        ReturnShptHeaderExtended_LT: Record "Return Shpt. Header Extended";
    begin
        // beterna CLI 15.05.19
        if not Rec.IsTemporary() then
            ReturnShptHeaderExtended_LT.DeleteReturnShptHeaderExtFromReturnShptHeader(Rec);
    end;
}

