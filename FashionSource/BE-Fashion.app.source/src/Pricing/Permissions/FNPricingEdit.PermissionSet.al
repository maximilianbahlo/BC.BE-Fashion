namespace BeTerna.Fashion.Pricing;
using BeTerna.Fashion.Retail;

permissionset 5079231 "FN Pricing - Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'BE-terna Fashion Pricing, Edit';
    IncludedPermissionSets =
        "FN Pricing - View",
        "PRM - Edit";
    Permissions =
        tabledata "BET FN Calcu BOM" = RIMD,
        tabledata "BET FN Calculation Header" = RIMD,
        tabledata "BET FN Calculation Line" = RIMD;
}