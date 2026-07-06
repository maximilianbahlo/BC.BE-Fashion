namespace BeTerna.Fashion.Inventory.ItemCorrection;

permissionset 5594268 "Item Corr. Read"
{
    Caption = 'Item Correction Read', MaxLength = 30, Locked = true;
    Assignable = true;
    Access = Public;
    IncludedPermissionSets = "Item Corr. Perm. Set";

    Permissions = tabledata "Item Correction Entry" = R,
        page "Item Correction Entry" = X;
}