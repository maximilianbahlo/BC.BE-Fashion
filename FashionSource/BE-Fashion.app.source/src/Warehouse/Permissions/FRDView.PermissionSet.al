namespace BeTerna.Fashion.Warehouse;

permissionset 5079481 "FRD - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Freight Document, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Freight Doc Hdr Arch" = R,
        tabledata "BET FN Freight Doc Ln Arch" = R,
        tabledata "BET FN Freight Document Header" = R,
        tabledata "BET FN Freight Document Line" = R;
}