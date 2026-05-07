namespace BeTerna.Fashion.Warehouse;

permissionset 5079491 "QAG - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Quality Check, Edit', MaxLength = 30;
    IncludedPermissionSets = "QAG - View";
    Permissions =
        tabledata "BET FN Quality Check Cmt Ln" = RIMD,
        tabledata "BET FN Quality Check Header" = RiMd,
        tabledata "BET FN Quality Check Line" = RIMd,
        tabledata "BET FN Quality Check Line Crit" = RiMd;
}