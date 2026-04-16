namespace BeTerna.Fashion.Foundation;
using BeTerna.Fashion.EDI;
using BeTerna.Fashion.Pricing;
using BeTerna.Fashion.Sales;
using BeTerna.Fashion.Warehouse;

permissionset 5138647 "FN Sales Agent, Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Sales Agent, Edit';
    IncludedPermissionSets =
        "FN Sales Agent, View",
        "Gen-Sales - Edit",
        "Gen-EDI - Edit",
        "FN Pricing - Edit",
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
        "EMP - Edit";
}