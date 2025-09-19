namespace BeTerna.Fashion.Purchase;

permissionset 5079438 "POS - Setup"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Purchase Order Split, Setup';
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMD;
}