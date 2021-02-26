/// <summary>
/// Codeunit contains event subscribers for table 5079216 "Colours Assigned".
/// Modules: [be-commerce]
/// </summary>
codeunit 5407828 "BET FN T5079216ColoursAssgdEH"
{
    [EventSubscriber(ObjectType::Table, Database::"BET FN Colours Assigned", 'OnAfterModifyEvent', '', false, false)]
    local procedure OnAfterModifyEvent_FN(var Rec: Record "BET FN Colours Assigned"; var xRec: Record "BET FN Colours Assigned"; RunTrigger: Boolean)
    var
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        if not rec.IsTemporary() then
            // [be-commerce] Ping update to webshop.
            WebshopMgt_LC.CallUpdateItemFromColour(Rec, xRec, '');
    end;
}

