namespace BeTerna.Fashion.Integration;

permissionset 5079297 "Integration - Edit"
{
    Assignable = false;
    Access = Public;
    IncludedPermissionSets = "Integration - View";
    Permissions =
#pragma warning disable AL0432
        tabledata "BET FN External Link" = Rimd,
#pragma warning restore AL0432
        tabledata "BET FN Fashion Document" = RIMD;
}