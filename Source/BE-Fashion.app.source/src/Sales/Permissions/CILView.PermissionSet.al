namespace BeTerna.Fashion.Sales;

permissionset 5079451 "CIL - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Collective Invoice, View';
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Collective Inv Lt Hdr" = R,
        tabledata "BET FN Collective Inv Lt Ln" = R;
}