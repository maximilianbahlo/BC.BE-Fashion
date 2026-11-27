namespace BeTerna.Fashion.Commission;

using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Ledger;
using BeTerna.Fashion.Commission.RateCalculation;
using BeTerna.Fashion.Commission.Reporting;
using BeTerna.Fashion.Commission.Settlement;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Sales;

permissionsetextension 5595062 CommissionView extends "ACC - View"
{
    Permissions =
        table Commission = X,
        tabledata Commission = R,
        table CommissionLine = X,
        tabledata CommissionLine = R,
        table CommissionSetup = X,
        tabledata CommissionSetup = R,
        table DocumentCommissionLine = X,
        tabledata DocumentCommissionLine = R,
        table DocumentCommissionLnArch = X,
        tabledata DocumentCommissionLnArch = R,
        table PostedDocCommissionLine = X,
        tabledata PostedDocCommissionLine = R,
        table CommissionEntry = X,
        tabledata CommissionEntry = R,
        table CommissionCalculationHeader = X,
        tabledata CommissionCalculationHeader = R,
        table CommissionCalculationLine = X,
        tabledata CommissionCalculationLine = R,
        page CommissionList = X,
        page CommissionLines = X,
        page CommissionSetup = X,
        page DocumentCommissionLines = X,
        page DocCommissionLinesArchive = X,
        page PostedDocCommissionLines = X,
        page CommissionEntries = X,
        page CommissionCalculation = X,
        page CommissionCalculationLines = X,
        page CommissionCalculationList = X,
        page CommissionCalculationSubpage = X,
        report CommissionListSalesperson = X,
        report CommissionCalculationAgent = X,
        codeunit CommissionCalculatorDefault = X,
        codeunit CommissionDocumentDate = X,
        codeunit CommissionOrderDate = X,
        codeunit CommissionShipmentDate = X,
        codeunit CommissionCalculatorResolver = X,
        codeunit CommissionSetupCache = X,
        codeunit CommissionHelper = X,
        codeunit CommGuidedExperienceSubscriber = X,
        codeunit CommHelpersSetupSubscriber = X,
        codeunit CommSetupWizardSubscriber = X;
}