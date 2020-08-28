/// <summary>
/// Codeunit contains event subscribers for table 5079216 "Colours Assigned".
/// Modules: [be-commerce]
/// </summary>
codeunit 5407828 T_5079216_ColoursAssigned_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Colours Assigned", 'OnAfterModifyEvent', '', false, false)]
    local procedure OnAfterModifyEvent_FN(var Rec: Record "Colours Assigned"; var xRec: Record "Colours Assigned"; RunTrigger: Boolean)
    var
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
    begin
        if not rec.IsTemporary then
            // [be-commerce] Ping update to webshop.
            WebshopMgt_LC.CallUpdateItemFromColour(Rec, xRec, '');
    end;
}

