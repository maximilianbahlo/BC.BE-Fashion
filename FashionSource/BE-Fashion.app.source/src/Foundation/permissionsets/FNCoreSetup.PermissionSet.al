namespace BeTerna.Fashion.Foundation;
using BeTerna.Fashion.Integration;

permissionset 5079214 "FN Core - Setup"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Core, Setup', MaxLength = 30;
    IncludedPermissionSets =
        "Foundation - Setup",
        "Integration - Setup",
        "Report - Setup";
}