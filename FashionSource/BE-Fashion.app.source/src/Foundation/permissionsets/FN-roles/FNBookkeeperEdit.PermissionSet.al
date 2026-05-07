namespace BeTerna.Fashion.Foundation;

using BeTerna.Fashion.Purchase;
using BeTerna.Fashion.Sales;
using System.Security.AccessControl;

permissionset 5138672 "FN Bookkeeper, Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Bookkeeper, Edit', MaxLength = 30;
    IncludedPermissionSets =
        "FN Bookkeeper, View",
        "ACC - Edit",
        "Gen-Sales - Edit",
        "Gen-Purch - Edit",
        "MDA-Sales - Edit",
        "MDA-Purch - Edit",
        "D365 ACC. PAYABLE",
        "D365 ACC. RECEIVABLE",
        "D365 ACCOUNTANTS",
        "D365 CUSTOMER, EDIT",
        "D365 FINANCE",
        "D365 VENDOR, EDIT",
        "General Ledger Accounts - Edit";
}