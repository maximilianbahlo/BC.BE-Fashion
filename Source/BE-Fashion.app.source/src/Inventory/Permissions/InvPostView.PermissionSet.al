namespace BeTerna.Fashion.Inventory;

permissionset 5079394 "InvPost - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Inventory Posting, View';
    Permissions =
        tabledata "BET FN Stock Value Entry" = R,
        tabledata "BET FN NOS Sales Ent To Rplnsh" = R;
}