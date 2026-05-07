namespace BeTerna.Fashion.Foundation;
using BeTerna.Fashion.EDI;
using BeTerna.Fashion.Pricing;
using BeTerna.Fashion.Sales;
using BeTerna.Fashion.Warehouse;

permissionset 5138648 "FN Sales Agent, Setu"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Sales Agent, Setup', MaxLength = 30;
    IncludedPermissionSets =
        "FN Base",
        "Gen-Sales - Setup",
        "Gen-EDI - Setup",
        "FN Pricing - Setup",
        "WST - Setup",
        "PPP - Setup",
        "ACC - Setup",
        "Bonus - Setup",
        "CIL - Setup",
        "Grat - Setup",
        "SOD - Setup",
        "SOP - Setup",
        "EOB - Setup",
        "EOD - Setup",
        "EOO - Setup",
        "EOR - Setup",
        "EII - Setup",
        "EIS - Setup",
        "EXP - Setup",
        "EMP - Setup";
}