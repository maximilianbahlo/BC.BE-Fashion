namespace BeTerna.Fashion.Foundation;
using BeTerna.Fashion.Retail;
using BeTerna.Fashion.Inventory;

permissionset 5138643 "FN Retail Mgr, Setup"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Retail Mgr, Setup';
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