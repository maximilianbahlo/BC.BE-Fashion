/// <summary>
/// Codeunit contains event subscribers for table 14 "Location".
/// Modules: [replenishment]
/// </summary>
codeunit 5407827 "BET FN T14LocationEH"
{
    Access = Public;

    // SKe 31.08.2021 - #15537 added RunTrigger and IsTemporary to OnDelete-subscribers.
    [EventSubscriber(ObjectType::Table, Database::Location, OnAfterDeleteEvent, '', false, false)]
    local procedure Location_OnAfterDeleteEvent(var Rec: Record Location; RunTrigger: Boolean)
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

    [EventSubscriber(ObjectType::Table, Database::Location, OnAfterValidateEvent, "Require Receive", false, false)]
    local procedure Location_OnAfterValidateEvent_RequireReceive(var Rec: Record Location)
    var
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
    begin
        // [ic-drop-shipping]
        BETFNICDropShippingMgt.CheckWarehouseSetupForLocation(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Location, OnAfterValidateEvent, "Require Shipment", false, false)]
    local procedure Location_OnAfterValidateEvent_RequireShipment(var Rec: Record Location)
    var
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
    begin
        // [ic-drop-shipping]
        BETFNICDropShippingMgt.CheckWarehouseSetupForLocation(Rec);
    end;
}

