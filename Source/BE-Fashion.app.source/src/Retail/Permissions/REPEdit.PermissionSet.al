namespace BeTerna.Fashion.Retail;

permissionset 5079380 "REP - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Restacking Store, Edit';
    IncludedPermissionSets = "REP - View";
    Permissions =
        tabledata "BET FN Restacking Scan Request" = RM;
}