namespace BeTerna.Fashion.Foundation;
using BeTerna.Fashion.Inventory;
using BeTerna.Fashion.Retail;

permissionset 5138644 "FN Store Clerk, View"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Store Clerk, View', MaxLength = 30;
    IncludedPermissionSets =
        "FN Base",
        "FN Core - View",
        "MDA-Item - View",
        "MDA-Inv - View",
        "Gen-Retail - View",
        "IRE - View",
        "PBI - View",
        "PBP - View",
        "REI - View",
        "REP - View",
        "StoreMgr - View",
        "PRM - View",
        "PRN - View",
        "INV - View",
        "ICO - View",
        "InvPost - View",
        "InvStat - View";
}