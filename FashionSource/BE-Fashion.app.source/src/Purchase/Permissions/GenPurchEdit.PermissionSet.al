namespace BeTerna.Fashion.Purchase;

permissionset 5079360 "Gen-Purch - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN General Purchase, Edit';
    IncludedPermissionSets = "Gen-Purch - View";
    Permissions =
        tabledata "BET FN Purchase Cancel Entry" = Rimd,
        tabledata "BET FN Purch. Canc. Entry Ar." = Rimd,
        tabledata "BET FN Supplier Portal Cue" = Rimd;
}