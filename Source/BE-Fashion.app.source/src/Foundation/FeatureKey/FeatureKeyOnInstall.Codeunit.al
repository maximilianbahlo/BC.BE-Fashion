namespace BeTerna.Fashion.Foundation.FeatureKey;
using BEterna.Core.FeatureKey;

codeunit 5407606 "Feature Key OnInstall"
{
    Access = Internal;
    Subtype = Install;

    Permissions = tableData "Feature Key" = rimd;

    trigger OnInstallAppPerDatabase()
    var
        FeatureKeyFacade: Codeunit "Feature Key Facade";
    begin
        FeatureKeyFacade.RegisterFeatureKeys();
    end;
}