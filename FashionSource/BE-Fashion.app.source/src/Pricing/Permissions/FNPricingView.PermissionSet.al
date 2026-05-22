namespace BeTerna.Fashion.Pricing;
using BeTerna.Fashion.Retail;

permissionset 5079230 "FN Pricing - View"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Pricing, View', MaxLength = 30;
    IncludedPermissionSets =
        "PRM - View";
    Permissions =
        tabledata "BET FN Calcu BOM" = R,
        tabledata "BET FN Calculation Header" = R,
        tabledata "BET FN Calculation Line" = R,
        tabledata "BET FN Calculation Template Ln" = R,
        tabledata "BET FN Calculation Tmplt Hdr" = R,
        tabledata "BET FN Price Class Rngs" = R,
        tabledata "BET FN Price Classification" = R,
        tabledata "BET FN Price Level" = R,
        tabledata "BET FN Rounded Prices Header" = R,
        tabledata "BET FN Rounded Prices Line" = R;
}