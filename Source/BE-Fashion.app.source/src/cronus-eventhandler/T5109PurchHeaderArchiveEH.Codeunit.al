/// <summary>
/// Codeunit contains event subscribers for table 5109 "Purchase Header Archive".
/// </summary>
codeunit 5407820 T_5109_PurchHeaderArchive_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Purchase Header Archive", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertEvent_FN(var Rec: Record "Purchase Header Archive"; RunTrigger: Boolean)
    var
        PurchHeaderArchiveExtended_LT: Record "Purch. Header Archive Extended";
    begin
        // beterna USC 04.05.2017 #901 Insert Extended Purchase Header Archive
        if not Rec.IsTemporary() then
            PurchHeaderArchiveExtended_LT.InsertPurchHeaderArchExtFromPurchHeaderArch(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header Archive", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDeleteEvent_FN(var Rec: Record "Purchase Header Archive"; RunTrigger: Boolean)
    var
        PurchHeaderArchiveExtended_LT: Record "Purch. Header Archive Extended";
    begin
        // beterna USC 04.05.2017 Delete Extended Purchase Header Archive
        if not Rec.IsTemporary() then
            PurchHeaderArchiveExtended_LT.DeletePurchHeaderArchExtFromPurchHeaderArch(Rec);
    end;
}

