namespace BeTerna.Fashion.Foundation;

using BeTerna.Fashion.Sales;
using BeTerna.Fashion.Warehouse;

permissionset 5138664 "FN Whse Mgr, Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Warehouse Manager, Edit', MaxLength = 30;
    IncludedPermissionSets =
        "FN Whse Mgr, View",
        "FN WhseEmpl, Edit",
        "PPP - Edit",
        "MDA-Whse - Edit";
}