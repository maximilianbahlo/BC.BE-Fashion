namespace BeTerna.Fashion.Commission.Upgrade;

/// <summary>
/// [commission]
/// Runs the upgrade steps of the commission app, including the copy of the legacy BE-terna Fashion commission data.
/// </summary>
codeunit 5595070 CommissionUpgrade
{
    Access = Internal;
    Subtype = Upgrade;

    trigger OnUpgradePerCompany()
    var
        CommissionLineMgrUpgrade: Codeunit CommissionLineMgrUpgrade;
    begin
        CommissionLineMgrUpgrade.RunPerCompany();
    end;
}
