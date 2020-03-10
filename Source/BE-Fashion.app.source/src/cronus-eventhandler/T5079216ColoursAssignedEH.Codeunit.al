codeunit 5407828 T5079216_ColoursAssigned_EH
{
    // beterna OST 12.01.18 Objekt angelegt
    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 5079216, 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsertEvent_FN(var Rec: Record "Colours Assigned"; RunTrigger: Boolean)
    begin
        // beterna CLI 06.03.20
    end;

    [EventSubscriber(ObjectType::Table, 5079216, 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertEvent_FN(var Rec: Record "Colours Assigned"; RunTrigger: Boolean)
    begin
        // beterna CLI 06.03.20
    end;

    [EventSubscriber(ObjectType::Table, 5079216, 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModifyEvent_FN(var Rec: Record "Colours Assigned"; var xRec: Record "Colours Assigned"; RunTrigger: Boolean)
    begin
        // beterna CLI 06.03.20
    end;

    [EventSubscriber(ObjectType::Table, 5079216, 'OnAfterModifyEvent', '', false, false)]
    local procedure OnAfterModifyEvent_FN(var Rec: Record "Colours Assigned"; var xRec: Record "Colours Assigned"; RunTrigger: Boolean)
    var
        ColoursAssignedFunctions: Codeunit "Colours Assigned Functions";
    begin
        // beterna CLI 06.03.20...
        // // beterna OST 12.01.18
        // // Be-Commerce: ping to webshop
        // if RunTrigger then
        //     WebshopCallUpdateItemFromColour(Rec, xRec);
        if RunTrigger then
            ColoursAssignedFunctions.WebshopCallUpdateItemFromColour_FN(Rec,xRec);
        // ...beterna CLI 06.03.20
    end;

    [EventSubscriber(ObjectType::Table, 5079216, 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDeleteEvent_FN(var Rec: Record "Colours Assigned"; RunTrigger: Boolean)
    begin
        // beterna CLI 06.03.20
    end;

    [EventSubscriber(ObjectType::Table, 5079216, 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDeleteEvent_FN(var Rec: Record "Colours Assigned"; RunTrigger: Boolean)
    begin
        // beterna CLI 06.03.20
    end;

}

