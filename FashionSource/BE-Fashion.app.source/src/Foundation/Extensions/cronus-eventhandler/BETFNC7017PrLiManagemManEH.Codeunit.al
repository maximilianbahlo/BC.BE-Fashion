/// <summary>
/// Codeunit BET FN C7017PrLiManagemManEH (ID 5079323).
/// </summary>
codeunit 5079323 "BET FN C7017PrLiManagemManEH"
{
    Access = Public;
    EventSubscriberInstance = Manual;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Price List Management", OnActivateDraftLinesOnAfterPriceListLineModifyAll, '', true, true)]
    local procedure OnActivateDraftLinesOnAfterPriceListLineModifyAll(var PriceListHeader: Record "Price List Header"; var SkipMessage: Boolean)
    begin
        SkipMessage := true;    // deactivate message after activating price lines
    end;
}