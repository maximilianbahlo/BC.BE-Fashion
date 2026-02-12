namespace BeTerna.Fashion.Demo.Tool;

codeunit 5240913 "On Install"
{
    Subtype = Install;
    Access = Internal;
    InherentPermissions = X;
    InherentEntitlements = X;

    trigger OnInstallAppPerCompany()
    var
        DefaultSetupCreation: Codeunit "Default Setup Creation";
    begin
        DefaultSetupCreation.CreateDefaultDemoDataSetup();
    end;
}