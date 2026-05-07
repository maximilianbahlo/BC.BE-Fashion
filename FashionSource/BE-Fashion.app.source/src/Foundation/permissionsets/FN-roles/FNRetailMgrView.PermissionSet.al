namespace BeTerna.Fashion.Foundation;
using BeTerna.Fashion.Inventory;
using BeTerna.Fashion.Retail;
using System.Security.AccessControl;

permissionset 5138641 "FN Retail Mgr, View"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Retail Mgr, View', MaxLength = 30;
    IncludedPermissionSets =
        "FN Base",
        "FN Core - View",
        "MDA-Item - View",
        "MDA-Inv - View",
        "Gen-Retail - View",
        "IRE - View",
        "LSD - View",
        "NOS - View",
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