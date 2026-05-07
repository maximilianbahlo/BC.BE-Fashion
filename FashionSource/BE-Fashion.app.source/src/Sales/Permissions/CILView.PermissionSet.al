namespace BeTerna.Fashion.Sales;

permissionset 5079451 "CIL - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Collective Invoice, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Collective Inv Lt Hdr" = R,
        tabledata "BET FN Collective Inv Lt Ln" = R;
}