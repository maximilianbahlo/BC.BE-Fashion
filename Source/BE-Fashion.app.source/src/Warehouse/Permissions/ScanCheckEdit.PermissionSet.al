namespace BeTerna.Fashion.Warehouse;

permissionset 5079497 "ScanCheck - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Scan Check, Edit';
    IncludedPermissionSets = "ScanCheck - View";
    Permissions =
        tabledata "BET FN Scan Check Header" = RIMD,
        tabledata "BET FN Scan Check Line" = RIMD;
}