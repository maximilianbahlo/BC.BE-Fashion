namespace BeTerna.Fashion.Purchase;

permissionset 5079429 "POC - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Component Providing, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Comp Prov Post Entry" = R,
        tabledata "BET FN Comp. Prov. Item Sel." = R,
        tabledata "BET FN Component Prov Dtl Ln" = R,
        tabledata "BET FN Component Providing Hdr" = R,
        tabledata "BET FN Component Providing Ln" = R,
        tabledata "BET FN Post Consumptions" = R,
        tabledata "BET FN Posted Purchase Comp Ln" = R,
        tabledata "BET FN Providing Setup" = R,
        tabledata "BET FN Purchase Component Line" = R,
        tabledata "BET FN Std Unit Cost" = R;
}