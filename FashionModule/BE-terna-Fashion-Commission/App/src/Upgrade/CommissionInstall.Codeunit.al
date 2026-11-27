namespace BeTerna.Fashion.Commission.Upgrade;

using BeTerna.Fashion.Commission;

/// <summary>
/// [commission]
/// Runs the install steps of the commission app, including the copy of the legacy BE-terna Fashion commission data.
/// </summary>
codeunit 5595069 CommissionInstall
{
    Access = Internal;
    Subtype = Install;

    trigger OnInstallAppPerCompany()
    var
        CommissionLineMgrUpgrade: Codeunit CommissionLineMgrUpgrade;
    begin
        CommissionLineMgrUpgrade.RunPerCompany();
    end;
}
