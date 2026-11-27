namespace BeTerna.Fashion.Commission;

using BeTerna.Fashion.Commission.Ledger;
using BeTerna.Fashion.Commission.Reporting;
using BeTerna.Fashion.Commission.Settlement;
using BeTerna.Fashion.Sales;

permissionset 5595064 CommissionSettlement
{
    Access = Public;
    Assignable = true;
    Caption = 'Commission Settlement', MaxLength = 30;
    IncludedPermissionSets = "ACC - Edit";
    Permissions =
        tabledata CommissionCalculationHeader = IMD,
        tabledata CommissionCalculationLine = IMD,
        report CreateCommissionCalculation = X,
        codeunit CommissionSettlementMgt = X,
        codeunit CommissionEmailMgt = X,
        codeunit CommissionReportSelection = X,
        codeunit SalesCommDocumentMgrDef = X,
        codeunit PurchCommDocumentMgrDef = X,
        codeunit PersonalCommDocumentMgrDef = X,
        codeunit CommDocumentMgrResolver = X;
}