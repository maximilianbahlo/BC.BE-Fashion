namespace BeTerna.Fashion.Warehouse;

permissionset 5079488 "LPT - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Label Print, Edit';
    IncludedPermissionSets = "LPT - View";
    Permissions =
        tabledata "BET FN Label Print Job Header" = Rimd,
        tabledata "BET FN Label Print Job Line" = Rimd,
        tabledata "BET FN Label Print Job Trkg Ln" = Rimd,
        tabledata "BET FN Label Prt Job Item Fltr" = Rimd;
}