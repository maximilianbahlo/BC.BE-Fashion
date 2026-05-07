namespace BeTerna.Fashion.Foundation;
using BeTerna.Fashion.Inventory;
using BeTerna.Fashion.Retail;

permissionset 5138643 "FN Retail Mgr, Setup"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Retail Mgr, Setup', MaxLength = 30;
    IncludedPermissionSets =
        "FN Base",
        "IRE - Setup",
        "LSD - Setup",
        "NOS - Setup",
        "PBI - Setup",
        "PBP - Setup",
        "REI - Setup",
        "REP - Setup",
        "StoreMgr - Setup",
        "PRM - Setup",
        "PRN - Setup",
        "INV - Setup",
        "ICO - Setup",
        "InvPost - Setup",
        "InvStat - Setup";
}