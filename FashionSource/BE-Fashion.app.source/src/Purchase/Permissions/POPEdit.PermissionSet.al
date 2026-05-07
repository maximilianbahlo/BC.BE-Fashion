namespace BeTerna.Fashion.Purchase;

permissionset 5079433 "POP - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Purchase Order, Edit', MaxLength = 30;
    IncludedPermissionSets = "POP - View";
    Permissions =
        tabledata "BET FN Purchase Line Matrix" = RIMD;
}