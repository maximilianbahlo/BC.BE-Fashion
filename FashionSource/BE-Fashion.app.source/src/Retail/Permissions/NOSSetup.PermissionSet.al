namespace BeTerna.Fashion.Retail;

permissionset 5079369 "NOS - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN NOS Replenishment, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMd;
}