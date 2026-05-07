namespace BeTerna.Fashion.Foundation;
using BeTerna.Fashion.Integration;

permissionset 5079213 "FN Core - Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Core, Edit', MaxLength = 30;
    IncludedPermissionSets =
        "FN Core - View",
        "Foundation - Edit",
        "Integration - Edit",
        "Report - Edit";
}