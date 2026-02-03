namespace BeTerna.Fashion.Foundation.FeatureKey;

using BEterna.Core.FeatureKey;

codeunit 5407605 "Feature Key OnUpgrade"
{
    Access = Internal;
    Subtype = Upgrade;

    Permissions = tableData BEterna.Core.FeatureKey."Feature Key" = rimd,
        tabledata "Feature Data Update Status" = rimd;

    trigger OnValidateUpgradePerDatabase()
    var
        FeatureKeyFacade: Codeunit "Feature Key Facade";
    begin
        FeatureKeyFacade.RegisterFeatureKeys();
    end;
}