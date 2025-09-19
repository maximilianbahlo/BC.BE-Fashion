namespace BeTerna.Fashion.Warehouse;

permissionset 5079491 "QAG - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Quality Check, Edit';
    IncludedPermissionSets = "QAG - View";
    Permissions =
        tabledata "BET FN Quality Check Cmt Ln" = RIMD,
        tabledata "BET FN Quality Check Header" = RIMD,
        tabledata "BET FN Quality Check Line" = RIMD,
        tabledata "BET FN Quality Check Line Crit" = RIMD;
}