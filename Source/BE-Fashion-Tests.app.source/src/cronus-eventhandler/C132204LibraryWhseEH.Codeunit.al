codeunit 92007 C_132204_LibraryWhse_EH
{
    var
        BETFNLibraryInventoryFN: Codeunit "BET FN Library - Inventory";

    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 132204, "OnAfterCreateLocationCodeAndName", '', false, false)]
    local procedure OnAfterCreateLocationCodeAndName_FN(var Location: Record Location)
    begin
        // Einstandspreispflicht Lagerort deaktivieren
        BETFNLibraryInventoryFN.DisableUnitCostRequired(Location);
    end;
}

