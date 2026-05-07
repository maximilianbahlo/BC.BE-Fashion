namespace BeTerna.Fashion.Foundation;
using BeTerna.Fashion.Integration;

permissionset 5079212 "FN Core - View"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Core, View', MaxLength = 30;
    IncludedPermissionSets =
        "Foundation - View",
        "Integration - View",
        "Report - View";
}