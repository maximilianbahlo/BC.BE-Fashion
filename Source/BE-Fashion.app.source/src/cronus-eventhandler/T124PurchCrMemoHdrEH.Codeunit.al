codeunit 5407819 T_124_PurchCrMemoHdr_EH
{
    // beterna USC 04.05.2017 Objekt angelegt
    // beterna USC 04.05.2017 Datensätze in Purch. Cr. Memo Hdr. Extended-Tabelle mit anlegen und löschen (#901)


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Cr. Memo Hdr.", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertEvent_FN(var Rec: Record "Purch. Cr. Memo Hdr."; RunTrigger: Boolean)
    var
        PurchCrMemoHdrExtended_LT: Record "Purch. Cr. Memo Hdr. Extended";
    begin
        // beterna USC 04.05.2017 #901 Insert Extended Purch Cr. Memo Header
        if not Rec.IsTemporary() then
            PurchCrMemoHdrExtended_LT.InsertPurchCrMemoHeaderExtFromPurchCrMemoHeader(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Cr. Memo Hdr.", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDeleteEvent_FN(var Rec: Record "Purch. Cr. Memo Hdr."; RunTrigger: Boolean)
    var
        PurchCrMemoHdrExtended_LT: Record "Purch. Cr. Memo Hdr. Extended";
    begin
        // beterna USC 04.05.2017 #901 Insert Extended Purch Cr. Memo Header
        if not Rec.IsTemporary() then
            PurchCrMemoHdrExtended_LT.DeletePurchCrMemoHeaderExtFromPurchCrMemoHeader(Rec);
    end;
}

