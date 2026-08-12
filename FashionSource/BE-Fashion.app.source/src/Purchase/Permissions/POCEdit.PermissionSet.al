namespace BeTerna.Fashion.Purchase;

permissionset 5079430 "POC - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Component Providing, Edit', MaxLength = 30;
    IncludedPermissionSets = "POC - View";
    Permissions =
        tabledata "BET FN Comp Prov Post Entry" = RIMD,
        tabledata "BET FN Comp. Prov. Item Sel." = RIMD,
        tabledata "BET FN Component Prov Dtl Ln" = RIMD,
        tabledata "BET FN Component Providing Hdr" = RIMD,
        tabledata "BET FN Component Providing Ln" = RIMD,
        tabledata "BET FN Post Consumptions" = RIMD,
        tabledata "BET FN Posted Purchase Comp Ln" = RIMD,
        tabledata "BET FN Purchase Component Line" = RIMD,
        tabledata "BET FN Std Unit Cost" = RIMD;
}