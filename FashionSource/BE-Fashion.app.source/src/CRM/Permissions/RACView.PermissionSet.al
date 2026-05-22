namespace BeTerna.Fashion.CRM;

permissionset 5079299 "RAC - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Retail Action, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Campaign Location Sched" = R,
        tabledata "BET FN Retail Action Assigned" = R;
}