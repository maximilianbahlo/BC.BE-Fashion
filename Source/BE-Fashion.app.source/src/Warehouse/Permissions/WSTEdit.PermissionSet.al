namespace BeTerna.Fashion.Warehouse;

permissionset 5079479 "WST - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Whse. Shipment, Edit';
    IncludedPermissionSets = "WST - View";
    Permissions =
        tabledata "BET FN Warehouse Add Cst" = RIMD,
        tabledata "BET FN Posted Whse Add Cst" = RIMD,
        tabledata "BET FN Package Header" = RIMD,
        tabledata "BET FN Package Line" = RIMD,
        tabledata "BET FN Package Header Archive" = Rimd,
        tabledata "BET FN Package Line Archive" = Rimd,
        tabledata "BET FN Package Scan Header" = RIMD,
        tabledata "BET FN Package Scan Line" = RIMD,
        tabledata "BET FN Package Scan Hdr Arch" = Rimd,
        tabledata "BET FN Package Scan Line Arch" = Rimd;
}