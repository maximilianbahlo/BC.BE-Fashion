namespace BeTerna.Fashion.Foundation;

using BeTerna.Fashion.Sales;

permissionset 5138663 "FN Whse Mgr, View"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Warehouse Manager, View', MaxLength = 30;
    IncludedPermissionSets =
        "FN WhseEmpl, View",
        "PPP - View";
}