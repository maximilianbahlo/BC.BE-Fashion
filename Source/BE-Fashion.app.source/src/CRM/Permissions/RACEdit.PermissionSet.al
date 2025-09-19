namespace BeTerna.Fashion.CRM;

permissionset 5079300 "RAC - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Retail Action, Edit';
    IncludedPermissionSets = "RAC - View";
    Permissions =
        tabledata "BET FN Retail Action Assigned" = RIMD,
        tabledata "BET FN Campaign Location Sched" = RIMD;
}