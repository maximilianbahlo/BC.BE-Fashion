namespace BeTerna.Fashion.Warehouse;

permissionset 5079484 "WhseAct - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Warehouse Activity, View';
    Permissions =
        tabledata "BET FN BE Warehouse Setup" = R,
        tabledata "BET FN Regd Whse Activ Rqst" = R,
        tabledata "BET FN Warehouse Activity Rqst" = R;
}