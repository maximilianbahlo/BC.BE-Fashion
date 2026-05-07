namespace BeTerna.Fashion.Inventory;

permissionset 5079405 "ICO - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Phys. Inv. Count, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMd;
}