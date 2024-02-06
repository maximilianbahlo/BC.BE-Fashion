codeunit 92070 "BET FN Library - Whse Shipment"
{

    EventSubscriberInstance = Manual;

    var
        BETFNLibraryWhseShipment: Codeunit "BET FN Library - Whse Shipment";

    procedure DisableCronusWarehouseShipmentPosting()
    begin
        // turn off codeunit 5763
        UnbindSubscription(BETFNLibraryWhseShipment);
    end;

    procedure EnableCronusWarehouseShipmentPosting()
    begin
        // turn on codeunit 5763
        UnbindSubscription(BETFNLibraryWhseShipment);
        BindSubscription(BETFNLibraryWhseShipment);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Feature Key Mgt", 'OnIsCronusWhseShipmentPostingEnabled', '', false, false)]
    local procedure CronusWarehouseShipmentPostingEnabledHandler(var Result: Boolean);
    begin
        Result := true;
    end;

}
