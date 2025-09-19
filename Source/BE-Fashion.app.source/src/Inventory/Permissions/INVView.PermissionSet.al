namespace BeTerna.Fashion.Inventory;

permissionset 5079397 "INV - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Phys. Inventory, View';
    Permissions =
        tabledata "BET FN Inventory Control" = R,
        tabledata "BET FN Physical Inventory Mgt" = R,
        tabledata "BET FN Physical Invt D Arch" = R;
}