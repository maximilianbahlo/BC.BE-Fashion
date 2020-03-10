codeunit 5407829 T5232722_FashionDocument_EH
{
    // beterna OST 12.01.18 Objekt angelegt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 5232722, 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertEvent_FN(var Rec: Record "Fashion Document"; RunTrigger: Boolean)
    var
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
    begin
        // beterna OST 12.01.18
        if RunTrigger then
            WebshopMgt_LC.CallUpdateItemFromFashionDocument(Rec, Rec, '');
    end;

    [EventSubscriber(ObjectType::Table, 5232722, 'OnAfterModifyEvent', '', false, false)]
    local procedure OnAfterModifyEvent_FN(var Rec: Record "Fashion Document"; var xRec: Record "Fashion Document"; RunTrigger: Boolean)
    var
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
    begin
        // beterna OST 12.01.18
        if RunTrigger then
            WebshopMgt_LC.CallUpdateItemFromFashionDocument(Rec, xRec, '');
    end;

    [EventSubscriber(ObjectType::Table, 5232722, 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDeleteEvent_FN(var Rec: Record "Fashion Document"; RunTrigger: Boolean)
    var
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
    begin
        // beterna OST 12.01.18
        if RunTrigger and not Rec.IsTemporary() then
            WebshopMgt_LC.CallUpdateItemFromFashionDocument(Rec, Rec, '');
    end;
}

