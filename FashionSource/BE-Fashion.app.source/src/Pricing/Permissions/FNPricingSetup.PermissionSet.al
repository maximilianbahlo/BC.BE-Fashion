namespace BeTerna.Fashion.Pricing;
using BeTerna.Fashion.Retail;

permissionset 5079232 "FN Pricing - Setup"
{
    Assignable = true;
    Access = Public;
    Caption = 'BE-terna Fashion Pricing, Setup';
    IncludedPermissionSets =
        "PRM - Setup";
    Permissions =
        tabledata "BET FN Rounded Prices Header" = RIMD,
        tabledata "BET FN Rounded Prices Line" = RIMD,
        tabledata "BET FN Calculation Tmplt Hdr" = RIMD,
        tabledata "BET FN Calculation Template Ln" = RIMD,
        tabledata "BET FN Price Level" = RIMD,
        tabledata "BET FN Price Class Rngs" = RIMD,
        tabledata "BET FN Price Classification" = RIMD;
}