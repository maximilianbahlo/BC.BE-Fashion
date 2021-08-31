/// <summary>
/// Codeunit contains event subscribers for table 14 "Location".
/// Modules: [replenishment] [be-commerce]
/// </summary>
codeunit 5407827 "BET FN T14LocationEH"
{

    // SKe 31.08.2021 - #15537 added RunTrigger and IsTemporary to OnDelete-subscribers.


    [EventSubscriber(ObjectType::Table, Database::Location, 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModifyEvent_FN(var Rec: Record Location; var xRec: Record Location; RunTrigger: Boolean)
    var
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        // [be-commerce] Ping changes to webshop.
        If RunTrigger and (not Rec.IsTemporary) then
            WebshopMgt_LC.CallUpdateLocationFromLocation(Rec, xRec, '');
    end;

    [EventSubscriber(ObjectType::Table, Database::Location, 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDelete(var Rec: Record Location; RunTrigger: Boolean)
    var
        ReplenishmentMgt_LC: Codeunit "BET FN Replenishment Mgt";
    begin
        if RunTrigger and not Rec.IsTemporary() then begin
            // [replenishment] Delete NOS correction factors.
            ReplenishmentMgt_LC.DeleteNOSCorrectionFactors(Rec);

            // [replenishment] Delete replenishment locations.
            ReplenishmentMgt_LC.DeleteReplenishmentLocations(Rec);
        end;
    end;
}

