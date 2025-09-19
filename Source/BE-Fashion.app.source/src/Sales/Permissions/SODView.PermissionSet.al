namespace BeTerna.Fashion.Sales;

permissionset 5079454 "SOD - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Sales Order Distribution, View';
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Distribution Hdr Sale" = R,
        tabledata "BET FN Distribution Line Sale" = R;
}