namespace BeTerna.Fashion.Demo.Tool;

codeunit 5240913 "On Install"
{
    Subtype = Install;
    Access = Internal;

    Permissions =
        tabledata "Fashion Demo Data Setup" = RIMD,
        tabledata "BET FN Fashion Setup" = R;

    trigger OnInstallAppPerCompany()
    var
        DefaultSetupCreation: Codeunit "Default Setup Creation";
    begin
        DefaultSetupCreation.CreateDefaultDemoDataSetup();
    end;
}