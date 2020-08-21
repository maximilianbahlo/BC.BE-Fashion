/// <summary>
/// Codeunit contains event subscribers for table 120 "Purch. Rcpt. Header".
/// </summary>
codeunit 5407817 T_120_PurchRcptHeader_EH
{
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

