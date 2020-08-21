/// <summary>
/// Codeunit contains event subscribers for table 5079216 "Colours Assigned".
/// </summary>
codeunit 5407828 T_5079216_ColoursAssigned_EH
{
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
            ColoursAssignedFunctions.WebshopCallUpdateItemFromColour_FN(Rec, xRec);
        // ...beterna CLI 06.03.20
    end;
}

