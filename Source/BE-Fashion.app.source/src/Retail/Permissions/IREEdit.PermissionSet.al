namespace BeTerna.Fashion.Retail;

permissionset 5079389 "IRE - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Item Request, Edit';
    IncludedPermissionSets = "IRE - View";
    Permissions =
        tabledata "BET FN Item Request Header" = RIMD,
        tabledata "BET FN Item Request Line" = RIMD,
        tabledata "BET FN Item Request Head Arch" = Rimd,
        tabledata "BET FN Item Request Line Arch" = Rimd,
        tabledata "BET FN Trans Order Rejection" = RIMD;
}