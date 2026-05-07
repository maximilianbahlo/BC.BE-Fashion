namespace BeTerna.Fashion.Warehouse;

permissionset 5079469 "WRT - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Whse. Receipt, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Warehouse Rcpt Ln Mtx" = R,
        tabledata "BET FN Advc Info Buffer MDE" = R,
        tabledata "BET FN Advice Header" = R,
        tabledata "BET FN Advice Line" = R,
        tabledata "BET FN Posted Advice Header" = R,
        tabledata "BET FN Posted Advice Line" = R,
        tabledata "BET FN Receipt Difference" = R,
        tabledata "BET FN Container Type" = R;
}