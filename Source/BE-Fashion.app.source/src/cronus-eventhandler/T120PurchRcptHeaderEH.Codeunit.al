codeunit 5407817 T_120_PurchRcptHeader_EH
{
    // beterna USC 04.05.2017 Objekt angelegt
    // beterna USC 04.05.2017 Datensätze in Purch. Rcpt. Header Extended-Tabelle mit anlegen und löschen (#901)


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Header", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertEvent_FN(var Rec: Record "Purch. Rcpt. Header"; RunTrigger: Boolean)
    var
        PurchRcptHeaderExtended_LT: Record "Purch. Rcpt. Header Extended";
    begin
        // beterna USC 04.05.2017 #901 Insert Extended Purch Rcpt Header
        if not Rec.IsTemporary() then
            PurchRcptHeaderExtended_LT.InsertPurchRcptHeaderExtFromPurchRcptHeader(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Header", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDeleteEvent_FN(var Rec: Record "Purch. Rcpt. Header"; RunTrigger: Boolean)
    var
        PurchRcptHeaderExtended_LT: Record "Purch. Rcpt. Header Extended";
    begin
        // beterna USC 04.05.2017 #901 Insert Extended Purch Rcpt Header
        if not Rec.IsTemporary() then
            PurchRcptHeaderExtended_LT.DeletePurchRcptHeaderExtFromPurchRcptHeader(Rec);
    end;
}

