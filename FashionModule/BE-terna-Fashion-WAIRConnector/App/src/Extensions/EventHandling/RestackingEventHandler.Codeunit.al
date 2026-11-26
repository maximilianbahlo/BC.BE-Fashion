namespace BeTerna.Fashion.WAIRConnector;
/// <summary>
/// Restacking EventHandler codeunit to handle events related to restacking operations that are relevant for WAIR synchronization.
/// </summary>
codeunit 5241096 "Restacking Event Handler"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Restacking Mgt.", OnBeforeConfirmReleaseForScan, '', false, false)]
    local procedure BETFNRestackingMgt_OnBeforeConfirmReleaseForScan(var RestackingHeader_PT: Record "BET FN Restacking Header"; var SkipConfirmation: Boolean)
    begin
        if RestackingHeader_PT."BET F2W Created from WAIR" then
            SkipConfirmation := true;
    end;
}