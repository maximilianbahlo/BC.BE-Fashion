namespace BeTerna.Fashion.Sales;

permissionset 5079455 "SOD - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Sales Order Distribution, Edit';
    IncludedPermissionSets = "SOD - View";
    Permissions =
        tabledata "BET FN Distribution Hdr Sale" = Rimd,
        tabledata "BET FN Distribution Line Sale" = Rimd;
}