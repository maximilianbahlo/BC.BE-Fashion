/// <summary>
/// Codeunit contains event subscribers for table 5232722 "Fashion Document".
/// Modules: [be-commerce]
/// </summary>
codeunit 5407829 T_5232722_FashionDocument_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Fashion Document", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertEvent_FN(var Rec: Record "Fashion Document"; RunTrigger: Boolean)
    var
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
    begin
        // [be-commerce]
        if RunTrigger then
            WebshopMgt_LC.CallUpdateItemFromFashionDocument(Rec, Rec, '');
    end;

    [EventSubscriber(ObjectType::Table, Database::"Fashion Document", 'OnAfterModifyEvent', '', false, false)]
    local procedure OnAfterModifyEvent_FN(var Rec: Record "Fashion Document"; var xRec: Record "Fashion Document"; RunTrigger: Boolean)
    var
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
    begin
        // [be-commerce]
        if RunTrigger then
            WebshopMgt_LC.CallUpdateItemFromFashionDocument(Rec, xRec, '');
    end;

    [EventSubscriber(ObjectType::Table, Database::"Fashion Document", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDeleteEvent_FN(var Rec: Record "Fashion Document"; RunTrigger: Boolean)
    var
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
    begin
        // [be-commerce]
        if RunTrigger and not Rec.IsTemporary() then
            WebshopMgt_LC.CallUpdateItemFromFashionDocument(Rec, Rec, '');
    end;
}

