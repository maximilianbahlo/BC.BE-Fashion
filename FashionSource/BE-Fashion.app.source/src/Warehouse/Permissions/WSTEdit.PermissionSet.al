namespace BeTerna.Fashion.Warehouse;

permissionset 5079479 "WST - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Whse. Shipment, Edit';
    IncludedPermissionSets = "WST - View";
    Permissions =
        tabledata "BET FN Warehouse Add Cst" = Rimd,
        tabledata "BET FN Posted Whse Add Cst" = Rimd,
        tabledata "BET FN Package Header" = Rimd,
        tabledata "BET FN Package Line" = Rimd,
        tabledata "BET FN Package Header Archive" = Rimd,
        tabledata "BET FN Package Line Archive" = Rimd,
        tabledata "BET FN Package Scan Header" = Rimd,
        tabledata "BET FN Package Scan Line" = Rimd,
        tabledata "BET FN Package Scan Hdr Arch" = Rimd,
        tabledata "BET FN Package Scan Line Arch" = Rimd;
}