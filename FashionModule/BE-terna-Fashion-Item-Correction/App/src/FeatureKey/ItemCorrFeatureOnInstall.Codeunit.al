namespace BeTerna.Fashion.Inventory.ItemCorrection;

using BeTerna.Core.FeatureKey;
using System.DataAdministration;

codeunit 5594265 "Item Corr. Feature OnInstall"
{
    Access = Internal;
    Subtype = Install;
    
    trigger OnInstallAppPerCompany()
    begin
        EnsureRetentionPolicyRegistration();
    end;

    trigger OnInstallAppPerDatabase()
    var
        FeatureKeyFacade: Codeunit "Feature Key Facade";
    begin
        FeatureKeyFacade.RegisterFeatureKeys();
    end;

    procedure EnsureRetentionPolicyRegistration()
    var
        ItemCorrectionEntry: Record "Item Correction Entry";
        RetenPolAllowedTables: Codeunit "Reten. Pol. Allowed Tables";
        RecRef: RecordRef;
        RetentionPeriod: Enum "Retention Period Enum";
        TableFilters: JsonArray;
        Enabled: Boolean;
        Mandatory: Boolean;
    begin
        if RetenPolAllowedTables.IsAllowedTable(Database::"Item Correction Entry") then
            exit;

        ItemCorrectionEntry.Reset();
        ItemCorrectionEntry.SetRange("Correction Done", true);
        RecRef.GetTable(ItemCorrectionEntry);

        Enabled := true;
        Mandatory := true;
        RetenPolAllowedTables.AddTableFilterToJsonArray(
            TableFilters,
            RetentionPeriod::"1 Year",
            ItemCorrectionEntry.FieldNo("Correction Done Date"),
            Enabled,
            Mandatory,
            RecRef);

        RetenPolAllowedTables.AddAllowedTable(
            Database::"Item Correction Entry",
            ItemCorrectionEntry.FieldNo("Correction Done Date"),
            TableFilters);
    end;
}

