namespace BeTerna.Fashion.Sales;

permissionset 5079455 "SOD - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Sales Order Distribution, Edit';
    IncludedPermissionSets = "SOD - View";
    Permissions =
        tabledata "BET FN Distribution Hdr Sale" = RIMD,
        tabledata "BET FN Distribution Line Sale" = RIMD;
}