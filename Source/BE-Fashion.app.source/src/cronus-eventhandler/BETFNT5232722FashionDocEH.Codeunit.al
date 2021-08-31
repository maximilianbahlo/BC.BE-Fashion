/// <summary>
/// Codeunit contains event subscribers for table 5232722 "Fashion Document".
/// Modules: [be-commerce]
/// </summary>
codeunit 5407829 "BET FN T5232722FashionDocEH"
{

    // SKe 31.08.2021 - #15537 added RunTrigger and IsTemporary to OnDelete-subscribers.

    [EventSubscriber(ObjectType::Table, Database::"BET FN Fashion Document", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertEvent_FN(var Rec: Record "BET FN Fashion Document"; RunTrigger: Boolean)
    var
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        // [be-commerce]
        if RunTrigger and not Rec.IsTemporary() then
            WebshopMgt_LC.CallUpdateItemFromFashionDocument(Rec, Rec, '');
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Fashion Document", 'OnAfterModifyEvent', '', false, false)]
    local procedure OnAfterModifyEvent_FN(var Rec: Record "BET FN Fashion Document"; var xRec: Record "BET FN Fashion Document"; RunTrigger: Boolean)
    var
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        // [be-commerce]
        if RunTrigger and not Rec.IsTemporary() then
            WebshopMgt_LC.CallUpdateItemFromFashionDocument(Rec, xRec, '');
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Fashion Document", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDeleteEvent_FN(var Rec: Record "BET FN Fashion Document"; RunTrigger: Boolean)
    var
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        if RunTrigger and (not Rec.IsTemporary) then begin
            // [be-commerce]
            WebshopMgt_LC.CallUpdateItemFromFashionDocument(Rec, Rec, '');
        end;
    end;
}

