namespace BeTerna.Fashion.Inventory.ItemCorrection;

using BeTerna.Core.FeatureKey;

codeunit 5594266 "Item Corr. Feature OnUpgrade"
{
    Access = Internal;
    Subtype = Upgrade;

    trigger OnUpgradePerCompany()
    var
        FeatureKeyFacade: Codeunit "Feature Key Facade";
        ItemCorrFeatureOnInstall: Codeunit "Item Corr. Feature OnInstall";
    begin
        FeatureKeyFacade.RegisterFeatureKeys();
        ItemCorrFeatureOnInstall.EnsureRetentionPolicyRegistration();
    end;
}

