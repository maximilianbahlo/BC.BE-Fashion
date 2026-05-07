namespace BeTerna.Fashion.Warehouse;

permissionset 5079476 "WRB - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Receipt Book, Edit', MaxLength = 30;
    IncludedPermissionSets = "WRB - View";
    Permissions =
        tabledata "BET FN Receipt Book" = RIMD;
}