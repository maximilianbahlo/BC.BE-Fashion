namespace BeTerna.Fashion.Inventory;

permissionset 5079396 "InvPost - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Inventory Posting, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMd;
}