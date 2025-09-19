namespace BeTerna.Fashion.Inventory;

permissionset 5079399 "INV - Setup"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Phys. Inventory, Setup';
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMD;
}