namespace BeTerna.Fashion.Inventory;

permissionset 5079397 "INV - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Phys. Inventory, View', MaxLength = 30;
    Permissions =
#pragma warning disable AL0432
        tabledata "BET FN Inventory Control" = R,
#pragma warning restore AL0432
        tabledata "BET FN Physical Inventory Mgt" = R,
        tabledata "BET FN Physical Invt D Arch" = R;
}