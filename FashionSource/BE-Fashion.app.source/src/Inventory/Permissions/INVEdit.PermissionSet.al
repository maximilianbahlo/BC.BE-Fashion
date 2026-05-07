namespace BeTerna.Fashion.Inventory;

permissionset 5079398 "INV - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Phys. Inventory, Edit', MaxLength = 30;
    IncludedPermissionSets = "INV - View";
    Permissions =
#pragma warning disable AL0432
        tabledata "BET FN Inventory Control" = Rimd,
#pragma warning restore AL0432
        tabledata "BET FN Physical Inventory Mgt" = RIMD,
        tabledata "BET FN Physical Invt D Arch" = Rimd;
}