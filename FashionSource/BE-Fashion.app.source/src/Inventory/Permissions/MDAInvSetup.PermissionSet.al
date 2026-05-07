namespace BeTerna.Fashion.Inventory;

permissionset 5079363 "MDA-Inv - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Inv., Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Cancel Reason" = RIMD,
        tabledata "BET FN Order Type" = RIMD;
}