namespace BeTerna.Fashion.Warehouse;

permissionset 5079497 "ScanCheck - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Scan Check, Edit', MaxLength = 30;
    IncludedPermissionSets = "ScanCheck - View";
    Permissions =
        tabledata "BET FN Scan Check Header" = RIMD,
        tabledata "BET FN Scan Check Line" = RIMD;
}