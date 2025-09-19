namespace BeTerna.Fashion.Retail;

permissionset 5079374 "PRN - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Price Notification, Edit';
    IncludedPermissionSets = "PRN - View";
    Permissions =
        tabledata "BET FN Price Notif. Entry" = RMd;
}