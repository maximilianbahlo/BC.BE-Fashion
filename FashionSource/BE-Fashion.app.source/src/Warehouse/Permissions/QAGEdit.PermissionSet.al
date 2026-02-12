namespace BeTerna.Fashion.Warehouse;

permissionset 5079491 "QAG - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Quality Check, Edit';
    IncludedPermissionSets = "QAG - View";
    Permissions =
        tabledata "BET FN Quality Check Cmt Ln" = Rimd,
        tabledata "BET FN Quality Check Header" = Rimd,
        tabledata "BET FN Quality Check Line" = Rimd,
        tabledata "BET FN Quality Check Line Crit" = Rimd;
}