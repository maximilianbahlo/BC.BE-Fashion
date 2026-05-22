namespace BeTerna.Fashion.Sales;

permissionset 5079454 "SOD - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Sales Order Dist., View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Distribution Hdr Sale" = R,
        tabledata "BET FN Distribution Line Sale" = R,
        tabledata "BET FN Fashion Setup" = R;
}