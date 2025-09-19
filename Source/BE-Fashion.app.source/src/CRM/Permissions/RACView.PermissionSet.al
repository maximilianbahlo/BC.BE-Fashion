namespace BeTerna.Fashion.CRM;

permissionset 5079299 "RAC - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Retail Action, View';
    Permissions =
        tabledata "BET FN Retail Action Assigned" = R,
        tabledata "BET FN Campaign Location Sched" = R;
}