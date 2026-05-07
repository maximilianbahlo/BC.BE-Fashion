namespace BeTerna.Fashion.Foundation;

using BeTerna.Fashion.CRM;
using BeTerna.Fashion.EDI;
using BeTerna.Fashion.Intercompany;
using BeTerna.Fashion.Inventory;
using BeTerna.Fashion.Purchase;
using BeTerna.Fashion.Sales;
using BeTerna.Fashion.Warehouse;
using System.Security.AccessControl;

permissionset 5138649 "FN WhseEmpl, View"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Warehouse Employee, View', MaxLength = 30;
    IncludedPermissionSets =
        "FN Base",
        "FN Core - View",
        "FN Intercomp - View",
        "MAI - View",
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
        "D365 WHSE, VIEW",
        "D365 IC, VIEW",
        "Inventory - View";
}