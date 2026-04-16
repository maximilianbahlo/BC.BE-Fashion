namespace BeTerna.Fashion.Foundation;
using BeTerna.Fashion.EDI;
using BeTerna.Fashion.Inventory;
using BeTerna.Fashion.Sales;
using BeTerna.Fashion.Warehouse;
using System.Security.AccessControl;

permissionset 5138664 "FN Whse Mgr, Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Warehouse Manager, Edit';
    IncludedPermissionSets =
        "FN Whse Mgr, View",
        "ScanCheck - Edit",
        "WhseAct - Edit",
        "InvPost - Edit",
        "ICO - Edit",
        "PMDE - Edit",
        "WRB - Edit",
        "WRC - Edit",
        "WRT - Edit",
        "WST - Edit",
        "LOC - Edit",
        "EOD - Edit",
        "EOR - Edit",
        "EOP - Edit",
        "QAG - Edit",
        "LPT - Edit",
        "FRD - Edit",
        "PPP - Edit",
        "D365 WHSE, EDIT";
}