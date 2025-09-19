namespace BeTerna.Fashion.Inventory;

permissionset 5079404 "ICO - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Phys. Inventory Count, Edit';
    IncludedPermissionSets = "ICO - View";
    Permissions =
        tabledata "BET FN Stock Shlf Prot Ent" = Rimd,
        tabledata "BET FN Stock Shlf Prot Hdr" = RIMD,
        tabledata "BET FN Stock Shlf Prot Ln" = RIMD;
}