namespace BeTerna.Fashion.Warehouse;

permissionset 5079476 "WRB - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Receipt Book, Edit';
    IncludedPermissionSets = "WRB - View";
    Permissions =
        tabledata "BET FN Receipt Book" = RIMD;
}