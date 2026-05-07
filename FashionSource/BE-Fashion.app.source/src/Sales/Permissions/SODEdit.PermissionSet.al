namespace BeTerna.Fashion.Sales;

permissionset 5079455 "SOD - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Sales Order Dist., Edit', MaxLength = 30;
    IncludedPermissionSets = "SOD - View";
    Permissions =
        tabledata "BET FN Distribution Hdr Sale" = RIMD,
        tabledata "BET FN Distribution Line Sale" = RiMD;
}