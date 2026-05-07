namespace BeTerna.Fashion.Foundation;
using BeTerna.Fashion.EDI;
using BeTerna.Fashion.Intercompany;
using BeTerna.Fashion.Inventory;
using BeTerna.Fashion.Pricing;
using BeTerna.Fashion.Sales;
using BeTerna.Fashion.Warehouse;
using System.Security.AccessControl;

permissionset 5138646 "FN Sales Agent, View"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Sales Agent, View', MaxLength = 30;
    IncludedPermissionSets =
        "FN Base",
        "FN Core - View",
        "FN Intercomp - View",
        "MDA-Item - View",
        "MDA-Inv - View",
        "MDA-Sales - View",
        "Gen-Sales - View",
        "Gen-EDI - View",
        "FN Pricing - View",
        "WST - View",
        "PPP - View",
        "ACC - View",
        "Bonus - View",
        "CIL - View",
        "Grat - View",
        "SOD - View",
        "SOP - View",
        "EOB - View",
        "EOD - View",
        "EOO - View",
        "EOR - View",
        "EII - View",
        "EIS - View",
        "EXP - View",
        "EMP - View",
        "InvStat - View",
        "InvPost - View",
        "D365 READ";
}