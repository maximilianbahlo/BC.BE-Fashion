namespace BeTerna.Fashion.Sales;

permissionset 5079458 "ACC - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Agent Commission, Edit';
    IncludedPermissionSets = "ACC - View";
    Permissions =
        tabledata "BET FN Commission Calcu Hdr" = RIMD,
        tabledata "BET FN Commission Calcu Ln" = RIMD,
        tabledata "BET FN Commission Entry" = Rimd,
        tabledata "BET FN Commission Line 2" = RIMD,
        tabledata "BET FN Document Commission Ln" = RIMD,
        tabledata "BET FN Document Comm Ln Arch" = Rimd,
        tabledata "BET FN Posted Document Comm Ln" = Rimd;
}