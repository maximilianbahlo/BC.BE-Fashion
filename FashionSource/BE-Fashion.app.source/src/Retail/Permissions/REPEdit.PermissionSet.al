namespace BeTerna.Fashion.Retail;

permissionset 5079380 "REP - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Restacking Store, Edit', MaxLength = 30;
    IncludedPermissionSets = "REP - View";
    Permissions =
        tabledata "BET FN Restacking Scan Request" = RM;
}