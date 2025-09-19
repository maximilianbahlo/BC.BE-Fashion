namespace BeTerna.Fashion.Purchase;

permissionset 5079360 "Gen-Purch - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN General Purchase, Edit';
    IncludedPermissionSets = "Gen-Purch - View";
    Permissions =
        tabledata "BET FN Purchase Cancel Entry" = RIMD,
        tabledata "BET FN Purch. Canc. Entry Ar." = RIMD,
        tabledata "BET FN Supplier Portal Cue" = RIMD;
}