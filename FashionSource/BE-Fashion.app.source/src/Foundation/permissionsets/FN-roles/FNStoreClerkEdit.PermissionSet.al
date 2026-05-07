namespace BeTerna.Fashion.Foundation;
using BeTerna.Fashion.Inventory;
using BeTerna.Fashion.Retail;
using System.Security.AccessControl;

permissionset 5138645 "FN Store Clerk, Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Store Clerk, Edit', MaxLength = 30;
    IncludedPermissionSets =
        "FN Store Clerk, View",
        "IRE - Edit",
        "PBP - Edit",
        "REP - Edit",
        "StoreMgr - Edit",
        "PRN - Edit",
        "ICO - Edit",
        "InvPost - Edit",
        "InvStat - Edit",
        "D365 INV DOC, CREATE",
        "D365 INV DOC, POST";
}