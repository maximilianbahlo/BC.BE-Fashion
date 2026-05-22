namespace BeTerna.Fashion.Warehouse;

permissionset 5079470 "WRT - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Whse. Receipt, Edit', MaxLength = 30;
    IncludedPermissionSets = "WRT - View";
    Permissions =
        tabledata "BET FN Advc Info Buffer MDE" = RIMD,
        tabledata "BET FN Advice Header" = RiMd,
        tabledata "BET FN Advice Line" = RiMd,
        tabledata "BET FN Posted Advice Header" = Rimd,
        tabledata "BET FN Posted Advice Line" = Rimd,
        tabledata "BET FN Receipt Difference" = Rimd,
        tabledata "BET FN Warehouse Rcpt Ln Mtx" = RIMD;
}