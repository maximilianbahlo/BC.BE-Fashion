namespace BeTerna.Fashion.Warehouse;

permissionset 5079479 "WST - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Whse. Shipment, Edit', MaxLength = 30;
    IncludedPermissionSets = "WST - View";
    Permissions =
#pragma warning disable AL0432
        tabledata "BET FN Commission Entry" = i,
        tabledata "BET FN Document Commission Ln" = imd,
        tabledata "BET FN Posted Document Comm Ln" = i,
#pragma warning restore AL0432
        tabledata "BET FN Package Header" = RIMD,
        tabledata "BET FN Package Header Archive" = Rimd,
        tabledata "BET FN Package Line" = RIMD,
        tabledata "BET FN Package Line Archive" = Rimd,
        tabledata "BET FN Package Scan Hdr Arch" = Rimd,
        tabledata "BET FN Package Scan Header" = RIMD,
        tabledata "BET FN Package Scan Line" = RIMD,
        tabledata "BET FN Package Scan Line Arch" = Rimd,
        tabledata "BET FN Posted Whse Add Cst" = Rimd,
        tabledata "BET FN Shipping Station" = Rm,
        tabledata "BET FN Value Added Serv. Ass." = Rid,
        tabledata "BET FN Warehouse Add Cst" = RIMD;
}