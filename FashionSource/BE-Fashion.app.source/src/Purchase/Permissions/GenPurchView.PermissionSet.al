namespace BeTerna.Fashion.Purchase;

permissionset 5079359 "Gen-Purch - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN General Purchase, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Purch. Canc. Entry Ar." = R,
        tabledata "BET FN Purchase Cancel Entry" = R,
        tabledata "BET FN Supplier Portal Cue" = R;
}