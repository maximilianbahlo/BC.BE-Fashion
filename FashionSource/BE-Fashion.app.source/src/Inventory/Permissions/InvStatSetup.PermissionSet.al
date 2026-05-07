namespace BeTerna.Fashion.Inventory;

permissionset 5079406 "InvStat - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Inventory Statistics, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMd;
}