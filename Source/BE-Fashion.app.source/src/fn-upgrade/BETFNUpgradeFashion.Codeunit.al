/// <summary>
/// [fn-upgrade]
/// Modules: 
/// </summary>
codeunit 5407699 "BET FN Upgrade Fashion"
{
    // beterna CLI 15.07.18 Objekt angelegt

    SingleInstance = true;
    Subtype = Upgrade;

    trigger OnRun()
    begin
    end;

    // beterna KWE 21.10.19 - Attribute does not work for extensions
    //[TableSyncSetup()]
    // procedure GetTableSyncSetup(var TableSynchSetup: Record "Table Synch. Setup")
    // var
    //     DataUpgradeMgt: Codeunit "Data Upgrade Mgt.";
    // begin

    //     // Felder in Tabelle 5401 Item Variant löschen
    //     // Loesche auch die Daten
    //     DataUpgradeMgt.SetTableSyncSetup(5401, 0, TableSynchSetup.Mode::Force);

    //     // Datensätze in Tabelle 5401 Item Variant verschieben
    //     // DataUpgradeMgt.SetTableSyncSetup(5401,50080,TableSynchSetup.Mode::Move);
    // end;
}

