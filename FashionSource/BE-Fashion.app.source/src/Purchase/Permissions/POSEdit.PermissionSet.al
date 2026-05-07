namespace BeTerna.Fashion.Purchase;

permissionset 5079437 "POS - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Purchase Order Split, Edit', MaxLength = 30;
    IncludedPermissionSets = "POS - View";
    Permissions =
        tabledata "BET FN Purchase Order Spt Hdr" = RIMD,
        tabledata "BET FN Purchase Order Split Ln" = RIMD,
        tabledata "BET FN Purchase Order Spt Ent" = Rimd;
}