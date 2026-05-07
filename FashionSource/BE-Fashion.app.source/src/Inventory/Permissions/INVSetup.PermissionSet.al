namespace BeTerna.Fashion.Inventory;

permissionset 5079399 "INV - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Phys. Inventory, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMd;
}