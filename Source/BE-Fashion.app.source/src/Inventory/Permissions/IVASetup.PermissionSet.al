namespace BeTerna.Fashion.Inventory;

permissionset 5079402 "IVA - Setup"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Inventory Valuation, Setup';
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMD;
}