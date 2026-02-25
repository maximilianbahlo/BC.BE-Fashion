namespace BeTerna.Fashion.Warehouse;

permissionset 5079494 "WRC - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Deficiency, Edit';
    IncludedPermissionSets = "WRC - View";
    Permissions =
        tabledata "BET FN Deficiency Header" = RIMD,
        tabledata "BET FN Deficiency Line" = RIMD;
}