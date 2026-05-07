namespace BeTerna.Fashion.Inventory;

permissionset 5079402 "IVA - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Inventory Valuation, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMd;
}