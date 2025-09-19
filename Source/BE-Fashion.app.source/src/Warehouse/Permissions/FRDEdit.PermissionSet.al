namespace BeTerna.Fashion.Warehouse;

permissionset 5079482 "FRD - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Freight Document, Edit';
    IncludedPermissionSets = "FRD - View";
    Permissions =
        tabledata "BET FN Freight Document Header" = RIMD,
        tabledata "BET FN Freight Document Line" = RIMD,
        tabledata "BET FN Freight Doc Hdr Arch" = Rimd,
        tabledata "BET FN Freight Doc Ln Arch" = Rimd;
}