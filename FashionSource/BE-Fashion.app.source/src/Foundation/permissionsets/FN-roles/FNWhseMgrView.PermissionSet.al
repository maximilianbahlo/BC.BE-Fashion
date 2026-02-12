namespace BeTerna.Fashion.Foundation;
using BeTerna.Fashion.Inventory;
using BeTerna.Fashion.Sales;
using BeTerna.Fashion.Purchase;
using BeTerna.Fashion.Warehouse;
using BeTerna.Fashion.EDI;
using System.Security.AccessControl;

permissionset 5138663 "FN Whse Mgr, View"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Warehouse Manager, View';
    IncludedPermissionSets =
        "FN Base",
        "FN Core - View",
        "MDA-Inv - View",
        "MDA-Item - View",
        "MDA-Whse - View",
        "MDA-Purch - View",
        "MDA-Sales - View",
        "ScanCheck - View",
        "WhseAct - View",
        "SOP - View",
        "POP - View",
        "InvPost - View",
        "INV - View",
        "ICO - View",
        "PMDE - View",
        "WRB - View",
        "WRC - View",
        "WRT - View",
        "WST - View",
        "LOC - View",
        "Gen-EDI - View",
        "EOD - View",
        "EOR - View",
        "EOP - View",
        "QAG - View",
        "LPT - View",
        "FRD - View",
        "PPP - View",
        "D365 WHSE, VIEW";
}