namespace BeTerna.Fashion.Purchase;

permissionset 5138638 "POP - Setup"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Purchase Order, Setup';
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMD;
}