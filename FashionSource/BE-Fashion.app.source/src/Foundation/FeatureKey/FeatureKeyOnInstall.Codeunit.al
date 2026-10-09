namespace BeTerna.Fashion.Foundation.FeatureKey;
using BEterna.Core.FeatureKey;

codeunit 5407606 "Feature Key OnInstall"
{
    Access = Internal;
    Subtype = Install;

    trigger OnInstallAppPerDatabase()
    var
        FeatureKeyFacade: Codeunit "Feature Key Facade";
    begin
        FeatureKeyFacade.RegisterFeatureKeys();
        FeatureKeyFacade.EnableFeatureSilently(Enum::"Feature Key"::"BET FN Purchasing Blocked", false);
        FeatureKeyFacade.EnableFeatureSilently(Enum::"Feature Key"::"BET FN EDI ItemConversion FieldLength", false);
    end;
}