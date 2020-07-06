codeunit 5407745 T_6660_ReturnReceiptHeader_EH
{
    // beterna CLI 15.05.19 Objekt angelegt, #1309 Datensätze in Return Rcpt. Header Extended-Tabelle mit anlegen und löschen


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Receipt Header", 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsertEvent_FN(var Rec: Record "Return Receipt Header"; RunTrigger: Boolean)
    begin
        // beterna CLI 30.04.20
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Receipt Header", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertEvent_FN(var Rec: Record "Return Receipt Header"; RunTrigger: Boolean)
    var
        ReturnReceiptHeaderExtended_LT: Record "Return Receipt Header Extended";
    begin
        // beterna CLI 15.05.19
        if not Rec.IsTemporary() then
            ReturnReceiptHeaderExtended_LT.InsertReturnReceiptHeaderExtFromReturnReceiptHeader(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Receipt Header", 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModifyEvent_FN(var Rec: Record "Return Receipt Header"; RunTrigger: Boolean)
    begin
        // beterna CLI 30.04.20
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Receipt Header", 'OnAfterModifyEvent', '', false, false)]
    local procedure OnAfterModifyEvent_FN(var Rec: Record "Return Receipt Header"; RunTrigger: Boolean)
    begin
        // beterna CLI 30.04.20
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Receipt Header", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDeleteEvent_FN(var Rec: Record "Return Receipt Header"; RunTrigger: Boolean)
    begin
        // beterna CLI 30.04.20
    end;

    [EventSubscriber(ObjectType::Table, Database::"Return Receipt Header", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDeleteEvent_FN(var Rec: Record "Return Receipt Header"; RunTrigger: Boolean)
    var
        ReturnReceiptHeaderExtended_LT: Record "Return Receipt Header Extended";
    begin
        // beterna CLI 15.05.19
        if not Rec.IsTemporary() then
            ReturnReceiptHeaderExtended_LT.InsertReturnReceiptHeaderExtFromReturnReceiptHeader(Rec);
    end;
}

