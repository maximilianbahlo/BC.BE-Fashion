namespace BeTerna.Fashion.Inventory;

permissionset 5079260 "FN Inventory - View"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Inventory, View', MaxLength = 30;
    IncludedPermissionSets =
        "ICO - View",
        "INV - View",
        "InvPost - View",
        "InvStat - View",
        "IVA - View",
        "MDA-Inv - View",
        "MDA-Item - View";
}