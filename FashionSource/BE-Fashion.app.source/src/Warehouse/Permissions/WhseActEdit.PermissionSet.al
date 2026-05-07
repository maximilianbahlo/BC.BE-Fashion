namespace BeTerna.Fashion.Warehouse;

permissionset 5079485 "WhseAct - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Warehouse Activity, Edit', MaxLength = 30;
    IncludedPermissionSets = "WhseAct - View";
    Permissions =
        tabledata "BET FN Regd Whse Activ Rqst" = Rimd,
        tabledata "BET FN Warehouse Activity Rqst" = RIMD;
}