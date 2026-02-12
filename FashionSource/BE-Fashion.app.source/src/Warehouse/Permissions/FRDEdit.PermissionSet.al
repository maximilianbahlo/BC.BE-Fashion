namespace BeTerna.Fashion.Warehouse;

permissionset 5079482 "FRD - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Freight Document, Edit';
    IncludedPermissionSets = "FRD - View";
    Permissions =
        tabledata "BET FN Freight Document Header" = Rimd,
        tabledata "BET FN Freight Document Line" = Rimd,
        tabledata "BET FN Freight Doc Hdr Arch" = Rimd,
        tabledata "BET FN Freight Doc Ln Arch" = Rimd;
}