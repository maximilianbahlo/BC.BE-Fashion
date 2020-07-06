codeunit 5407828 T_5079216_ColoursAssigned_EH
{
    // beterna OST 12.01.18 Objekt angelegt
    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Colours Assigned", 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsertEvent_FN(var Rec: Record "Colours Assigned"; RunTrigger: Boolean)
    begin
        // beterna CLI 06.03.20
    end;

    [EventSubscriber(ObjectType::Table, Database::"Colours Assigned", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertEvent_FN(var Rec: Record "Colours Assigned"; RunTrigger: Boolean)
    begin
        // beterna CLI 06.03.20
    end;

    [EventSubscriber(ObjectType::Table, Database::"Colours Assigned", 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModifyEvent_FN(var Rec: Record "Colours Assigned"; var xRec: Record "Colours Assigned"; RunTrigger: Boolean)
    begin
        // beterna CLI 06.03.20
    end;

    [EventSubscriber(ObjectType::Table, Database::"Colours Assigned", 'OnAfterModifyEvent', '', false, false)]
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

    [EventSubscriber(ObjectType::Table, Database::"Colours Assigned", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDeleteEvent_FN(var Rec: Record "Colours Assigned"; RunTrigger: Boolean)
    begin
        // beterna CLI 06.03.20
    end;

    [EventSubscriber(ObjectType::Table, Database::"Colours Assigned", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDeleteEvent_FN(var Rec: Record "Colours Assigned"; RunTrigger: Boolean)
    begin
        // beterna CLI 06.03.20
    end;

}

