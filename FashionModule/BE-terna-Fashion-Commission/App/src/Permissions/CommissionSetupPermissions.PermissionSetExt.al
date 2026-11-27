namespace BeTerna.Fashion.Commission;

using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Sales;

permissionsetextension 5595064 CommissionSetupPermissions extends "ACC - Setup"
{
    Permissions =
        table CommissionSetup = X,
        tabledata CommissionSetup = RIMD,
        page CommissionSetup = X,
        codeunit CommissionSetupCache = X,
        codeunit CommGuidedExperienceSubscriber = X,
        codeunit CommHelpersSetupSubscriber = X,
        codeunit CommSetupWizardSubscriber = X;
}