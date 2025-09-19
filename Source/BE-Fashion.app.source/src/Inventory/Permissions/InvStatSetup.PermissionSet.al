namespace BeTerna.Fashion.Inventory;

permissionset 5079406 "InvStat - Setup"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Inventory Statistics, Setup';
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMD;
}