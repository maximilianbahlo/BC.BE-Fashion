namespace BeTerna.Fashion.Commission;

using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Sales;

permissionset 5595063 CommissionRates
{
    Access = Public;
    Assignable = true;
    Caption = 'Commission Rate Maintenance', MaxLength = 30;
    IncludedPermissionSets = "ACC - View";
    Permissions =
        tabledata Commission = IMD,
        tabledata CommissionLine = IMD;
}