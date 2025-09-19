namespace BeTerna.Fashion.Purchase;

permissionset 5079425 "CurrPlan - Setup"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Currency Plan, Setup';
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMD;
}