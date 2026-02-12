namespace BeTerna.Fashion.Warehouse;

permissionset 5079470 "WRT - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Whse. Receipt, Edit';
    IncludedPermissionSets = "WRT - View";
    Permissions =
        tabledata "BET FN Warehouse Rcpt Ln Mtx" = Rimd,
        tabledata "BET FN Advc Info Buffer MDE" = Rimd,
        tabledata "BET FN Advice Header" = Rimd,
        tabledata "BET FN Advice Line" = Rimd,
        tabledata "BET FN Posted Advice Header" = Rimd,
        tabledata "BET FN Posted Advice Line" = Rimd,
        tabledata "BET FN Receipt Difference" = Rimd;
}