codeunit 92007 C_132204_LibraryWhse_EH
{
    // beterna SKe 17.06.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 132204, 'OnAfterCreateLocationCodeAndName', '', false, false)]
    local procedure OnAfterCreateLocationCodeAndName_FN(var Location: Record Location)
    var
        LibraryInventoryFN_LC: Codeunit "Library - Inventory FN";
    begin
        // beterna SKe 17.06.2019
        // Einstandspreispflicht Lagerort deaktivieren
        LibraryInventoryFN_LC.DisableUnitCostRequired(Location);
    end;
}

