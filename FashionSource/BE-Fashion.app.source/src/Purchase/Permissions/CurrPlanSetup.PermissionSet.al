namespace BeTerna.Fashion.Purchase;

permissionset 5079425 "CurrPlan - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Currency Plan, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMd;
}