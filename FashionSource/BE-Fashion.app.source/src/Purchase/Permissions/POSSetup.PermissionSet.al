namespace BeTerna.Fashion.Purchase;

permissionset 5079438 "POS - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Purchase Order Split, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMd;
}