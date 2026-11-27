namespace BeTerna.Fashion.Commission;

using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Ledger;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission.Settlement;
using BeTerna.Fashion.Sales;

permissionsetextension 5595063 CommissionEdit extends "ACC - Edit"
{
    Permissions =
        tabledata DocumentCommissionLine = IMD,
        tabledata DocumentCommissionLnArch = imd,
        tabledata PostedDocCommissionLine = imd,
        tabledata CommissionEntry = imd,
        tabledata CommissionCalculationHeader = m,
        tabledata CommissionCalculationLine = m,
        codeunit CommReleasePurchDocSubscriber = X,
        codeunit CommDelInvSalesOrdSubscriber = X,
        codeunit CommDelInvSalesRetSubscriber = X,
        codeunit CommSalesShptLineSubscriber = X,
        codeunit CommPurchRcptLineSubscriber = X,
        codeunit CommSalesHeaderSubscriber = X,
        codeunit CommSalesLineSubscriber = X,
        codeunit CommPurchHeaderSubscriber = X,
        codeunit CommPurchLineSubscriber = X,
        codeunit CommSalesHeaderArchSubscriber = X,
        codeunit CommSalesLineArchSubscriber = X,
        codeunit CommPurchHeaderArchSubscriber = X,
        codeunit CommPurchLineArchSubscriber = X,
        codeunit CommPrepaymentSubscriber = X,
        codeunit CommSalesRetOrdSubpSubscriber = X,
        codeunit CommSalesPostSubscriber = X,
        codeunit CommPurchPostSubscriber = X,
        codeunit CommReleaseSalesDocSubscriber = X,
        codeunit CommArchiveMgtSubscriber = X,
        codeunit CommCopyDocumentSubscriber = X,
        codeunit CommReturnRcptLineSubscriber = X,
        codeunit CommSalesHeaderFunctions = X,
        codeunit DocCommissionLineBuffer = X,
        codeunit PurchCommLineMgrDefault = X,
        codeunit PurchCommEntryPosterDef = X,
        codeunit SalesCommLineMgrDefault = X,
        codeunit SalesCommEntryPosterDef = X,
        codeunit CommissionLineMgrResolver = X,
        codeunit CommEntryPosterResolver = X,
        codeunit CommDocumentResetSubscriber = X,
        codeunit CommSalesInvLineSubscriber = X,
        codeunit CommSalesCrMemoLineSubscriber = X,
        codeunit CommDistributionSubscriber = X,
        codeunit CommLegacyEventProvider = X;
}