codeunit 5407745 T_5232551_ReturnRcptHeadExt_EH
{
    // beterna CLI 15.05.19 Objekt angelegt, #1309 Datensätze in Return Rcpt. Header Extended-Tabelle mit anlegen und löschen


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 6660, 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertEvent_FN(var Rec: Record "Return Receipt Header"; RunTrigger: Boolean)
    var
        ReturnReceiptHeaderExtended_LT: Record "Return Receipt Header Extended";
    begin
        // beterna CLI 15.05.19
        if not Rec.IsTemporary() then
            ReturnReceiptHeaderExtended_LT.InsertReturnReceiptHeaderExtFromReturnReceiptHeader(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 6660, 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDeleteEvent_FN(var Rec: Record "Return Receipt Header"; RunTrigger: Boolean)
    var
        ReturnReceiptHeaderExtended_LT: Record "Return Receipt Header Extended";
    begin
        // beterna CLI 15.05.19
        if not Rec.IsTemporary() then
            ReturnReceiptHeaderExtended_LT.InsertReturnReceiptHeaderExtFromReturnReceiptHeader(Rec);
    end;
}

