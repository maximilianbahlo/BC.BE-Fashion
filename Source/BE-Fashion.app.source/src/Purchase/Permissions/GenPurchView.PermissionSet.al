namespace BeTerna.Fashion.Purchase;

permissionset 5079359 "Gen-Purch - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN General Purchase, View';
    Permissions =
        tabledata "BET FN Purchase Cancel Entry" = R,
        tabledata "BET FN Purch. Canc. Entry Ar." = R,
        tabledata "BET FN Supplier Portal Cue" = R;
}