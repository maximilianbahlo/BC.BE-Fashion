namespace BeTerna.Fashion.Inventory;

permissionset 5079404 "ICO - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Phys. Inventory Count, Edit', MaxLength = 30;
    IncludedPermissionSets = "ICO - View";
    Permissions =
        tabledata "BET FN Stock Shlf Prot Ent" = Rimd,
        tabledata "BET FN Stock Shlf Prot Hdr" = Rimd,
        tabledata "BET FN Stock Shlf Prot Ln" = Rimd;
}