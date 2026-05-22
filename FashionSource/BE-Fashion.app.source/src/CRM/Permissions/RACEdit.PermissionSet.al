namespace BeTerna.Fashion.CRM;

permissionset 5079300 "RAC - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Retail Action, Edit', MaxLength = 30;
    IncludedPermissionSets = "RAC - View";
    Permissions =
        tabledata "BET FN Campaign Location Sched" = RIMD,
        tabledata "BET FN Retail Action Assigned" = RIMD;
}