namespace BeTerna.Fashion.Foundation;
using BeTerna.Fashion.EDI;
using BeTerna.Fashion.Intercompany;
using BeTerna.Fashion.Pricing;
using BeTerna.Fashion.Sales;
using BeTerna.Fashion.Warehouse;
using System.Security.AccessControl;

permissionset 5138647 "FN Sales Agent, Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Sales Agent, Edit', MaxLength = 30;
    IncludedPermissionSets =
        "FN Sales Agent, View",
        "Gen-Sales - Edit",
        "Gen-EDI - Edit",
        "FN Pricing - Edit",
        "FN Intercomp - Edit",
        "WST - Edit",
        "PPP - Edit",
        "ACC - Edit",
        "Bonus - Edit",
        "CIL - Edit",
        "Grat - Edit",
        "SOD - Edit",
        "SOP - Edit",
        "EOB - Edit",
        "EOD - Edit",
        "EOO - Edit",
        "EOR - Edit",
        "EII - Edit",
        "EIS - Edit",
        "EXP - Edit",
        "EMP - Edit",
        "D365 SALES";
}