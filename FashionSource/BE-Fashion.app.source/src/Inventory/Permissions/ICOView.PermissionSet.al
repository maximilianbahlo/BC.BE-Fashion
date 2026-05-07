namespace BeTerna.Fashion.Inventory;

permissionset 5079403 "ICO - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Phys. Inventory Count, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Stock Shlf Prot Ent" = R,
        tabledata "BET FN Stock Shlf Prot Hdr" = R,
        tabledata "BET FN Stock Shlf Prot Ln" = R;
}