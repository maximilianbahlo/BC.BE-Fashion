namespace BeTerna.Fashion.Inventory;

permissionset 5079363 "MDA-Inv - Setup"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Master Data Inventory, Setup';
    Permissions =
        tabledata "BET FN Cancel Reason" = RIMD,
        tabledata "BET FN Order Type" = RIMD;
}