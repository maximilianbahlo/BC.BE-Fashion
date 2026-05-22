namespace BeTerna.Fashion.Inventory;

permissionset 5079395 "InvPost - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Inventory Posting, Edit', MaxLength = 30;
    IncludedPermissionSets = "InvPost - View";
    Permissions =
        tabledata "BET FN NOS Sales Ent To Rplnsh" = Rimd,
        tabledata "BET FN Stock Value Entry" = Rimd;
}