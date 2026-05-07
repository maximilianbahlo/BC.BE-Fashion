namespace BeTerna.Fashion.Purchase;

permissionset 5079361 "Gen-Purch - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN General Purchase, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMd;
}