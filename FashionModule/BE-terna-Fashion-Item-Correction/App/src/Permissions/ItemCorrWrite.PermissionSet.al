namespace BeTerna.Fashion.Inventory.ItemCorrection;

permissionset 5594269 "Item Corr. Write"
{
    Caption = 'Item Correction Write', MaxLength = 30, Locked = true;
    Assignable = true;
    Access = Public;
    IncludedPermissionSets =
        "Item Corr. Perm. Set",
        "Item Corr. Read";

    Permissions = tabledata "Item Correction Entry" = RIMD;
}