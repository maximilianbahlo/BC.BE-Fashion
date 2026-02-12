namespace BeTerna.Fashion.Inventory;

permissionset 5079396 "InvPost - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Inventory Posting, Setup';
    Permissions =
        tabledata "BET FN Fashion Setup" = Rimd;
}