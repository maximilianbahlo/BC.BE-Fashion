namespace BeTerna.Fashion.Purchase;

permissionset 5079430 "POC - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Component Providing, Edit';
    IncludedPermissionSets = "POC - View";
    Permissions =
        tabledata "BET FN Component Providing Hdr" = Rimd,
        tabledata "BET FN Component Providing Ln" = Rimd,
        tabledata "BET FN Component Prov Dtl Ln" = Rimd,
        tabledata "BET FN Post Consumptions" = Rimd,
        tabledata "BET FN Posted Purchase Comp Ln" = Rimd,
        tabledata "BET FN Purchase Component Line" = Rimd,
        tabledata "BET FN Std Unit Cost" = Rimd,
        tabledata "BET FN Comp. Prov. Item Sel." = Rimd;
}