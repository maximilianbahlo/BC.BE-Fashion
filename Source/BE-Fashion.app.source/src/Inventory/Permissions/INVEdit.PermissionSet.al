namespace BeTerna.Fashion.Inventory;

permissionset 5079398 "INV - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Phys. Inventory, Edit';
    IncludedPermissionSets = "INV - View";
    Permissions =
        tabledata "BET FN Inventory Control" = RIMD,
        tabledata "BET FN Physical Inventory Mgt" = RIMD,
        tabledata "BET FN Physical Invt D Arch" = Rimd;
}