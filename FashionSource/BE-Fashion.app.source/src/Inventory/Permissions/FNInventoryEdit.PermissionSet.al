namespace BeTerna.Fashion.Inventory;

permissionset 5079261 "FN Inventory - Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Inventory, Edit', MaxLength = 30;
    IncludedPermissionSets =
        "FN Inventory - View",
        "ICO - Edit",
        "INV - Edit",
        "InvPost - Edit",
        "InvStat - Edit",
        "IVA - Edit",
        "MDA-Inv - Edit",
        "MDA-Item - Edit";
}