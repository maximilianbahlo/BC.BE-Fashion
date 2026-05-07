namespace BeTerna.Fashion.Manufactoring;

permissionset 5079264 "FN Manufact - Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Manufacturing, Edit', MaxLength = 30;
    IncludedPermissionSets = "FN Manufact - View";
    Permissions =
        tabledata "BET FN Prod BOM Colour Mtx" = RIMD,
        tabledata "BET FN Prod BOM Size Mtx" = RIMD,
        tabledata "BET FN Prod BOM Consump" = RIMD;
}