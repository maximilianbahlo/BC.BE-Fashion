namespace BeTerna.Fashion.Warehouse;

permissionset 5079488 "LPT - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Label Print, Edit';
    IncludedPermissionSets = "LPT - View";
    Permissions =
        tabledata "BET FN Label Print Job Header" = RIMD,
        tabledata "BET FN Label Print Job Line" = RIMD,
        tabledata "BET FN Label Print Job Trkg Ln" = RIMD,
        tabledata "BET FN Label Prt Job Item Fltr" = RIMD;
}