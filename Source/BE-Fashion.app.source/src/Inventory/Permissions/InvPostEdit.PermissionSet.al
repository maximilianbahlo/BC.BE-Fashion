namespace BeTerna.Fashion.Inventory;

permissionset 5079395 "InvPost - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Inventory Posting, Edit';
    IncludedPermissionSets = "InvPost - View";
    Permissions =
        tabledata "BET FN Stock Value Entry" = Rimd,
        tabledata "BET FN NOS Sales Ent To Rplnsh" = Rimd;
}