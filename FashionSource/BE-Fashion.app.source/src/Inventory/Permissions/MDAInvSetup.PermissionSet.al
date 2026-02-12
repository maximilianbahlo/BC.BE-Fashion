namespace BeTerna.Fashion.Inventory;

permissionset 5079363 "MDA-Inv - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Inventory, Setup';
    Permissions =
        tabledata "BET FN Cancel Reason" = Rimd,
        tabledata "BET FN Order Type" = Rimd;
}