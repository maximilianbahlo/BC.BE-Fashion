namespace BeTerna.Fashion.Foundation;

using BeTerna.Fashion.EDI;
using BeTerna.Fashion.Purchase;
using BeTerna.Fashion.Sales;
using System.Security.AccessControl;

permissionset 5138671 "FN Bookkeeper, View"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Bookkeeper, View', MaxLength = 30;
    IncludedPermissionSets =
        "ACC - View",
        "Gen-EDI - View",
        "Gen-Sales - View",
        "Gen-Purch - View",
        "MDA-Sales - View",
        "MDA-Purch - View",
        "D365 READ";
}