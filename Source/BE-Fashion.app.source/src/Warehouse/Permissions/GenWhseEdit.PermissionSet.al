namespace BeTerna.Fashion.Warehouse;

permissionset 5079288 "Gen-Whse - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Gen. Warehouse, Edit';
    IncludedPermissionSets = "Gen-Whse - View";
    Permissions =
        tabledata "BET FN Logistician Cue" = RIMD,
        tabledata "BET FN Warehouse Rcpt Ln Mtx" = RIMD;
}