namespace BeTerna.Fashion.Purchase;

permissionset 5079433 "POP - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Purchase Order, Edit';
    IncludedPermissionSets = "POP - View";
    Permissions =
        tabledata "BET FN Purchase Line Matrix" = RIMD;
}