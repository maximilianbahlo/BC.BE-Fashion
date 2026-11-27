namespace BeTerna.Fashion.Commission.Setup;

using Microsoft.Foundation.NoSeries;

codeunit 5595062 CommSetupWizardSubscriber
{
    Access = Public;
    Permissions = tabledata CommissionSetup = rmi;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Fashion Setup Wizard", OnCreateCommissionDefaultNumberSeries, '', false, false)]
    local procedure "BET FN Fashion Setup Wizard_OnCreateCommissionDefaultNumberSeries"(var NoSeries: Record "No. Series")
    var
        CommissionSetup: Record CommissionSetup;
        FashionSetupWizard: Codeunit "BET FN Fashion Setup Wizard";
    begin
        if not CommissionSetup.Get() then begin
            CommissionSetup.Init();
            CommissionSetup.Insert(false);
        end;

        Clear(NoSeries);
        FashionSetupWizard.CreateNoSeriesCode(NoSeries, 'PROV', 'Provision', true, false, 'P000001', '');
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
        CommissionSetup."Commission Nos." := NoSeries.Code;
#pragma warning restore PC0037

        Clear(NoSeries);
        FashionSetupWizard.CreateNoSeriesCode(NoSeries, 'PROVABR', 'Provisionsabrechnung', true, false, 'PA000001', '');
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
        CommissionSetup."Account Document Nos." := NoSeries.Code;
#pragma warning restore PC0037

        CommissionSetup.Modify(false);
    end;
}