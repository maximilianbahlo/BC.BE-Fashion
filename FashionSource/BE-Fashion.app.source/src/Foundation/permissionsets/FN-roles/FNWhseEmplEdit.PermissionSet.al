namespace BeTerna.Fashion.Foundation;
using BeTerna.Fashion.EDI;
using BeTerna.Fashion.Inventory;
using BeTerna.Fashion.Warehouse;
using System.Security.AccessControl;

permissionset 5138650 "FN WhseEmpl, Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Warehouse Employee, Edit', MaxLength = 30;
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
        "EXP - Edit",
        "QAG - Edit",
        "LPT - Edit",
        "FRD - Edit",
        "D365 WHSE, EDIT",
        "D365 SALES DOC, POST",
        "D365 PURCH DOC, POST",
        "Warehouse Documents - Edit",
        "Warehouse Documents - Post";
}