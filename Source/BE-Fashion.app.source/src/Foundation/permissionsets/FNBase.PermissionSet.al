namespace BeTerna.Fashion.Foundation;
using System.Security.AccessControl;

permissionset 5138662 "FN Base"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Base';
    IncludedPermissionSets =
        "FN AllObj Base",
        "FN User System Right",
        "FN Temporary Tables",
        LOGIN;
}