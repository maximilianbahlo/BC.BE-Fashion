namespace BeTerna.Fashion.Warehouse;

permissionset 5079470 "WRT - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Whse. Receipt, Edit';
    IncludedPermissionSets = "WRT - View";
    Permissions =
        tabledata "BET FN Warehouse Rcpt Ln Mtx" = RIMD,
        tabledata "BET FN Advc Info Buffer MDE" = RIMD,
        tabledata "BET FN Advice Header" = RIMD,
        tabledata "BET FN Advice Line" = RIMD,
        tabledata "BET FN Posted Advice Header" = Rimd,
        tabledata "BET FN Posted Advice Line" = Rimd,
        tabledata "BET FN Receipt Difference" = Rimd;
}