codeunit 92004 C_132204_LibraryWarehouse_EH
{
    // beterna SKe 29.05.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 132204, 'OnAfterCreateLocationWMS', '', false, false)]
    local procedure OnAfterCreateLocationWMS(var Location: Record Location; BinMandatory: Boolean; RequirePutAway: Boolean; RequirePick: Boolean; RequireReceive: Boolean; RequireShipment: Boolean)
    var
        FashionSetupMgt_LC: Codeunit "Fashion Setup Mgt.";
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
    begin
        // beterna SKe 29.05.2019
        // Buchung ohne Einstandspreis erlauben
        InitializeBeFashion_LC.SetNoUnitCostAllowedOnLocation(Location);
    end;
}

