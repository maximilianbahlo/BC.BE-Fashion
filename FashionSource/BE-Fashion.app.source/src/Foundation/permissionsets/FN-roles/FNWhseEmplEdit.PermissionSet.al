namespace BeTerna.Fashion.Foundation;
using BeTerna.Fashion.Warehouse;
using BeTerna.Fashion.Inventory;
using BeTerna.Fashion.EDI;
using System.Security.AccessControl;

permissionset 5138650 "FN WhseEmpl, Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Warehouse Employee, Edit';
    IncludedPermissionSets =
        "FN WhseEmpl, View",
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
        "D365 WHSE, EDIT";
}