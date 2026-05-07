namespace BeTerna.Fashion.Foundation;
using BeTerna.Fashion.Inventory;
using BeTerna.Fashion.Retail;
using System.Security.AccessControl;

permissionset 5138642 "FN Retail Mgr, Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Retail Mgr, Edit', MaxLength = 30;
    IncludedPermissionSets =
        "FN Retail - View",
        "IRE - Edit",
        "LSD - Edit",
        "NOS - Edit",
        "PBI - Edit",
        "PBP - Edit",
        "REI - Edit",
        "REP - Edit",
        "StoreMgr - Edit",
        "PRM - Edit",
        "PRN - Edit",
        "INV - Edit",
        "ICO - Edit",
        "InvPost - Edit",
        "InvStat - Edit",
        "D365 INV DOC, CREATE",
        "D365 INV DOC, POST";
}