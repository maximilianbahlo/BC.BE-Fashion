namespace BeTerna.Fashion.Purchase;

permissionset 5138638 "POP - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Purchase Order, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMd;
}