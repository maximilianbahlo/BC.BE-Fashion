namespace BeTerna.Fashion.Integration;

permissionset 5079297 "Integration - Edit"
{
    Assignable = false;
    Access = Internal;
    IncludedPermissionSets = "Integration - View";
    Permissions =
        tabledata "BET FN Fashion Document" = RIMD,
        tabledata "BET FN External Link" = RIMD;
}