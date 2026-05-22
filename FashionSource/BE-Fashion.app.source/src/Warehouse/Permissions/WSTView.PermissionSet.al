namespace BeTerna.Fashion.Warehouse;

permissionset 5079478 "WST - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Whse. Shipment, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN BE Warehouse Setup" = R,
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Package Header" = R,
        tabledata "BET FN Package Header Archive" = R,
        tabledata "BET FN Package Line" = R,
        tabledata "BET FN Package Line Archive" = R,
        tabledata "BET FN Package Scan Hdr Arch" = R,
        tabledata "BET FN Package Scan Header" = R,
        tabledata "BET FN Package Scan Line" = R,
        tabledata "BET FN Package Scan Line Arch" = R,
        tabledata "BET FN Posted Whse Add Cst" = R,
        tabledata "BET FN Warehouse Add Cst" = R;
}